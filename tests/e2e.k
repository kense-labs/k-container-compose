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
    print("E2E OK");
}
