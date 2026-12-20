import std;
import perf_regress from "..";

fn main() {
    let b = [100, 100, 100];
    let c1 = [105, 105, 105]; // +50 permille, tolerance=50 -> not regressed
    let r1 = perf_regress::compare_baseline(b[..], c1[..], 50);
    assert(r1.ok && r1.delta_permille == 50 && !r1.regressed);

    let c2 = [110, 110, 110]; // +100 permille -> regressed
    let r2 = perf_regress::compare_baseline(b[..], c2[..], 50);
    assert(r2.ok && r2.regressed);

    let short = [100, 100];
    let bad = perf_regress::compare_baseline(short[..], c1[..], 50);
    assert(!bad.ok && bad.rc == 1);
    assert(perf_regress::regress_diagnostic(bad.rc) == "insufficient samples (<3), non-positive baseline, or negative tolerance");
    print("E2E OK");
}
