#!/usr/bin/env python3
"""Exact FCC cluster Coulomb energy as a lattice response (issue #12015, option 1).

Assertions (checked here with exact rationals; mpmath only for the final sign evaluation):
 E1  A pair sum E(S) = sum_{i<j} G(r_i - r_j) over any finite FCC cluster S is exactly
     e1*G0 + e2/(pi^2 G0) + e3 with rational e_i (linearity of the exact Green table).
 E2  The order of two placements is the sign of a difference of such forms; it is decided
     here by a 90-dps evaluation with margin >> rounding error.
 E3  Bordered-inverse update: with M = G_SS (symmetric positive definite), adding a site s
     with column c and diagonal g gives M'^-1 = [[M^-1 + u u^T/k, -u/k],[-u^T/k, 1/k]],
     u = M^-1 c, k = g - c^T u  (k is the Schur complement). Checked against a direct
     inverse at 90 dps on nested FCC clusters.
No measured value is used; G is the Watson combinatorial FCC Green function normalised so
12 G(r) - sum_nn G(r+e) = 4 delta.
"""
from fractions import Fraction
from itertools import product, combinations
import sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import mpmath as mp
from fcc_lattice_green_exact import exact_fcc_green_table, _rep, WatsonFccExactEvaluator

from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(90)
TABLE = exact_fcc_green_table(8)

def pair_form(S):
    tot = [Fraction(0)] * 3
    for a, b in combinations(S, 2):
        d = tuple(x - y for x, y in zip(a, b))
        t = TABLE[_rep(d)]
        for k in range(3): tot[k] += t[k]
    return tuple(tot)

def evaluate(form, g0, inv):
    return mp.mpf(form[0].numerator)/form[0].denominator*g0 + mp.mpf(form[1].numerator)/form[1].denominator*inv + mp.mpf(form[2].numerator)/form[2].denominator

ev = WatsonFccExactEvaluator(max_coord=8)
G0 = ev._g0_hi; INV = ev._inv_hi

D3 = [v for v in product(range(-2, 3), repeat=3) if sum(v) % 2 == 0]
tetra = [(0,0,0),(1,1,0),(1,0,1),(0,1,1)]
square = [(0,0,0),(1,1,0),(2,0,0),(1,-1,0)]
line = [(0,0,0),(1,1,0),(2,2,0),(3,3,0)]
shapes = {"regular tetrahedron": tetra, "planar square": square, "line": line}
forms = {k: pair_form(v) for k, v in shapes.items()}
vals = {}
for k, f in forms.items():
    vals[k] = evaluate(f, G0, INV)
    print(f"{k:20s} e1,e2,e3 = {f[0]}, {f[1]}, {f[2]}   value {mp.nstr(vals[k], 25)}")
# E1 consistency with the evaluator's own pair values
for k, S in shapes.items():
    direct = sum(ev.I_fcc(*(tuple(x - y for x, y in zip(a, b)))) for a, b in combinations(S, 2))
    assert abs(direct - vals[k]) < mp.mpf(10) ** -80, k                       # E1
ordered = sorted(vals, key=lambda k: vals[k])
for a, b in zip(ordered, ordered[1:]):
    diff = vals[b] - vals[a]
    assert abs(diff) > mp.mpf(10) ** -30                                      # E2 margin
    print(f"E2: E({a}) < E({b}), margin {mp.nstr(diff, 10)} (>> 1e-80 rounding)")

# E3 bordered-inverse update on nested clusters (12-neighbour ball around origin)
ball = [(0,0,0)] + [v for v in product((-1,0,1), repeat=3) if abs(v[0])+abs(v[1])+abs(v[2]) == 2]
def gmat(S):
    return mp.matrix([[ev.I_fcc(*(tuple(x - y for x, y in zip(a, b)))) for b in S] for a in S])
M = gmat(ball[:4]); Minv = M**-1
for n in range(4, 9):
    S = ball[:n]; s = ball[n]
    c = mp.matrix([ev.I_fcc(*(tuple(x - y for x, y in zip(a, s)))) for a in S])
    g = ev.I_fcc(0, 0, 0)
    u = Minv * c; k = g - (c.T * u)[0]
    top = Minv + (u * u.T) / k
    new = mp.zeros(n + 1, n + 1)
    for i in range(n):
        for j in range(n): new[i, j] = top[i, j]
        new[i, n] = -u[i] / k; new[n, i] = -u[i] / k
    new[n, n] = 1 / k
    direct = gmat(ball[:n + 1]) ** -1
    err = mp.mnorm(new - direct, 1)
    assert err < mp.mpf(10) ** -60, err                                        # E3
    assert k > 0
    Minv = new
print("E1, E2, E3 hold")
