namespace industry_historian;

import std;
import .internal.industry_historian_core;

struct SeriesStore {
    n:    i64     = 0,
    ts:   i64[16] = [0; 16],
    val:  i64[16] = [0; 16],
    qual: i64[16] = [0; 16],
}

struct SeriesAgg {
    ok:          bool = false,
    rc:          i64  = 0,
    valid_count: i64  = 0,
    min_val:     i64  = 0,
    max_val:     i64  = 0,
    avg_val:     i64  = 0,
}

inline fn historian_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "inverted_time_window"; }
    return "no_valid_samples_in_window";
}

inline fn query_series(s: SeriesStore&, t_start: i64, t_end: i64) -> SeriesAgg {
    if t_start > t_end {
        return SeriesAgg { ok: false, rc: 1, .. };
    }
    var cnt: i64 = 0;
    var sum: i64 = 0;
    var mn:  i64 = 0;
    var mx:  i64 = 0;
    for i in 0..16 {
        if i >= s.n { break; }
        let t = s.ts[i];
        if t >= t_start && t <= t_end && s.qual[i] == 0 {
            let v = s.val[i];
            if cnt == 0 { mn = v; mx = v; }
            else {
                if v < mn { mn = v; }
                if v > mx { mx = v; }
            }
            sum += v;
            cnt += 1;
        }
    }
    if cnt == 0 {
        return SeriesAgg { ok: false, rc: 2, .. };
    }
    return SeriesAgg { ok: true, rc: 0, valid_count: cnt, min_val: mn, max_val: mx, avg_val: industry_historian_core::safe_avg(sum, cnt) };
}
