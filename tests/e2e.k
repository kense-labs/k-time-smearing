import std;
import time_smearing from "..";

fn main() {
    let w = time_smearing::SmearWindow { center_ms: 10000, half_window_ms: 2000, direction: 1 };
    var off: i64 = 0;
    // 01: before, midpoint, after window
    assert(time_smearing::smear_offset(w, 8000, off) == 0 && off == 0);
    assert(time_smearing::smear_offset(w, 10000, off) == 0 && off == 500);
    assert(time_smearing::smear_offset(w, 12000, off) == 0 && off == 1000);

    // 02: invalid direction & window diagnostics
    let bad_dir = time_smearing::SmearWindow { center_ms: 10000, half_window_ms: 2000, direction: 2 };
    let rc_d = time_smearing::smear_offset(bad_dir, 10000, off);
    assert(rc_d == 1 && time_smearing::smearing_diagnostic(rc_d) == "direction must be +1 or -1");

    // 03: negative leap second smear
    let wn = time_smearing::SmearWindow { center_ms: 10000, half_window_ms: 1000, direction: -1 };
    var sm: i64 = 0;
    assert(time_smearing::smeared_time(wn, 10000, sm) == 0 && sm == 10500);

    // 04: non-positive half window diagnostic
    let bad_hw = time_smearing::SmearWindow { center_ms: 10000, half_window_ms: 0, direction: 1 };
    let rc_hw = time_smearing::smear_offset(bad_hw, 10000, off);
    assert(rc_hw == 2 && time_smearing::smearing_diagnostic(rc_hw) == "half_window_ms must be positive");
    assert(time_smearing::smearing_diagnostic(0) == "ok");
    print("E2E OK");
}
