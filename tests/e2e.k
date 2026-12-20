import std;
import container_compose from "..";

fn main() {
    let ports: i64[3] = [5432, 8080, 0];
    let deps:  i64[3] = [-1, 0, 1];
    let p = container_compose::resolve_services(3, ports[..], deps[..]);
    assert(p.ok && p.service_count == 3 && p.first_service == 0);

    let dup_ports: i64[3] = [8080, 8080, 0];
    let e = container_compose::resolve_services(3, dup_ports[..], deps[..]);
    assert(!e.ok && e.rc == 2);
    assert(container_compose::compose_diagnostic(e.rc) == "host_port_conflict");
    assert(container_compose::compose_diagnostic(3) == "missing_or_cyclic_dependency");
    assert(container_compose::compose_diagnostic(99) == "unknown_error");
    let e1a = container_compose::resolve_services(0, ports[..], deps[..]);
    assert(!e1a.ok && e1a.rc == 1);
    let bad_p: i64[3] = [-1, 8080, 0];
    let e1b = container_compose::resolve_services(3, bad_p[..], deps[..]);
    assert(!e1b.ok && e1b.rc == 1);
    let cyc_d: i64[3] = [1, 2, 0];
    let e3 = container_compose::resolve_services(3, ports[..], cyc_d[..]);
    assert(!e3.ok && e3.rc == 3);
    print("E2E OK");
}
