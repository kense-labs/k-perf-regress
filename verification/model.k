import std;
import perf_regress from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let b = [100, 100, 100];
    let short = [100, 100];
    let cvals = [0, 90, 100, 105, 106, 120];
    for ci in 0..6 {
        let cv = cvals[ci];
        let cand = [cv, cv, cv];
        let exp = cv > 0;
        let dp = ((cv - 100) * 1000) / 100;
        let r = perf_regress::compare_baseline(b[..], cand[..], 50);
        let post = if exp { r.rc == 0 && r.delta_permille == dp && r.regressed == (dp > 50) } else { r.rc == 1 };
        law(idx, exp, r.ok, post);
        idx += 1;
    }
    for s in 0..6 {
        let c = [100, 100, 100];
        let r = perf_regress::compare_baseline(short[..], c[..], s * 10);
        law(idx, false, r.ok, r.rc == 1);
        idx += 1;
    }
}
