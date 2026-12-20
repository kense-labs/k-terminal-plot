import std;
import terminal_plot from "..";

fn main() {
    let top = terminal_plot::plot_series(100, 0, 100, 11);
    let bot = terminal_plot::plot_series(0, 0, 100, 11);
    assert(top.ok && top.row == 0 && bot.ok && bot.row == 10);

    let inv = terminal_plot::plot_series(5, 20, 10, 10);
    assert(!inv.ok && inv.rc == 2);
    assert(terminal_plot::plot_diagnostic(inv.rc) == "inverted_data_domain");

    let flat = terminal_plot::plot_series(5, 5, 5, 11);
    assert(flat.ok && flat.row == 5);
    assert(terminal_plot::plot_diagnostic(0) == "ok");
    assert(terminal_plot::plot_diagnostic(1) == "invalid_plot_canvas");
    assert(terminal_plot::plot_diagnostic(2) == "inverted_data_domain");
    assert(terminal_plot::plot_diagnostic(99) == "unknown_error");
    let cov_r_1 = terminal_plot::plot_series(100, 0, 100, 0);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
