namespace game_localization;

import std;
import .internal.game_localization_core;

struct LocaleTable {
    ok:            bool = false,
    rc:            i64  = 0,
    used_fallback: bool = false,
    entries:       i64  = 0,
    plural_cat:    i64  = 0,
}

inline fn localization_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_locale_tag"; }
    if rc == 2 { return "empty_string_table"; }
    return "unknown_error";
}

inline fn load_table(locale: const u8[:], entry_count: i64, sample_count: i64) -> LocaleTable {
    if locale.len < 2 || locale.len > 16 {
        return LocaleTable { ok: false, rc: 1, .. };
    }
    if entry_count <= 0 || entry_count > 100000 {
        return LocaleTable { ok: false, rc: 2, .. };
    }
    let supported = game_localization_core::is_supported_locale(locale);
    let eff = if supported { locale } else { "en" };
    return LocaleTable {
        ok:            true,
        rc:            0,
        used_fallback: !supported,
        entries:       entry_count,
        plural_cat:    game_localization_core::plural_form(eff, sample_count),
    };
}
