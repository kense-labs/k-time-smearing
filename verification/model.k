import std;
import time_smearing from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let dirs:   i64[4] = [-1, 0, 1, 2];
    let halves: i64[2] = [0, 1000];
    let times:  i64[5] = [8500, 9000, 10000, 11000, 11500];
    for di in 4 {
        for hi in 2 {
            for ti in 5 {
                let d = dirs[di];
                let h = halves[hi];
                let ts = times[ti];
                let w = time_smearing::SmearWindow { center_ms: 10000, half_window_ms: h, direction: d };
                let want = (d == 1 || d == -1) && h > 0;
                var off: i64 = 0;
                let rc = time_smearing::smear_offset(w, ts, off);
                var ok = true;
                if want {
                    if rc != 0 { ok = false; }
                    if ts <= 9000 && off != 0 { ok = false; }
                    if ts == 10000 && off != 500 * d { ok = false; }
                    if ts >= 11000 && off != 1000 * d { ok = false; }
                } else {
                    if rc == 0 || off != 0 { ok = false; }
                }
                law(k, want, rc == 0, ok);
                k += 1;
            }
        }
    }
}
