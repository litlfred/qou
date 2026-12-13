#!/usr/bin/env python3
"""How special is the electroweak vev fixed point? (bean qou-wk5c)

Look-elsewhere test over 90 neighbouring choices of the Bring-Schwinger cubic.
q0 is the exact rational from Q_50_DIGIT_STR; each cubic is solved with sympy
nsolve at 50 bits of headroom (prec argument, no global precision setting).
CODATA values enter only the comparison column. Preregistration: PREREGISTRATION.md.
"""
import itertools
import json
import os
from fractions import Fraction

import sympy as sp

from qou_substrate.codata import codata
from qou_substrate.constants import Q_50_DIGIT_STR

HERE = os.path.dirname(os.path.abspath(__file__))
PREC = 50
q0 = sp.Rational(Fraction(Q_50_DIGIT_STR))
PI = sp.pi


def qb(n):
    return (q0 ** n - q0 ** (-n)) / (q0 - 1 / q0)


def n_v(e, z, s, c):
    d = qb(2) / 2
    tree = q0 * qb(4) * qb(6) * qb(8) * d ** e + sp.Rational(z) / PI
    H = qb(2) / (8 * PI)
    hb = 1 - 1 / q0
    a = sp.Symbol("a")
    f = 1 / a - tree + a * s * H * (1 - c * hb ** 2 * a)
    guess = (1 / tree).evalf(PREC)
    root = sp.nsolve(f, a, guess, prec=PREC)
    return (1 / root).evalf(PREC)


def main():
    gf = sp.Rational(Fraction(codata("Fermi coupling constant").value_str))
    gf_sig = sp.Rational(Fraction(codata("Fermi coupling constant").uncertainty_str))
    mp_mev = sp.Rational(Fraction(codata("proton mass energy equivalent in MeV").value_str))
    v_exp = 1 / sp.sqrt(sp.sqrt(2) * gf)
    nv_exp = (v_exp / (mp_mev / 1000)).evalf(PREC)
    sig_ppb = (gf_sig / (2 * gf) * 10 ** 9).evalf(PREC)

    rows = []
    zs = ["0", "1/2", "2/3", "1", "3/2", "2"]
    for e, z in itertools.product((0, 1, 2), zs):
        for s, c in ((0, 0), (1, 0), (1, 1), (-1, 0), (-1, 1)):
            nv = n_v(e, z, s, c)
            ppb = ((nv - nv_exp) / nv_exp * 10 ** 9).evalf(20)
            rows.append({"e": e, "z": z, "s": s, "c": c, "N_v": str(nv.evalf(20)),
                         "ppb": float(ppb), "sigma": float(ppb / sig_ppb),
                         "corpus": (e, z, s, c) == (1, "1", 1, 1)})
    rows.sort(key=lambda r: abs(r["ppb"]))
    corpus = next(r for r in rows if r["corpus"])
    others = [r for r in rows if not r["corpus"]]
    nearest = min(others, key=lambda r: abs(r["ppb"] - corpus["ppb"]))
    res = {"bean": "qou-wk5c", "sigma_ppb": float(sig_ppb), "N_v_exp": str(nv_exp.evalf(20)),
           "M1_within_1sigma": sum(1 for r in rows if abs(r["sigma"]) <= 1),
           "M1_within_3sigma": sum(1 for r in rows if abs(r["sigma"]) <= 3),
           "M2_corpus": corpus,
           "M3_nearest_other": nearest,
           "M3_gap_sigma": abs(nearest["ppb"] - corpus["ppb"]) / float(sig_ppb),
           "closest_ten": rows[:10], "all": rows}
    with open(os.path.join(HERE, "vev_genericity_results.json"), "w") as fh:
        json.dump(res, fh, indent=1)
    print(json.dumps({k: res[k] for k in res if k not in ("all",)}, indent=1))


if __name__ == "__main__":
    main()
