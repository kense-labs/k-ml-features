namespace ml_features_core;

import std;

inline fn clip_val(x: f64, bound: f64) -> f64 {
    if x > bound { return bound; }
    if x < -bound { return -bound; }
    return x;
}
