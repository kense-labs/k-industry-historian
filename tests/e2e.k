import std;
import industry_historian from "..";

fn main() {
    var s = industry_historian::SeriesStore { n: 3, .. };
    s.ts[0] = 10; s.val[0] = 100; s.qual[0] = 0;
    s.ts[1] = 20; s.val[1] = 0; s.qual[1] = 1; // missing reading!
    s.ts[2] = 30; s.val[2] = 200; s.qual[2] = 0;
    let r = industry_historian::query_series(s, 10, 30);
    assert(r.ok && r.valid_count == 2 && r.min_val == 100 && r.max_val == 200 && r.avg_val == 150);

    let bad = industry_historian::query_series(s, 30, 10);
    assert(!bad.ok && bad.rc == 1);
    assert(industry_historian::historian_diagnostic(bad.rc) == "inverted_time_window");

    let b2 = industry_historian::query_series(s, 100, 200);
    assert(!b2.ok && b2.rc == 2);
    assert(industry_historian::historian_diagnostic(0) == "ok");
    assert(industry_historian::historian_diagnostic(2) == "no_valid_samples_in_window");
    print("E2E OK");
}
