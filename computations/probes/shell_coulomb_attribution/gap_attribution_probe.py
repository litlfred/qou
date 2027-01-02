#!/usr/bin/env python3
"""D22 (preregistered addendum 2026-12-07 02:10Z): is the N = 126 overshoot in the baseline or in the shell term?

Shell part S_X(N) = G_X(N) - G_smooth(X)(N), where the smooth part is the projection of the arm's B values onto the D1 smooth basis
(comparison-side detrend, as D15, existing machinery). Shell term = D19 k = 2 arm (corpus C). AME2020 comparison only. Nothing wired.
"""
from __future__ import annotations

from collections import defaultdict
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import shell_coulomb_attribution_probe as P  # noqa: E402
import folded_yukawa_probe as F  # noqa: E402
import kruppa_radius_probe as K  # noqa: E402
import shell_energy_scale_probe as S  # noqa: E402
import frdm_refit_probe as R  # noqa: E402
import surface_gap_probe as G  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

set_compute_dps()


def smooth_of(rows, vals):
    """Projection of vals onto the smooth basis: vals minus the detrended residual."""
    resid = R.fit(rows, list(vals))
    return [v - e for v, e in zip(vals, resid)]


def main():
    f1 = S.rows_at(S.F1_SHA)
    acc = defaultdict(list)
    for r in f1:
        acc[r["A"]].append(float(r["Bp"]) / r["A"])
    K.SBAR.update({A: sum(v) / len(v) for A, v in acc.items()})
    dB, _ = S.shell_dB(f1, 1.2, F.LAM / 2)
    arms = {"AME": [r["Ba"] for r in f1], "PROD": [r["Bp"] for r in f1],
            "PROD+dB": [r["Bp"] + d for r, d in zip(f1, dB)]}
    Gv, Sv = {}, {}
    for name, vals in arms.items():
        g = G.drops(f1, vals); gs = G.drops(f1, smooth_of(f1, vals))
        Gv[name] = {n: g[n][0] for n in G.MAGIC_N}
        Sv[name] = {n: g[n][0] - gs[n][0] for n in G.MAGIC_N}
    shell_contrib = {n: Gv["PROD+dB"][n] - Gv["PROD"][n] for n in G.MAGIC_N}
    within = lambda n: abs(shell_contrib[n] - Sv["AME"][n]) <= abs(Sv["AME"][n]) / 2
    preds = {"P50": Sv["PROD"][126] >= 2, "P51": within(126), "P52": within(50) and within(82),
             "P53": abs(Sv["PROD"][50]) < mp.mpf("1.5") and abs(Sv["PROD"][82]) < mp.mpf("1.5")}
    fmt = lambda d: {str(n): P._fmt(v) for n, v in d.items()}
    data = {"G": {k: fmt(v) for k, v in Gv.items()}, "S_shell_part": {k: fmt(v) for k, v in Sv.items()},
            "shell_term_contribution": fmt(shell_contrib)}
    print(data, preds, flush=True)
    w = WitnessBuilder("shell-coulomb-attribution-gap-attribution", engine="mpmath")
    w.set_description("D22: S2n drop G(N) split into smooth and shell parts for AME2020, the F1 baseline and baseline + D19 k = 2 "
                      "shell term; comparison only; nothing wired.")
    for k, v in data.items():
        w.add_data(k, v)
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, preds, Path(__file__).resolve().parent / "PREREGISTRATION.md", "PREREGISTRATION.md addendum D22")
    w.save()


if __name__ == "__main__":
    main()
