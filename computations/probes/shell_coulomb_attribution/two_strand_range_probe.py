#!/usr/bin/env python3
"""D12 (preregistered addendum 2026-12-04 16:30Z): surface range lambda_bar_pi / 2.

Production bonds use one conjugate strand pair (p = 2, portCap_two_eq_cap3Strand). Under
CrossingStrandBondRangeHypothesis (strands_compose) a k-strand bond has range lambda_bar_pi / k,
so k = 2 gives lambda_bar_pi / 2. Otherwise as D11 (Kruppa smoothing, corpus C, depth rule).
D12a: production radius lambda_bar_pi. D12b: corpus FCC packing radius 1.172 fm.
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
from mpmath import mp  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

mp.dps = 30
K_STRANDS = 2


REGISTERED_INPUTS = "f6687a4fd098e674ec5f0c1e154e6a758e68f93d"  # commit of the registered run (owner ruling 2026-12-27)


def main():
    P.pin_inputs(REGISTERED_INPUTS)
    rows = P.load_rows()
    heavy = [r for r in rows if r["A"] >= 16]
    acc = defaultdict(list)
    for r in heavy:
        acc[r["A"]].append(float(r["Bp"]) / r["A"])
    K.SBAR.update({A: sum(v) / len(v) for A, v in acc.items()})
    res = [r["Bp"] - r["Ba"] for r in heavy]
    X = [P.smooth_basis(r) for r in heavy]
    coef = P.lstsq(X, res)
    rt = [a - mp.fsum(c * x for c, x in zip(coef, xr)) for a, xr in zip(res, X)]
    C = float(-(P.Q0 - 1))
    rng = F.LAM / K_STRANDS
    R208 = F.LAM * 208 ** (1.0 / 3.0)
    t = F.np.linspace(0, R208 + 10 * F.LAM, 200001)
    f = F.fold_shape(t, R208, rng) / F.fold_shape(F.np.array([0.0]), R208, rng)[0]
    thick = float(t[F.np.argmax(f < 0.1)] - t[F.np.argmax(f < 0.9)])
    out = {"range_fm": mp.mpf(repr(rng)), "t10_90_A208_fm": mp.mpf(repr(thick)),
           "D12a_production_radius": K.run(heavy, rt, F.LAM, C, rng),
           "D12b_corpus_fcc_packing_radius": K.run(heavy, rt, K.R0_FCC_FM, C, rng)}
    for k, v in out.items():
        print(k, P._fmt(v))
    a, b = out["D12a_production_radius"], out["D12b_corpus_fcc_packing_radius"]
    preds = {"P18": a["rms_heavy_after"] < a["rms_heavy_before"],
             "P19": all(b["dE_magic_A208_hw"][n] < 0 for n in (28, 50, 82, 126))}
    print("predictions", preds)
    w = WitnessBuilder("shell-coulomb-attribution-two-strand-range", engine="mpmath")
    w.set_description("D12: Kruppa Strutinsky for the folded-Yukawa well with range lambda_bar_pi/2 "
                      "(production p = 2 bond rule under the bond-range hypothesis); nothing wired.")
    # float64-intentional: level positions come from a float64 finite-difference radial solve
    # (grid h = 1/12 fm); the discretisation error dominates float64 rounding, so the witness
    # values are diagnostic level-structure numbers, never exact or scored quantities.
    for k, v in P._fmt(out).items():  # float64-intentional (see comment above)
        w.add_data(k, v)
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, preds, Path(__file__).resolve().parent / "PREREGISTRATION.md", source="PREREGISTRATION.md addendum D12")
    w.save()


if __name__ == "__main__":
    main()
