namespace num_format_core;
import std;

inline fn pow10(n: i64) -> i64 {
    var p: i64 = 1;
    for i in n { p *= 10; }
    return p;
}

inline fn push_grouped_int(val: i64, grouped: bool, out: u8[>..]&) {
    if val == 0 { out.push(48); return; }
    var tmp: u8[24] = [0; 24];
    var n:   i64    = 0;
    var v = val;
    while v > 0 {
        tmp[n] = (48 + (v % 10)) as u8;
        v /= 10;
        n += 1;
    }
    for i in n {
        let rem_after = n - 1 - i;
        out.push(tmp[rem_after]);
        if grouped && rem_after > 0 && (rem_after % 3) == 0 {
            out.push(44);
        }
    }
}

inline fn push_frac(val: i64, scale: i64, out: u8[>..]&) {
    var tmp: u8[16] = [48; 16];
    var v = val;
    for i in scale {
        tmp[scale - 1 - i] = (48 + (v % 10)) as u8;
        v /= 10;
    }
    for i in scale { out.push(tmp[i]); }
}
