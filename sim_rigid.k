namespace sim_rigid;

import std;
import .internal.sim_rigid_core;

struct RigidBody {
    pos:   i64 = 0,
    vel:   i64 = 0,
    mass:  i64 = 2,
    force: i64 = 20,
    dt_ms: i64 = 1000,
}

struct RigidNext {
    ok:  bool = false,
    rc:  i64  = 0,
    pos: i64  = 0,
    vel: i64  = 0,
}

inline fn rigid_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative_body_mass"; }
    if rc == 2 { return "negative_time_step"; }
    return "unknown_error";
}

inline fn apply_force(req: RigidBody&) -> RigidNext {
    if req.mass < 0 {
        return RigidNext { ok: false, rc: 1, .. };
    }
    if req.dt_ms < 0 {
        return RigidNext { ok: false, rc: 2, .. };
    }
    if req.mass == 0 || req.dt_ms == 0 {
        return RigidNext { ok: true, rc: 0, pos: req.pos, vel: req.vel };
    }
    let nv = sim_rigid_core::integrate_vel(req.vel, req.force, req.mass, req.dt_ms);
    let np = req.pos + (nv * req.dt_ms) / 1000;
    return RigidNext { ok: true, rc: 0, pos: np, vel: nv };
}
