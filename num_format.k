namespace num_format;
import std;
import .internal.num_format_core;

struct FormatConfig {
    scale:           i64  = 2,
    group_thousands: bool = true,
}

inline fn format_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "decimal scale must be in 0..9";
}

inline fn format_number(value: i64, scale: i64, group_thousands: bool, out: u8[>..]&) -> i64 {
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

inline fn format_with_config(value: i64, cfg: FormatConfig, out: u8[>..]&) -> i64 {
    return format_number(value, cfg.scale, cfg.group_thousands, out);
}

inline fn format_signed(value: i64, scale: i64, group_thousands: bool, out: u8[>..]&) -> i64 {
    if scale < 0 || scale > 9 { return 1; }
    if value > 0 { out.push(43); }
    return format_number(value, scale, group_thousands, out);
}

inline fn format_padded(value: i64, min_width: i64, pad_char: u8, out: u8[>..]&) -> i64 {
    if min_width < 0 || min_width > 64 { return 1; }
    var tmp: u8[32] = [0; 32];
    var neg = value < 0;
    var v = if neg { -value } else { value };
    var n: i64 = 0;
    if v == 0 {
        tmp[0] = 48;
        n = 1;
    } else {
        while v > 0 {
            tmp[n] = (48 + (v % 10)) as u8;
            v /= 10;
            n += 1;
        }
    }
    let total = n + (if neg { 1 } else { 0 });
    var pad_n = min_width - total;
    if pad_char == 48 && neg {
        out.push(45);
        while pad_n > 0 { out.push(48); pad_n -= 1; }
    } else {
        while pad_n > 0 { out.push(pad_char); pad_n -= 1; }
        if neg { out.push(45); }
    }
    var i = n - 1;
    while i >= 0 {
        out.push(tmp[i]);
        i -= 1;
    }
    return 0;
}

inline fn format_currency(value: i64, scale: i64, symbol: const u8[:], out: u8[>..]&) -> i64 {
    if scale < 0 || scale > 9 { return 1; }
    var neg = value < 0;
    var mag = if neg { -value } else { value };
    if mag == 0 { neg = false; }
    if neg { out.push(45); }
    for b in symbol { out.push(b); }
    let div = num_format_core::pow10(scale);
    let whole = mag / div;
    let frac = mag % div;
    num_format_core::push_grouped_int(whole, true, out);
    if scale > 0 {
        out.push(46);
        num_format_core::push_frac(frac, scale, out);
    }
    return 0;
}
