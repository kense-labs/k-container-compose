namespace container_compose_core;

import std;

inline fn has_dep_cycle(deps: const i64[:], n: i64, start: i64) -> bool {
    var cur = start;
    for _ in 0..n {
        let nxt = deps[cur];
        if nxt < 0 { return false; }
        if nxt >= n { return true; }
        cur = nxt;
    }
    return true;
}
