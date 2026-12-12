import std;
import http_headers from "..";

fn main() {
    var h = http_headers::Headers { .. }; assert(http_headers::set_header(h, "Accept", " text/plain ") && http_headers::set_header(h, "accept", "json") && h.n == 1);
    assert(!http_headers::set_header(h, "Bad Name", "v") && !http_headers::set_header(h, "X", "1\r\nY:2") && http_headers::lookup(h, "ACCEPT") == 0);
    print("E2E OK");
}
