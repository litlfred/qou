#!/usr/bin/env python3
"""Compare the partition weight in <c>_beta for chirality_avg_content_atomic.py
(bean qou-gl58).

<c>_beta = sum_l w_l chi^l(beta) c(l) / sum_l w_l chi^l(beta), where c(l) is the
total content. We compute it with four weights on the same exact (mpmath)
characters:

  A  classical Plancherel  dim_q(l)^2/[n]_q!  with [m]_q = (q^m-1)/(q-1)
     (what chirality_avg_content_atomic.py uses today)
  B  symmetric Plancherel  dim_q(l)^2/[n]_q!  with [m]_q = (q^m-q^-m)/(q-q^-1)
  C  Markov y_l at convention D (z = q^3/(q^2+1))
     -- the weight prop:chirality-writhe-ribbon-derivation writes in its
        statement: <c> = sum y_l chi^l kappa_l / sum y_l chi^l
  D  tau(e_l) = y_l f^l -- the weight prop:knot-factor-spectral-form uses
     in the Gram pairing (for comparison only; it is not the ribbon block's
     weight for <c>)

The characters come from build_seminormal_matrices_mp (mpmath, no float64).
q is the proton pin. Weights C and D vanish on shapes with >= 3 rows.
Writes no witness: comparison probe for an owner card.
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent.parent))
import _path_bridge  # noqa: F401,E402

from mpmath import mp, mpf  # noqa: E402

from _precision import set_compute_dps  # noqa: E402
from hecke_characters import (  # noqa: E402
    build_seminormal_matrices_mp, partitions_of, young_hooks, specht_dim)
from y_lambda_su_n import y_lambda_su_n  # noqa: E402
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402

set_compute_dps()
Q = mpf(Q_50_DIGIT_STR)
QI = 1 / Q
H = Q - QI

ATOMS = [("D", 6, [1, 2, -1, 4, -5, 4]),
         ("T", 9, [1, 2, -1, 4, -5, 4, 7, -8, 7]),
         ("3He", 9, [1, 2, -1, 4, 5, -4, 7, -8, 7])]


def br_cl(m):
    return (Q ** m - 1) / (Q - 1)


def br_sym(m):
    return (Q ** m - QI ** m) / H


def plancherel(shape, br):
    n = sum(shape)
    fac = mp.fprod(br(k) for k in range(1, n + 1))
    d = fac / mp.fprod(br(h) for h in young_hooks(shape))
    return d * d / fac


def content(shape):
    return sum(j - i for i, r in enumerate(shape) for j in range(r))


def chi(shape, word):
    sig, dim, _ = build_seminormal_matrices_mp(tuple(shape), Q)
    if dim == 0:
        return mpf(0)
    M = mp.eye(dim)
    for g in word:
        s = sig[abs(g) - 1]
        M = M * (s if g > 0 else s - H * mp.eye(dim))  # sigma^-1 = sigma - h
    return sum(M[i, i] for i in range(dim))


def avg(weights, chis, conts):
    num = mp.fsum(weights[s] * chis[s] * conts[s] for s in chis)
    den = mp.fsum(weights[s] * chis[s] for s in chis)
    return num / den


def main():
    print(f"q = proton pin, dps = {mp.dps}")
    for name, n, word in ATOMS:
        parts = [tuple(p) for p in partitions_of(n)]
        chis = {s: chi(s, word) for s in parts}
        conts = {s: content(s) for s in parts}
        y = y_lambda_su_n(n, Q, 2)
        yd = {s: y.get(s, mpf(0)) for s in parts}
        W = {
            "A classical dim_q^2/[n]!": {s: plancherel(s, br_cl) for s in parts},
            "B symmetric dim_q^2/[n]!": {s: plancherel(s, br_sym) for s in parts},
            "C Markov y_l (conv. D)": yd,
            "D tau(e_l) = y_l f^l": {s: yd[s] * specht_dim(s) for s in parts},
        }
        print(f"\n{name}  n={n}  writhe={sum(1 if g > 0 else -1 for g in word)}")
        for k, w in W.items():
            print(f"  {k:28s} <c> = {mp.nstr(avg(w, chis, conts), 15)}")


if __name__ == "__main__":
    sys.exit(main())
