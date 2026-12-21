namespace perf_regress;

import std;
import .internal.perf_regress_core;

struct RegressionReport {
    ok:             bool = false,
    rc:             i64  = 0,
    base_mean:      i64  = 0,
    cand_mean:      i64  = 0,
    delta_permille: i64  = 0,
    regressed:      bool = false,
}

inline fn regress_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "insufficient samples (<3), non-positive baseline, or negative tolerance";
}

inline fn compare_baseline(base: const i64[:], cand: const i64[:], tolerance_permille: i64) -> RegressionReport {
    if base.len < 3 || cand.len < 3 || tolerance_permille < 0 {
        return RegressionReport { ok: false, rc: 1, .. };
    }
    for i in 0..base.len { if base[i] <= 0 { return RegressionReport { ok: false, rc: 1, .. }; } }
    for i in 0..cand.len { if cand[i] <= 0 { return RegressionReport { ok: false, rc: 1, .. }; } }
    let bm = perf_regress_core::mean_i64(base);
    let cm = perf_regress_core::mean_i64(cand);
    let delta_permille = ((cm - bm) * 1000) / bm;
    let regressed = delta_permille > tolerance_permille;
    return RegressionReport {
        ok:             true,
        rc:             0,
        base_mean:      bm,
        cand_mean:      cm,
        delta_permille: delta_permille,
        regressed:      regressed,
    };
}
