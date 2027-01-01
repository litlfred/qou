#!/usr/bin/env python3
"""D15 (preregistered addendum 2026-12-05): shell term on a refit smooth baseline (FRDM style).

D15a: refit the D1 smooth basis to (B_pred + dB - B_AME), dB the D12a shell energy.
D15b: joint least squares of the smooth basis plus one coefficient s on dB (labelled diagnostic).
Level positions are float64 (diagnostic, as D11-D14); statistics are mpmath.
AME2020 is the comparison boundary only. Nothing is wired.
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
from mpmath import mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

set_compute_dps(30)


def fit(rows, res):
    X = [P.smooth_basis(r) for r in rows]
    c = P.lstsq(X, res)
    return [a - mp.fsum(ci * x for ci, x in zip(c, xr)) for a, xr in zip(res, X)]


def arm(rows, dB):
    res = [r["Bp"] - r["Ba"] for r in rows]
    hv = [i for i, r in enumerate(rows) if r["A"] > 40]
    lt = [i for i, r in enumerate(rows) if r["A"] <= 40]
    pb = [i for i, r in enumerate(rows) if r["Z"] == 82 and r["N"] == 126][0]
    d1 = fit(rows, res)
    d15 = fit(rows, [a + b for a, b in zip(res, dB)])
    X = [list(P.smooth_basis(r)) + [-b] for r, b in zip(rows, dB)]
    s = P.lstsq(X, res)[-1]
    return dict(rms_heavy_D1=P.rms([d1[i] for i in hv]), rms_heavy_D15a=P.rms([d15[i] for i in hv]),
                rms_light_D1=P.rms([d1[i] for i in lt]), rms_light_D15a=P.rms([d15[i] for i in lt]),
                Pb208_D1=d1[pb], Pb208_D15a=d15[pb], s_star_joint_DIAGNOSTIC=s)


def main():
    rng = F.LAM / 2
    f1 = S.rows_at(S.F1_SHA)
    acc = defaultdict(list)
    for r in f1:
        acc[r["A"]].append(float(r["Bp"]) / r["A"])
    K.SBAR.update({A: sum(v) / len(v) for A, v in acc.items()})
    dB, _ = S.shell_dB(f1, 1.2, rng)
    key = {(r["Z"], r["N"]): i for i, r in enumerate(f1)}
    rad = [r for r in S.rows_at(S.RADIAL_SHA) if (r["Z"], r["N"]) in key]
    out = {"radial": arm(rad, [dB[key[(r["Z"], r["N"])]] for r in rad]), "F1": arm(f1, dB)}
    for k, v in out.items():
        print(k, P._fmt(v))
    r = out["radial"]
    preds = {"P24": r["rms_heavy_D1"] - r["rms_heavy_D15a"] >= mp.mpf("0.5")
             and mp.mpf("0.75") <= r["s_star_joint_DIAGNOSTIC"] <= mp.mpf("1.3")}
    print("predictions", preds)
    w = WitnessBuilder("shell-coulomb-attribution-frdm-refit", engine="mpmath")
    w.set_description("D15: D12a shell energy with the D1 smooth basis refit to B_pred + dB - B_AME "
                      "(FRDM-style), radial and F1 baselines; joint s* labelled diagnostic; nothing wired.")
    for k, v in P._fmt(out).items():
        w.add_data(k, v)
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, preds, Path(__file__).resolve().parent / "PREREGISTRATION.md", "PREREGISTRATION.md addendum D15")
    w.save()


if __name__ == "__main__":
    main()
