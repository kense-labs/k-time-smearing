namespace time_smearing_core;
import std;

inline fn linear_smear_ms(pos_ms: i64, span_ms: i64, direction: i64) -> i64 {
    // pos_ms in [0, span_ms], returns [0, 1000] * direction
    let mag = (pos_ms * 1000) / span_ms;
    return mag * direction;
}
