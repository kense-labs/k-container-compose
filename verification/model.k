import std;
import container_compose from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for port_case in 0..4 {
        for dep_case in 0..4 {
            // port_case: 0=[80,81,0], 1=[80,80,0] dup, 2=[0,0,0] ok, 3=[80,-1,0] invalid
            var ports: i64[3] = [80, 81, 0];
            if port_case == 1 { ports[1] = 80; }
            else if port_case == 2 { ports[0] = 0; ports[1] = 0; }
            else if port_case == 3 { ports[1] = -1; }
            // dep_case: 0=[-1,0,1] ok, 1=[1,2,-1] ok (first=2), 2=[1,0,-1] cycle, 3=[-1,5,-1] missing
            var deps: i64[3] = [-1, 0, 1];
            if dep_case == 1 { deps[0] = 1; deps[1] = 2; deps[2] = -1; }
            else if dep_case == 2 { deps[0] = 1; deps[1] = 0; deps[2] = -1; }
            else if dep_case == 3 { deps[0] = -1; deps[1] = 5; deps[2] = -1; }
            let exp = (port_case == 0 || port_case == 2) && (dep_case == 0 || dep_case == 1);
            let want_first = if dep_case == 0 { 0 } else { 2 };
            let r = container_compose::resolve_services(3, ports[..], deps[..]);
            let post = if exp {
                r.rc == 0 && r.service_count == 3 && r.first_service == want_first
            } else {
                r.rc > 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
