namespace ml_features;

import std;
import .internal.ml_features_core;

struct FeatureBatch {
    ok:          bool   = false,
    rc:          i64    = 0,
    samples:     i64    = 0,
    out_dim:     i64    = 5,
    train_mean0: f64    = 0.0,
    first_row:   f64[5] = [0.0; 5],
}

inline fn features_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid sample pairs"; }
    return "invalid train_n split or clip bound";
}

inline fn transform_features(x0: const f64[:], x1: const f64[:], train_n: i64, clip: f64) -> FeatureBatch {
    let n = x0.len;
    if n < 1 || x1.len != n {
        return FeatureBatch { ok: false, rc: 1, .. };
    }
    if train_n < 1 || train_n > n || clip <= 0.0 {
        return FeatureBatch { ok: false, rc: 2, .. };
    }
    // Fit mean strictly on train prefix [0..train_n)
    var m0 = 0.0;
    for i in 0..train_n { m0 += ml_features_core::clip_val(x0[i], clip); }
    m0 /= (train_n * 1.0);
    let a = ml_features_core::clip_val(x0[0], clip) - m0;
    let b = ml_features_core::clip_val(x1[0], clip);
    var out = FeatureBatch { ok: true, rc: 0, samples: n, out_dim: 5, train_mean0: m0, .. };
    out.first_row[0] = a;
    out.first_row[1] = b;
    out.first_row[2] = a * a;
    out.first_row[3] = a * b;
    out.first_row[4] = b * b;
    return out;
}
