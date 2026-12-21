namespace time_smearing;
import std;
import .internal.time_smearing_core;

struct SmearWindow {
    center_ms:      i64 = 0,
    half_window_ms: i64 = 43200000,
    // +1 for positive leap second (+1000ms), -1 for negative leap second (-1000ms)
    direction: i64 = 1,
}

inline fn smearing_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "direction must be +1 or -1"; }
    return "half_window_ms must be positive";
}

inline fn smear_offset(w: SmearWindow, ts_ms: i64, offset_ms: i64&) -> i64 {
    offset_ms = 0;
    if w.direction != 1 && w.direction != -1 {
        return 1;
    }
    if w.half_window_ms <= 0 {
        return 2;
    }
    let start_ms = w.center_ms - w.half_window_ms;
    let end_ms = w.center_ms + w.half_window_ms;
    if ts_ms <= start_ms {
        offset_ms = 0;
        return 0;
    }
    if ts_ms >= end_ms {
        offset_ms = 1000 * w.direction;
        return 0;
    }
    offset_ms = time_smearing_core::linear_smear_ms(ts_ms - start_ms, 2 * w.half_window_ms, w.direction);
    return 0;
}

inline fn smeared_time(w: SmearWindow, ts_ms: i64, out_ms: i64&) -> i64 {
    var off: i64 = 0;
    let rc = smear_offset(w, ts_ms, off);
    if rc != 0 { out_ms = 0; return rc; }
    out_ms = ts_ms - off;
    return 0;
}
