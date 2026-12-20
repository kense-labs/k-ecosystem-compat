import std;
import ecosystem_compat from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let cs: const i64[3] = [803, 805, 900];
    var idx: i64 = 0;
    let los: const i64[4] = [0, 800, 805, 910];
    let his: const i64[4] = [804, 805, 899, 950];
    for li in 0..4 {
        for hi in 0..4 {
            let valid = los[li] > 0 && his[hi] >= los[li];
            var wh: i64 = 0;
            if valid {
                for k in 0..3 {
                    if cs[k] >= los[li] && cs[k] <= his[hi] { wh += 1; }
                }
            }
            let exp = valid && wh > 0;
            let r = ecosystem_compat::test_versions(los[li], his[hi], cs[..], 3);
            let post = if exp { r.rc == 0 && r.compatible_count == wh } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
