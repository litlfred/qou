#!/usr/bin/env python3
"""D19 (preregistered addendum 2026-12-05): do the strand-pair surface and spin-orbit make the
S2n drops at N = 50, 82?

G(N) = 2B(Z,N) - B(Z,N-2) - B(Z,N+2) averaged over even-Z nuclides (A >= 40) at N in
{20, 28, 50, 82, 126}: AME2020, the F1 production baseline, and baseline + D12a shell energy at
range lambda_bar_pi / k, k = 1, 2, 3; also on the D15a refit smooth part. Level positions are
float64 (diagnostic, as D11-D18); statistics are mpmath. AME2020 is the comparison boundary only.
No fitted constant. Nothing is wired.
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
from mpmath import mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

set_compute_dps(30)
MAGIC_N = (20, 28, 50, 82, 126)


def drops(rows, vals):
    """Mean G(N) over even-Z rows (A >= 40) with both neighbours present."""
    v = {(r["Z"], r["N"]): vals[i] for i, r in enumerate(rows)}
    out = {}
    for n in MAGIC_N:
        g = [2 * v[(r["Z"], n)] - v[(r["Z"], n - 2)] - v[(r["Z"], n + 2)]
             for r in rows if r["N"] == n and r["Z"] % 2 == 0 and r["A"] >= 40
             and (r["Z"], n - 2) in v and (r["Z"], n + 2) in v]
        out[n] = (P.mean(g), len(g)) if g else (None, 0)
    return out


def refit_vals(rows, dB, key):
    """B values with the D1 smooth part refit with dB in place: B = Ba + (fit residual)."""
    res = [r["Bp"] - r["Ba"] + (d if key else 0) for r, d in zip(rows, dB)]
    resid = R.fit(rows, res)
    return [r["Ba"] + e for r, e in zip(rows, resid)]


def main():
    f1 = S.rows_at(S.F1_SHA)
    acc = defaultdict(list)
    for r in f1:
        acc[r["A"]].append(float(r["Bp"]) / r["A"])
    K.SBAR.update({A: sum(v) / len(v) for A, v in acc.items()})
    ame = [r["Ba"] for r in f1]
    out = {"AME": drops(f1, ame), "PROD": drops(f1, [r["Bp"] for r in f1])}
    dBs = {}
    for k in (1, 2, 3):
        print("k", k, flush=True)
        dB, _ = S.shell_dB(f1, 1.2, F.LAM / k)
        dBs[k] = dB
        out[f"PROD+dB_k{k}"] = drops(f1, [r["Bp"] + d for r, d in zip(f1, dB)])
        out[f"REFIT+dB_k{k}"] = drops(f1, [r["Ba"] + e for r, e in zip(f1, R.fit(
            f1, [r["Bp"] - r["Ba"] + d for r, d in zip(f1, dB)]))])
    out["REFIT_noshell"] = drops(f1, [r["Ba"] + e for r, e in zip(f1, R.fit(f1, [r["Bp"] - r["Ba"] for r in f1]))])
    flat = {a: {str(n): (P._fmt(g) if g is not None else None) for n, (g, c) in t.items()}
            for a, t in out.items()}
    counts = {str(n): out["AME"][n][1] for n in MAGIC_N}
    for a, t in flat.items():
        print(a, t, flush=True)
    G = {a: {n: t[n][0] for n in MAGIC_N} for a, t in out.items()}
    ame_g, prod = G["AME"], G["PROD"]
    ref = {k: G[f"REFIT+dB_k{k}"] for k in (1, 2, 3)}
    p2 = G["PROD+dB_k2"]
    preds = {
        "P33": all(p2[n] >= mp.mpf("2.5") for n in (50, 82)),
        "P34": all(abs(p2[n] - ame_g[n]) < abs(prod[n] - ame_g[n]) for n in MAGIC_N),
        "P35": all(abs(G["PROD+dB_k3"][n] - G["PROD+dB_k1"][n]) >= 1 for n in (50, 82)),
        "P36": p2[50] >= p2[82] * mp.mpf("0.9") and p2[82] > p2[126],
    }
    print("predictions", preds, flush=True)
    w = WitnessBuilder("shell-coulomb-attribution-surface-gap", engine="mpmath")
    w.set_description("D19: S2n drop G(N) at N = 20, 28, 50, 82, 126 from AME2020, the F1 production "
                      "baseline and baseline + D12a shell energy at range lambda_bar_pi/k; nothing wired.")
    w.add_data("G_MeV", flat)
    w.add_data("n_nuclides_per_N", counts)
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, preds, Path(__file__).resolve().parent / "PREREGISTRATION.md", source="PREREGISTRATION.md addendum D19")
    w.save()


if __name__ == "__main__":
    main()
