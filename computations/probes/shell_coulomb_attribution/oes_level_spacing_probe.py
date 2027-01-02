#!/usr/bin/env python3
"""D17 (preregistered addendum 2026-12-05): odd-even staggering from single-particle level spacing.

Model: eps/2, half the gap between the last filled and first empty Kramers pair of the D12a
spherical spectrum, at even N (and even Z). AME2020: band means of the three-point filter at
even and odd centres. Level positions are float64 (diagnostic, as D11-D16); statistics are mpmath.
AME2020 is the comparison boundary only. No pairing term and no fitted constant. Nothing is wired.
"""
from __future__ import annotations

from collections import defaultdict
import json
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
BANDS = ((17, 56), (57, 150), (151, 300))


def ame_table():
    ame = json.loads((P.COMP / "data" / "ame2020.json").read_text(), parse_float=str)["entries"]
    return {(int(e["Z"]), int(e["A"]) - int(e["Z"])): mp.mpf(str(e["binding_energy_total_keV"])) / 1000
            for e in ame if not e.get("binding_energy_per_A_estimated")}


def delta3(B, Z, N, along):
    """(-1)^x [2B(x) - B(x-1) - B(x+1)] / 2 along N or Z; None if a neighbour is missing."""
    k = [(Z, N + d) if along == "N" else (Z + d, N) for d in (-1, 0, 1)]
    if not all(x in B for x in k):
        return None
    x = N if along == "N" else Z
    return (-1) ** x * (2 * B[k[1]] - B[k[0]] - B[k[2]]) / 2


def kramers(A, C, rng):
    e, d = K.box_levels(A, F.LAM, C, False, rng)
    return [float(ei) for ei, di in zip(e, d) for _ in range(int(di) // 2)]


def main():
    rng, C = F.LAM / 2, float(-(P.Q0 - 1))
    acc = defaultdict(list)
    for r in S.rows_at(S.F1_SHA):
        acc[r["A"]].append(float(r["Bp"]) / r["A"])
    K.SBAR.update({A: sum(v) / len(v) for A, v in acc.items()})  # depth rule as D12
    B = ame_table()
    cache = {}
    out = {}
    for lo, hi in BANDS:
        model, even, odd = [], {"N": [], "Z": []}, {"N": [], "Z": []}
        for (Z, N) in B:
            A = Z + N
            if not lo <= A <= hi or A not in K.SBAR:
                continue
            for along, x in (("N", N), ("Z", Z)):
                d3 = delta3(B, Z, N, along)
                if d3 is not None:
                    (even if x % 2 == 0 else odd)[along].append(d3)
                if x % 2 == 0 and x >= 2:
                    if A not in cache:
                        cache[A] = kramers(A, C, rng)
                    p = cache[A]
                    model.append(mp.mpf(repr((p[x // 2] - p[x // 2 - 1]) / 2)))
        ame_diff = {k: P.mean(even[k]) - P.mean(odd[k]) for k in ("N", "Z")}
        out[f"A{lo}-{hi}"] = dict(
            model_half_gap_mean_MeV=P.mean(model), model_n=len(model),
            model_frac_zero_gap=mp.mpf(sum(1 for m in model if m == 0)) / len(model),
            ame_delta3_even_N=P.mean(even["N"]), ame_delta3_odd_N=P.mean(odd["N"]),
            ame_delta3_even_Z=P.mean(even["Z"]), ame_delta3_odd_Z=P.mean(odd["Z"]),
            ame_diff_N=ame_diff["N"], ame_diff_Z=ame_diff["Z"],
            ame_diff_mean=(ame_diff["N"] + ame_diff["Z"]) / 2)
        print(lo, hi, P._fmt(out[f"A{lo}-{hi}"]), flush=True)
    a, b = out["A17-56"], out["A57-150"]
    preds = {
        "P27": abs(a["model_half_gap_mean_MeV"] / a["ame_diff_mean"] - 1) <= mp.mpf("0.4"),
        "P28": a["model_half_gap_mean_MeV"] >= mp.mpf("1.5") * b["model_half_gap_mean_MeV"]
        and a["ame_diff_mean"] >= mp.mpf("1.5") * b["ame_diff_mean"],
    }
    print("predictions", preds)
    w = WitnessBuilder("shell-coulomb-attribution-oes-level-spacing", engine="mpmath")
    w.set_description("D17: half single-particle gap of the D12a spherical spectrum at even N and Z "
                      "against the AME2020 three-point odd-even signature, by band; nothing wired.")
    for k, v in P._fmt(out).items():
        w.add_data(k, v)
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, preds, Path(__file__).resolve().parent / "PREREGISTRATION.md", "PREREGISTRATION.md addendum D17")
    w.save()


if __name__ == "__main__":
    main()
