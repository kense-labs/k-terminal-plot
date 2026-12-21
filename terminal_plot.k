namespace terminal_plot;

import std;
import .internal.terminal_plot_core;

struct PlotPoint {
    ok:  bool = false,
    rc:  i64  = 0,
    row: i64  = 0,
}

inline fn plot_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_plot_canvas"; }
    if rc == 2 { return "inverted_data_domain"; }
    return "unknown_error";
}

// row 0 = top (max_v), row height-1 = bottom (min_v)
inline fn plot_series(val: i64, min_v: i64, max_v: i64, height: i64) -> PlotPoint {
    if height <= 0 {
        return PlotPoint { ok: false, rc: 1, .. };
    }
    if max_v < min_v {
        return PlotPoint { ok: false, rc: 2, .. };
    }
    if min_v == max_v {
        return PlotPoint { ok: true, rc: 0, row: (height - 1) / 2 };
    }
    let clamped = terminal_plot_core::clamp_i64(val, min_v, max_v);
    let span = max_v - min_v;
    let from_bottom = ((clamped - min_v) * (height - 1)) / span;
    let row = (height - 1) - from_bottom;
    return PlotPoint { ok: true, rc: 0, row: row };
}
