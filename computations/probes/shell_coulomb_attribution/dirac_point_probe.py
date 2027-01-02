#!/usr/bin/env python3
"""D5 (preregistered addendum): shell correction at the corpus Dirac spin-orbit point.

C = -(q0 - 1), D = -(q0 - 1)/4 is the premise of the §3b-cond class
QOU.MassTheory.RadialSpinOrbitReductionHypothesis; D = -(q0 - 1)^2 is the bare-Dirac point.
Result is Conditional on that class. AME2020 is the comparison boundary only. mpmath only.
"""
from __future__ import annotations

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import shell_coulomb_attribution_probe as P  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


REGISTERED_INPUTS = "2c857ac5c129c43551ee61c9a21f0219ed653135"  # commit of the registered run


def main():
    P.pin_inputs(REGISTERED_INPUTS)
    rows = P.load_rows()
    heavy = [r for r in rows if r["A"] >= 16]
    res = [r["Bp"] - r["Ba"] for r in heavy]
    X = [P.smooth_basis(r) for r in heavy]
    coef = P.lstsq(X, res)
    rt = [a - mp.fsum(c * x for c, x in zip(coef, xr)) for a, xr in zip(res, X)]
    q = P.Q0
    pts = {"class_dirac_woods_saxon": (-(q - 1), -(q - 1) / 4),
           "bare_dirac": (-(q - 1), -(q - 1) ** 2)}
    out = {}
    for name, (C, D) in pts.items():
        dB, cache = P.shell_dB(heavy, P.levels(C, D), mp.mpf("1.2"))
        new = [a + b for a, b in zip(rt, dB)]
        hv = [i for i, r in enumerate(heavy) if r["A"] > 40]
        lt = [i for i, r in enumerate(heavy) if r["A"] <= 40]
        out[name] = dict(
            C=C, D=D,
            dE_magic={n: cache.get(n) for n in (28, 50, 82, 126)},
            rms_heavy_before=P.rms([rt[i] for i in hv]), rms_heavy_after=P.rms([new[i] for i in hv]),
            rms_light_before=P.rms([rt[i] for i in lt]), rms_light_after=P.rms([new[i] for i in lt]),
            best_scale=-mp.fsum(a * b for a, b in zip(rt, dB)) / mp.fsum(b * b for b in dB),
            pb208_dB=next(b for r, b in zip(heavy, dB) if r["Z"] == 82 and r["N"] == 126))
    c = out["class_dirac_woods_saxon"]
    p5 = all(c["dE_magic"][n] < 0 for n in (28, 50, 82, 126)) and c["rms_heavy_after"] < c["rms_heavy_before"]
    b = out["bare_dirac"]
    p6 = not (b["rms_heavy_after"] < b["rms_heavy_before"])
    out["predictions"] = dict(P5=p5, P6=p6)
    return out


if __name__ == "__main__":
    o = P._fmt(main())
    for k, v in o.items():
        print(k, v)
    w = WitnessBuilder("shell-coulomb-attribution-dirac-point", engine="mpmath")
    w.set_description("D5: Strutinsky shell correction at the corpus Dirac spin-orbit point "
                      "(Conditional on RadialSpinOrbitReductionHypothesis); nothing wired.")
    for k, v in o.items():
        w.add_data(k, v)
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, o["predictions"], Path(__file__).resolve().parent / "PREREGISTRATION.md", source="PREREGISTRATION.md addendum")
    w.save()
