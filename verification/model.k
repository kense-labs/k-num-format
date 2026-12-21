import std;
import num_format from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let scales: i64[6] = [-1, 0, 1, 2, 9, 10];
    let vals:   i64[3] = [-105, 0, 12345];
    for si in 6 {
        for vi in 3 {
            let sc = scales[si];
            let v = vals[vi];
            let want = sc >= 0 && sc <= 9;
            var out: u8[>..] = [];
            let rc = num_format::format_number(v, sc, true, out);
            var ok = true;
            if want {
                if rc != 0 || out.len == 0 { ok = false; }
                if v < 0 && (out.len == 0 || out[0] != 45) { ok = false; }
                if sc == 0 && contains(out[..], 46) { ok = false; }
                if sc > 0 && !contains(out[..], 46) { ok = false; }
            } else {
                if rc == 0 || out.len != 0 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
    // Exercise format_with_config, format_signed, format_padded, format_currency
    let cfg = num_format::FormatConfig { scale: 2, group_thousands: true };
    var b1: u8[>..] = [];
    let rc1 = num_format::format_with_config(123456, cfg, b1);
    law(k, true, rc1 == 0, rc1 == 0 && b1[..] == "1,234.56");
    k += 1;
    var b2: u8[>..] = [];
    let rc2 = num_format::format_signed(500, 2, false, b2);
    law(k, true, rc2 == 0, rc2 == 0 && b2[..] == "+5.00");
    k += 1;
    var b3: u8[>..] = [];
    let rc3 = num_format::format_padded(42, 5, 48, b3);
    law(k, true, rc3 == 0, rc3 == 0 && b3[..] == "00042");
    k += 1;
    var b4: u8[>..] = [];
    let rc4 = num_format::format_currency(-123456, 2, "$", b4);
    law(k, true, rc4 == 0, rc4 == 0 && b4[..] == "-$1,234.56");
}
