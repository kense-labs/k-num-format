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

    // 04: format_with_config, format_signed, format_padded, format_currency
    let cfg = num_format::FormatConfig { scale: 2, group_thousands: true };
    var c_out: u8[>..] = [];
    assert(num_format::format_with_config(123456, cfg, c_out) == 0 && c_out[..] == "1,234.56");
    var s_out: u8[>..] = [];
    assert(num_format::format_signed(4200, 2, false, s_out) == 0 && s_out[..] == "+42.00");
    var p_out: u8[>..] = [];
    assert(num_format::format_padded(-7, 4, 48, p_out) == 0 && p_out[..] == "-007");
    var cur_out: u8[>..] = [];
    assert(num_format::format_currency(-123456, 2, "$", cur_out) == 0 && cur_out[..] == "-$1,234.56");
    print("E2E OK");
}
