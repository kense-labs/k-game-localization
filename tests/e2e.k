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
    print("E2E OK");
}
