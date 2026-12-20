import std;
import geometry_hull from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let y2s:    const i64[4] = [0, 2, 6, 10];
    let mid_ys: const i64[4] = [0, 1, 3, 12];
    for i in 0..4 {
        for j in 0..4 {
            var ps = geometry_hull::PointSet { n: 4, .. };
            ps.xs[0] = 0; ps.ys[0] = 0;
            ps.xs[1] = 10; ps.ys[1] = 0;
            ps.xs[2] = 10; ps.ys[2] = y2s[i];
            ps.xs[3] = 5; ps.ys[3] = mid_ys[j];
            let exp = y2s[i] > 0 || mid_ys[j] > 0;
            let r = geometry_hull::convex_hull(ps);
            let post = if exp { r.rc == 0 && r.hull_len >= 3 && r.double_area > 0 } else { r.rc == 2 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
