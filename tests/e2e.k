import std;
import game_localization from "..";

fn main() {
    let r = game_localization::load_table("zh", 42, 5);
    assert(r.ok && !r.used_fallback && r.entries == 42 && r.plural_cat == 0);

    let fb = game_localization::load_table("de", 42, 5);
    assert(fb.ok && fb.used_fallback && fb.plural_cat == 1);

    let e = game_localization::load_table("", 42, 1);
    assert(!e.ok && e.rc == 1);
    assert(game_localization::localization_diagnostic(e.rc) == "invalid_locale_tag");
    assert(game_localization::localization_diagnostic(0) == "ok");
    assert(game_localization::localization_diagnostic(1) == "invalid_locale_tag");
    assert(game_localization::localization_diagnostic(2) == "empty_string_table");
    assert(game_localization::localization_diagnostic(99) == "unknown_error");
    let cov_r_1 = game_localization::load_table("zh", 0, 5);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    print("E2E OK");
}
