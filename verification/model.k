import std;
import http_headers from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 128 { var h = http_headers::Headers { .. }; http_headers::set_header(h, "X", "old"); let v: u8[3] = [97, i as u8, 98]; let ok = http_headers::set_header(h, "x", v);
        law(i, i == 9 || (i >= 32 && i < 127), ok, h.n == 1 && (if ok { h.items[0].value[..] == v[..] } else { h.items[0].value[..] == "old" })); }
}
