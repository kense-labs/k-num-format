namespace num_format;
import std;
import .internal.num_format_core;

struct FormatConfig {
    scale:           i64  = 2,
    group_thousands: bool = true,
}

fn format_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "decimal scale must be in 0..9";
}

fn format_number(value: i64, scale: i64, group_thousands: bool, out: u8[>..]&) -> i64 {
    if scale < 0 || scale > 9 {
        return 1;
    }
    var neg = value < 0;
    var mag = if neg { -value } else { value };
    if mag == 0 { neg = false; }
    if neg { out.push(45); }
    let div = num_format_core::pow10(scale);
    let whole = mag / div;
    let frac = mag % div;
    num_format_core::push_grouped_int(whole, group_thousands, out);
    if scale > 0 {
        out.push(46);
        num_format_core::push_frac(frac, scale, out);
    }
    return 0;
}
