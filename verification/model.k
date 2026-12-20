import std;
import industry_historian from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var s = industry_historian::SeriesStore { n: 3, .. };
    s.ts[0] = 10; s.val[0] = 100; s.qual[0] = 0;
    s.ts[1] = 20; s.val[1] = 0;   s.qual[1] = 1;
    s.ts[2] = 30; s.val[2] = 200; s.qual[2] = 0;
    var idx: i64 = 0;
    let starts: const i64[4] = [10, 15, 25, 35];
    let ends:   const i64[4] = [10, 20, 30, 5];
    for si in 0..4 {
        for ei in 0..4 {
            let ts = starts[si];
            let te = ends[ei];
            var wcnt: i64 = 0;
            var wsum: i64 = 0;
            if ts <= te {
                if 10 >= ts && 10 <= te { wcnt += 1; wsum += 100; }
                if 30 >= ts && 30 <= te { wcnt += 1; wsum += 200; }
            }
            let exp = ts <= te && wcnt > 0;
            let r = industry_historian::query_series(s, ts, te);
            let post = if exp { r.rc == 0 && r.valid_count == wcnt && r.avg_val == wsum / wcnt } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
