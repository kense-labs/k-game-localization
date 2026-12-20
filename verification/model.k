import std;
import game_localization from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for li in 0..3 {
        for ec in 0..2 {
            for cnt in 1..3 {
                let loc = if li == 0 { "" } else if li == 1 { "zh" } else { "fr" };
                let entries: i64 = if ec == 1 { 10 } else { 0 };
                let res = game_localization::load_table(loc, entries, cnt);
                let exp = (li != 0) && (entries > 0);
                let post = if exp {
                    res.rc == 0 && res.entries == entries && res.used_fallback == (li == 2)
                } else {
                    res.rc > 0 && res.entries == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
