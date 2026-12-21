namespace sim_rigid_core;

import std;

inline fn integrate_vel(v: i64, force: i64, mass: i64, dt_ms: i64) -> i64 {
    return v + (force * dt_ms) / (mass * 1000);
}
