namespace geometry_hull_core;

import std;

fn cross(ox: i64, oy: i64, ax: i64, ay: i64, bx: i64, by: i64) -> i64 {
    return (ax - ox) * (by - oy) - (ay - oy) * (bx - ox);
}

fn sort_pts(xs: i64[:], ys: i64[:], n: i64) {
    for i in 0..n {
        for j in (i + 1)..n {
            if xs[j] < xs[i] || (xs[j] == xs[i] && ys[j] < ys[i]) {
                let tx = xs[i]; xs[i] = xs[j]; xs[j] = tx;
                let ty = ys[i]; ys[i] = ys[j]; ys[j] = ty;
            }
        }
    }
}
