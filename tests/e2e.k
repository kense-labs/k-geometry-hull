import std;
import geometry_hull from "..";

fn main() {
    var ps = geometry_hull::PointSet { n: 5, .. };
    ps.xs[0] = 0; ps.ys[0] = 0;
    ps.xs[1] = 10; ps.ys[1] = 0;
    ps.xs[2] = 10; ps.ys[2] = 10;
    ps.xs[3] = 0; ps.ys[3] = 10;
    ps.xs[4] = 5; ps.ys[4] = 5; // interior point
    let r = geometry_hull::convex_hull(ps);
    assert(r.ok && r.hull_len == 4 && r.double_area == 200);

    var col = geometry_hull::PointSet { n: 3, .. };
    col.xs[0] = 0; col.ys[0] = 0;
    col.xs[1] = 5; col.ys[1] = 5;
    col.xs[2] = 10; col.ys[2] = 10;
    let bad = geometry_hull::convex_hull(col);
    assert(!bad.ok && bad.rc == 2);
    assert(geometry_hull::hull_diagnostic(bad.rc) == "collinear_degenerate_point_set");

    var short_ps = geometry_hull::PointSet { n: 2, .. };
    let b1 = geometry_hull::convex_hull(short_ps);
    assert(!b1.ok && b1.rc == 1);
    assert(geometry_hull::hull_diagnostic(0) == "ok");
    assert(geometry_hull::hull_diagnostic(1) == "insufficient_points_for_hull");
    print("E2E OK");
}
