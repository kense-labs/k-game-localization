namespace game_localization_core;

import std;

inline fn is_supported_locale(loc: const u8[:]) -> bool {
    return loc == "en" || loc == "zh" || loc == "ja";
}

inline fn plural_form(loc: const u8[:], count: i64) -> i64 {
    if loc == "zh" || loc == "ja" { return 0; }
    return if count == 1 { 0 } else { 1 };
}
