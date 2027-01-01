#!/usr/bin/env python3
"""D13 (preregistered addendum 2026-12-04 19:20Z): re-detrended test of the D12a shell energy.

D12a geometry exactly (Yukawa range lambda_bar_pi / 2, production radius, corpus C, Kruppa
smoothing). The four-term smooth basis of D1 is refitted to (B_pred - B_AME) + dB, so the smooth
part of the Strutinsky energy is absorbed as in any mass formula. Diagnostic only; no
coefficient enters the compute. AME2020 is the comparison boundary only. Nothing is wired.
"""
from __future__ import annotations

from collections import defaultdict
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import shell_coulomb_attribution_probe as P  # noqa: E402
import folded_yukawa_probe as F  # noqa: E402
import kruppa_radius_probe as K  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

set_compute_dps(30)


def detrend(rows, y):
    X = [P.smooth_basis(r) for r in rows]
    coef = P.lstsq(X, y)
    return [a - mp.fsum(c * x for c, x in zip(coef, xr)) for a, xr in zip(y, X)], coef


def binned(rows, rt, key):
    b = {}
    for r, x in zip(rows, rt):
        b.setdefault(min(P.magic_dist(r[key]), 4), []).append(x)
    return {d: P.mean(v) for d, v in sorted(b.items())}


REGISTERED_INPUTS = "51f4e795303b764c5fc189b9ecff777f1bf80708"  # commit of the registered run (owner ruling 2026-12-27)


def main():
    P.pin_inputs(REGISTERED_INPUTS)
    rows = P.load_rows()
    heavy = [r for r in rows if r["A"] >= 16]
    acc = defaultdict(list)
    for r in heavy:
        acc[r["A"]].append(float(r["Bp"]) / r["A"])
    K.SBAR.update({A: sum(v) / len(v) for A, v in acc.items()})
    C = float(-(P.Q0 - 1))
    rng = F.LAM / 2
    cache = {}
    dB = []
    for i, r in enumerate(heavy):
        if i % 500 == 0:
            print(f"  row {i}/{len(heavy)}", flush=True)
        A = r["A"]
        if A not in cache:
            cache[A] = (K.box_levels(A, F.LAM, C, False, rng), K.box_levels(A, F.LAM, 0, True))
        g = 1.2 * float(P.hbar_omega(A))
        a = K.kruppa_dE(cache[A][0], cache[A][1], r["Z"], g)[0]
        b = K.kruppa_dE(cache[A][0], cache[A][1], r["N"], g)[0]
        dB.append(mp.mpf(repr(float(-(a + b)))))
    res = [r["Bp"] - r["Ba"] for r in heavy]
    rt0, coef0 = detrend(heavy, res)
    rt1, coef1 = detrend(heavy, [a + b for a, b in zip(res, dB)])
    hv = [i for i, r in enumerate(heavy) if r["A"] > 40]
    lt = [i for i, r in enumerate(heavy) if r["A"] <= 40]
    names = ["A", "A^2/3", "(N-Z)^2/A", "Z(Z-1)/A^1/3"]
    pb = [i for i, r in enumerate(heavy) if r["Z"] == 82 and r["N"] == 126][0]
    out = dict(
        rms_heavy_before=P.rms([rt0[i] for i in hv]), rms_heavy_after=P.rms([rt1[i] for i in hv]),
        rms_light_before=P.rms([rt0[i] for i in lt]), rms_light_after=P.rms([rt1[i] for i in lt]),
        binned_Z_before=binned(heavy, rt0, "Z"), binned_Z_after=binned(heavy, rt1, "Z"),
        binned_N_before=binned(heavy, rt0, "N"), binned_N_after=binned(heavy, rt1, "N"),
        coef_before=dict(zip(names, coef0)), coef_after=dict(zip(names, coef1)),
        dB_Pb208=dB[pb], residual_Pb208_before=rt0[pb], residual_Pb208_after=rt1[pb],
        mean_dB=P.mean(dB),
    )
    for k, v in out.items():
        print(k, P._fmt(v))
    dipZ0 = out["binned_Z_before"][4] - out["binned_Z_before"][0]
    dipZ1 = out["binned_Z_after"][4] - out["binned_Z_after"][0]
    dipN0 = out["binned_N_before"][4] - out["binned_N_before"][0]
    dipN1 = out["binned_N_after"][4] - out["binned_N_after"][0]
    out.update(dip_Z_before=dipZ0, dip_Z_after=dipZ1, dip_N_before=dipN0, dip_N_after=dipN1)
    print("dips", P._fmt([dipZ0, dipZ1, dipN0, dipN1]))
    preds = {"P20": out["rms_heavy_after"] < out["rms_heavy_before"],
             "P21": abs(dipZ1) < abs(dipZ0) and abs(dipN1) < abs(dipN0)}
    print("predictions", preds)
    w = WitnessBuilder("shell-coulomb-attribution-redetrend", engine="mpmath")
    w.set_description("D13: D12a shell energy with the smooth basis refitted (re-detrended); "
                      "diagnostic only, nothing wired.")
    for k, v in P._fmt(out).items():
        w.add_data(k, v)
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, preds, Path(__file__).resolve().parent / "PREREGISTRATION.md", source="PREREGISTRATION.md addendum D13")
    w.save()


if __name__ == "__main__":
    main()
