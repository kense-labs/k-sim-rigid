import std;
import sim_rigid from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ms:  i64[3] = [-1, 0, 2];
    let dts: i64[3] = [-10, 0, 1000];
    for mi in 0..3 {
        for di in 0..3 {
            let m = ms[mi];
            let dt = dts[di];
            var b = sim_rigid::RigidBody { pos: 5, vel: 0, mass: m, force: 20, dt_ms: dt };
            let res = sim_rigid::apply_force(b);
            let exp = (m >= 0) && (dt >= 0);
            let post = if exp {
                res.rc == 0 && (dt > 0 || (res.pos == 5 && res.vel == 0)) && (m > 0 || (res.pos == 5 && res.vel == 0))
            } else {
                res.rc > 0 && res.pos == 0 && res.vel == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
