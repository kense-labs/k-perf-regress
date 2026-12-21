namespace perf_regress_core;

import std;

inline fn mean_i64(xs: const i64[:]) -> i64 {
    var s: i64 = 0;
    for i in 0..xs.len { s += xs[i]; }
    return s / xs.len;
}
