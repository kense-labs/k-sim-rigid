import std;
import sim_rigid from "..";

fn main() {
    var b = sim_rigid::RigidBody { pos: 0, vel: 0, mass: 2, force: 20, dt_ms: 1000 };
    let r = sim_rigid::apply_force(b);
    assert(r.ok && r.vel == 10 && r.pos == 10);

    var z = sim_rigid::RigidBody { pos: 5, vel: 3, mass: 2, force: 100, dt_ms: 0 };
    let rz = sim_rigid::apply_force(z);
    assert(rz.ok && rz.pos == 5 && rz.vel == 3);

    var bad = sim_rigid::RigidBody { pos: 0, vel: 0, mass: -1, force: 10, dt_ms: 100 };
    let e = sim_rigid::apply_force(bad);
    assert(!e.ok && e.rc == 1);
    assert(sim_rigid::rigid_diagnostic(e.rc) == "negative_body_mass");
    assert(sim_rigid::rigid_diagnostic(0) == "ok");
    assert(sim_rigid::rigid_diagnostic(1) == "negative_body_mass");
    assert(sim_rigid::rigid_diagnostic(2) == "negative_time_step");
    assert(sim_rigid::rigid_diagnostic(99) == "unknown_error");
    var cov_s_1 = sim_rigid::RigidBody { pos: 0, vel: 0, mass: 2, force: 20, dt_ms: -1 };
    let cov_r_1 = sim_rigid::apply_force(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    print("E2E OK");
}
