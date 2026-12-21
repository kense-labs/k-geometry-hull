namespace geometry_hull_core;

import std;

inline fn cross(ox: i64, oy: i64, ax: i64, ay: i64, bx: i64, by: i64) -> i64 {
    return (ax - ox) * (by - oy) - (ay - oy) * (bx - ox);
}

inline fn sort_pts(xs: i64[16]&, ys: i64[16]&, n: i64) {
    for i in 1..n {
        let kx = xs[i & 15];
        let ky = ys[i & 15];
        var j = i - 1;
        while j >= 0 {
            let xj = xs[j & 15];
            let yj = ys[j & 15];
            if xj > kx || (xj == kx && yj > ky) {
                xs[(j + 1) & 15] = xj;
                ys[(j + 1) & 15] = yj;
                j -= 1;
            } else {
                break;
            }
        }
        xs[(j + 1) & 15] = kx;
        ys[(j + 1) & 15] = ky;
    }
}
