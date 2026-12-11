#!/usr/bin/env python3
"""R1 / M2 follow-up (bean qou-2k68): the sl_2(R) axis velocity u/w of every even-length braid word
in sigma_1^{+-1}, sigma_2^{+-1} of length <= 6 on V_(2,1) (orthogonal seminormal form).

PRE-REGISTERED PREDICTIONS (written before the first run):
  V1  at q = 1 the representation is orthogonal, so every rho(beta) is a rotation and u = 0: every
      word with w != 0 near q = 1 has u^2/w^2 = h^2 g_beta(q) with g_beta finite at q = 1
      (h = q - q^-1). Velocities are O(h): the classical point is the rest frame.
  V2  no word has u^2/w^2 = (q - 1)^2 identically (covariance at c_q), and none has g_beta = 1
      identically other than words on the photon-vertex axis.
Exact sympy over Q(q, b), b^2 = (q^4+q^2+1)/(q^2+1)^2. Point values not needed. No float64.
"""
from __future__ import annotations

import itertools
import json
from pathlib import Path

import sympy as sp

HERE = Path(__file__).resolve().parent
q, b = sp.symbols("q b", positive=True)
h = q - 1 / q
B2 = (q**4 + q**2 + 1) / (q**2 + 1) ** 2
S = {1: sp.diag(q, -1 / q), 2: sp.Matrix([[-1 / (q**3 + q), b], [b, h + 1 / (q**3 + q)]])}
SI = {k: (v - h * sp.eye(2)) for k, v in S.items()}  # sigma^-1 = sigma - h (Hecke quadratic)


def red(e):
    e = sp.expand(sp.together(e))
    e = sp.expand(e.subs(b**2, B2)) if e.has(b) else e
    for _ in range(4):
        e = sp.expand(sp.together(e)).subs(b**2, B2)
    return sp.factor(sp.simplify(e))


def rho(word):
    M = sp.eye(2)
    for g in word:
        M = M * (S[abs(g)] if g > 0 else SI[abs(g)])
    return M


def canon(word):
    rots = [tuple(word[i:] + word[:i]) for i in range(len(word))]
    return min(rots)  # conjugation by cyclic rotation preserves the axis class up to Ad; keep one rep


def main():
    letters = [1, -1, 2, -2]
    seen, rows = set(), []
    V1 = V2 = True
    ratios = {}
    for L in (2, 4, 6):
        for word in itertools.product(letters, repeat=L):
            word = list(word)
            if any(word[i] == -word[i + 1] for i in range(L - 1)) or word[0] == -word[-1]:
                continue  # skip non-reduced (cyclically) words
            c = canon(word)
            if c in seen:
                continue
            seen.add(c)
            M = rho(word)
            k12 = red((M[0, 1] - M[1, 0]) / 2)
            if k12 == 0:
                rows.append({"word": word, "w": "0"})
                continue
            u2 = red(((M[0, 0] - M[1, 1]) / 2) ** 2 + ((M[0, 1] + M[1, 0]) / 2) ** 2)
            r = red(u2 / k12**2)
            g = red(r / h**2)
            g1 = sp.limit(g, q, 1)
            ok1 = g1.is_finite
            V1 &= bool(ok1)
            cov = sp.simplify(r - (q - 1) ** 2) == 0
            V2 &= not cov
            ratios.setdefault(str(g), []).append(word)
            rows.append({"word": word, "u2_over_w2": str(r), "g": str(g), "g_at_q1": str(g1), "covariant": cov})
    print("words:", len(rows), "| distinct g:", len(ratios))
    for g, ws in sorted(ratios.items(), key=lambda t: len(t[0]))[:12]:
        print("  g =", g, "| e.g.", ws[0], f"({len(ws)} words)")
    print("V1", V1, "| V2", V2)
    out = {"description": "qou-2k68 M2 follow-up: sl2(R) axis velocities of braid words on V_(2,1)",
           "predictions": {"V1": V1, "V2": V2}, "distinct_g": {g: [str(w) for w in ws] for g, ws in ratios.items()},
           "rows": rows}
    from qou_substrate.witness import WitnessBuilder  # noqa: PLC0415
    WitnessBuilder.stamp_staleness_metadata(out, script_path=__file__, engine="sympy", q0_anchor=False,
                                            q0_anchor_reason="exact identities in Q(q); no q0 evaluation")
    (HERE / "sl2r-velocity-family.witness.json").write_text(json.dumps(out, indent=2) + "\n")


if __name__ == "__main__":
    main()
