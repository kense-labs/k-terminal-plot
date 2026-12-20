import std;
import terminal_plot from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for h_i in 0..2 {
        for rng_i in 0..4 {
            for v_i in 0..4 {
                let h = if h_i == 0 { 0 } else { 9 };
                let mn = if rng_i == 0 { 10 } else if rng_i == 1 { 5 } else { 0 };
                let mx = if rng_i == 0 { 5 } else if rng_i == 1 { 5 } else if rng_i == 2 { 10 } else { 100 };
                let v = if v_i == 0 { -5 } else if v_i == 1 { 5 } else if v_i == 2 { 50 } else { 150 };
                let exp = h > 0 && mx >= mn;
                let r = terminal_plot::plot_series(v, mn, mx, h);
                let cl = if v < mn { mn } else if v > mx { mx } else { v };
                let er = if !exp { 0 } else if mn == mx { (h - 1) / 2 } else { (h - 1) - ((cl - mn) * (h - 1)) / (mx - mn) };
                let post = if exp {
                    r.rc == 0 && r.row == er && r.row >= 0 && r.row < h
                } else {
                    r.rc > 0 && r.row == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
