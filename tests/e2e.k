import std;
import math;
import ml_features from "..";

fn main() {
    let x0 = [1.0, 3.0, 100.0];
    let x1 = [2.0, 4.0, 6.0];
    // Validation row x0[2]=100.0 must NOT affect train_mean0 (mean of [1,3]=2)
    let r = ml_features::transform_features(x0[..], x1[..], 2, 10.0);
    assert(r.ok && abs(r.train_mean0 - 2.0) < 1.0e-12 && abs(r.first_row[0] + 1.0) < 1.0e-12 && abs(r.first_row[3] + 2.0) < 1.0e-12);

    let bad = ml_features::transform_features(x0[..], x1[..], 4, 10.0);
    assert(!bad.ok && bad.rc == 2);
    assert(ml_features::features_diagnostic(bad.rc) == "invalid train_n split or clip bound");

    let s1 = [1.0];
    let b1 = ml_features::transform_features(x0[..], s1[..], 1, 10.0);
    assert(!b1.ok && b1.rc == 1);
    assert(ml_features::features_diagnostic(0) == "ok");
    assert(ml_features::features_diagnostic(1) == "invalid sample pairs");
    print("E2E OK");
}
