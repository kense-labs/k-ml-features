import std;
import math;
import ml_features from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let x0 = [2.0, 4.0, 99.0];
    let x1 = [1.0, 2.0, 3.0];
    for tn in 0..5 {
        for clip_ok in 0..2 {
            let clip = if clip_ok == 1 { 5.0 } else { 0.0 };
            let res = ml_features::transform_features(x0[..], x1[..], tn, clip);
            let expected = tn >= 1 && tn <= 3 && clip_ok == 1;
            let post = if expected {
                res.rc == 0 && res.out_dim == 5 && (tn != 2 || abs(res.train_mean0 - 3.0) < 1.0e-12)
            } else {
                res.rc == 2
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
