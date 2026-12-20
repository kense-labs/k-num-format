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
}
