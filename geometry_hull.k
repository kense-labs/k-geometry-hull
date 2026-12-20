namespace geometry_hull;

import std;
import .internal.geometry_hull_core;

struct PointSet {
    n:  i64     = 0,
    xs: i64[16] = [0; 16],
    ys: i64[16] = [0; 16],
}

struct HullResult {
    ok:          bool = false,
    rc:          i64  = 0,
    hull_len:    i64  = 0,
    double_area: i64  = 0,
}

fn hull_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "insufficient_points_for_hull"; }
    return "collinear_degenerate_point_set";
}

fn convex_hull(pts: PointSet&) -> HullResult {
    if pts.n < 3 || pts.n > 16 {
        return HullResult { ok: false, rc: 1, .. };
    }
    var sx: i64[16] = [0; 16];
    var sy: i64[16] = [0; 16];
    for i in 0..pts.n { sx[i] = pts.xs[i]; sy[i] = pts.ys[i]; }
    geometry_hull_core::sort_pts(sx[..], sy[..], pts.n);

    var hx: i64[32] = [0; 32];
    var hy: i64[32] = [0; 32];
    var k:  i64     = 0;
    for i in 0..pts.n {
        while k >= 2 && geometry_hull_core::cross(hx[k - 2], hy[k - 2], hx[k - 1], hy[k - 1], sx[i], sy[i]) <= 0 {
            k -= 1;
        }
        hx[k] = sx[i]; hy[k] = sy[i]; k += 1;
    }
    let t = k + 1;
    var i = pts.n - 2;
    while i >= 0 {
        while k >= t && geometry_hull_core::cross(hx[k - 2], hy[k - 2], hx[k - 1], hy[k - 1], sx[i], sy[i]) <= 0 {
            k -= 1;
        }
        hx[k] = sx[i]; hy[k] = sy[i]; k += 1;
        i -= 1;
    }
    let m = k - 1;
    var area2: i64 = 0;
    for p in 0..m {
        let q = if p + 1 == m { 0 } else { p + 1 };
        area2 += hx[p] * hy[q] - hx[q] * hy[p];
    }
    if area2 < 0 { area2 = -area2; }
    if area2 == 0 {
        return HullResult { ok: false, rc: 2, .. };
    }
    return HullResult { ok: true, rc: 0, hull_len: m, double_area: area2 };
}
