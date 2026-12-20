import std;
import num_format from "..";

fn main() {
    var out: u8[>..] = [];
    // 01: negative scaled with grouping & zero-padded small fraction
    assert(num_format::format_number(-1234567, 2, true, out) == 0 && out[..] == "-12,345.67");
    var out2: u8[>..] = [];
    assert(num_format::format_number(5, 3, false, out2) == 0 && out2[..] == "0.005");

    // 02: invalid scale diagnostic
    var bad: u8[>..] = [];
    let rc_s = num_format::format_number(100, 10, false, bad);
    assert(rc_s == 1 && bad.len == 0 && num_format::format_diagnostic(rc_s) == "decimal scale must be in 0..9");

    // 03: scale=0 integer formatting with grouping
    var out3: u8[>..] = [];
    assert(num_format::format_number(1000000, 0, true, out3) == 0 && out3[..] == "1,000,000");
    print("E2E OK");
}
