"""Hecke Jucys-Murphy content sum on the two-row isospin shape vs the asymmetry A-law (prereg 2).

J_q(a,b) = sum over boxes of q^c [c]_q = sum (q^{2c} - 1)/(q - 1/q); rows of length a = A/2+T (contents
0..a-1) and b = A/2-T (contents -1..b-2); closed geometric sums, valid for real a, b. mpmath, 50 digits.
"""
import json, os, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
for r in ("tools/qou-substrate/python", "computations/substrate", "computations"):
    sys.path.insert(0, str(REPO / r))
import mpmath as mp
from q_parameter import q_at
mp.mp.dps = 50
q = q_at(50); h = q - 1 / q; Q = q * q

def row(start, length):  # sum_{c=start}^{start+length-1} (q^{2c}-1)/h
    return (Q**start * (Q**length - 1) / (Q - 1) - length) / h

def row1(start, length):  # classical sum of contents
    return length * start + length * (length - 1) / 2

def J(A, T, f):
    a, b = A / 2 + T, A / 2 - T
    return f(0, a) + f(-1, b)

A = [mp.mpf(x) for x in (28, 65, 120, 200)]
T = [mp.mpf(x) for x in ("2.6", "4.643", "9.5", "18.5")]
g = [mp.mpf(x) for x in ("85.4", "80.2", "55.0", "32.3")]
f = [(J(a, t, row) - J(a, 0, row)) / (J(a, t, row1) - J(a, 0, row1)) for a, t in zip(A, T)]
ratio = [gi / fi for gi, fi in zip(g, f)]
spread = max(ratio) / min(ratio)
res = {"f": [mp.nstr(x, 8) for x in f], "g_over_f_E0": [mp.nstr(x, 6) for x in ratio],
       "spread": mp.nstr(spread, 6), "check_dirac": mp.nstr(J(A[0], T[0], row1) - J(A[0], 0, row1) - T[0] * (T[0] + 1), 5),
       "P1_overshoot_f_A200_gt_100": bool(f[-1] > 100), "pass": bool(spread <= mp.mpf("1.3"))}
(HERE / "result.json").write_text(json.dumps(res, indent=2) + "\n"); print(json.dumps(res, indent=2))
