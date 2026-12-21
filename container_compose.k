namespace container_compose;

import std;
import .internal.container_compose_core;

struct ComposePlan {
    ok:            bool = false,
    rc:            i64  = 0,
    service_count: i64  = 0,
    first_service: i64  = -1,
}

inline fn compose_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_service_count"; }
    if rc == 2 { return "host_port_conflict"; }
    if rc == 3 { return "missing_or_cyclic_dependency"; }
    return "unknown_error";
}

// deps[i] = -1 (no dep) or index 0..n-1 that service i depends on
inline fn resolve_services(n: i64, ports: const i64[:], deps: const i64[:]) -> ComposePlan {
    if n <= 0 || n > 8 {
        return ComposePlan { ok: false, rc: 1, .. };
    }
    for i in 0..n {
        if ports[i] < 0 || ports[i] > 65535 {
            return ComposePlan { ok: false, rc: 1, .. };
        }
        for j in (i + 1)..n {
            if ports[i] > 0 && ports[i] == ports[j] {
                return ComposePlan { ok: false, rc: 2, .. };
            }
        }
    }
    var first: i64 = -1;
    for i in 0..n {
        if deps[i] >= n || deps[i] < -1 || container_compose_core::has_dep_cycle(deps, n, i) {
            return ComposePlan { ok: false, rc: 3, .. };
        }
        if deps[i] == -1 && first < 0 {
            first = i;
        }
    }
    return ComposePlan { ok: true, rc: 0, service_count: n, first_service: first };
}
