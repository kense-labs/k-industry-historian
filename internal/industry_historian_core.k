namespace industry_historian_core;

import std;

inline fn safe_avg(sum: i64, cnt: i64) -> i64 {
    if cnt <= 0 { return 0; }
    return sum / cnt;
}
