#!/usr/bin/env python3
"""Certificates for the Lean file QOU/BraidsAndKnots/LengthSpectralSequenceH3.lean (exact, sympy).

Bean qou-533j (gap 6 of the 2026-12-04 red team). Length-filtered Hochschild spectral sequence of
H_3(q), degree-one row. Basis T_e, T_1, T_2, T_2T_1, T_1T_2, T_w0 (lengths 0,1,1,2,2,3), h = q - 1/q.

Checks, all exact over Q[h] (no float):
  1. HH^1(NC_3) is 2-dimensional: the length derivation L (weight 0) and delta(T_1) = delta(T_2) = T_w0
     (weight -2).
  2. L survives to E_2 (witness 2L - h*B, B = Bruhat lower-cover map) and not to E_3: the obstruction
     polynomial is h^2 + 4 = [2]_q^2.
  3. delta survives to E_4 (explicit integer witness) and not to E_5: obstruction 2(h^2+3)(h^2+4)
     = 2[3]_q[2]_q^2. At h^2 = -3 and h^2 = -4 delta survives to E_5 (checked).
  4. The Bruhat witness 2L - h*B lies in Z_2 for n = 2, 3, 4, 5 (checked at h = 7/3).
Prints the linear_combination coefficients used in the Lean file with --lean.

Requires sympy. Run: python3 <this> [--lean]
"""
from __future__ import annotations
import json, sys
from fractions import Fraction
from pathlib import Path
import sympy as sp
sys.path.insert(0, str(Path(__file__).parent))
import gb_spectral_sequence_generic_exact_probe as P

h, a = sp.symbols('h a')


def tables(n):
    W, L, mult = P.structure(n)
    N = len(W)
    M = [[[sp.Integer(0)] * N for _ in range(N)] for _ in range(N)]
    for x in range(N):
        for y in range(N):
            for v, p in mult[x][y].items():
                M[x][y][v] = sum(c * h**k for k, c in p.items())
    return W, L, M


W, L, M = tables(3)
N = 6
assert L == [0, 1, 1, 2, 2, 3]
NC = [[[(M[x][y][v].subs(h, 0) if L[v] == L[x] + L[y] else 0) for v in range(N)] for y in range(N)] for x in range(N)]
Lder = [[L[w] if w == v else 0 for v in range(N)] for w in range(N)]
delta = [[1 if (w in (1, 2) and v == 5) else 0 for v in range(N)] for w in range(N)]
C = [[sp.Symbol(f'c_{w}_{v}') for v in range(N)] for w in range(N)]


def d1(T, c, x, y, v):
    return sp.expand(sum(T[x][z][v] * c[y][z] for z in range(N)) - sum(T[x][y][u] * c[u][v] for u in range(N))
                     + sum(c[x][z] * T[z][y][v] for z in range(N)))


def setup(D0, p, r, aval=a):
    var, c = {}, [[None] * N for _ in range(N)]
    for w in range(N):
        for v in range(N):
            wt = L[w] - L[v]
            if wt <= p:
                c[w][v] = aval * D0[w][v] if wt == p else 0
            else:
                var[(w, v)] = C[w][v]; c[w][v] = C[w][v]
    eqs = {}
    for x in range(N):
        for y in range(N):
            for v in range(N):
                if L[x] + L[y] - L[v] < p + r:
                    e = d1(M, c, x, y, v)
                    if e != 0:
                        eqs[(x, y, v)] = e
    return var, eqs


def survives(D0, p, r, hval=None):
    var, eqs = setup(D0, p, r, aval=1)
    E = list(eqs.values()) if hval is None else [sp.expand(e.subs(h, hval)) for e in eqs.values()]
    return bool(sp.solve(E, list(var.values()), dict=True)) if E else True


def obstruction(D0, p, r):
    """Generator of the ideal {g : a*g = 0 follows}: from a left-null vector of the system."""
    var, eqs = setup(D0, p, r)
    keys, X = list(eqs), list(var.values())
    A = sp.Matrix([[sp.diff(eqs[k], x) for x in X] for k in keys])
    b = sp.Matrix([sp.diff(eqs[k], a) for k in keys])
    best = None
    for y in (A.T).nullspace():
        y = sp.Matrix(y)
        g = sp.simplify((y.T * b)[0])
        if g != 0:
            den = sp.lcm([sp.fraction(sp.together(t))[1] for t in y])
            y = (y * den).applyfunc(sp.factor)
            g = sp.factor((y.T * b)[0])
            nz = [(keys[i], y[i]) for i in range(len(y)) if y[i] != 0]
            if best is None or len(nz) < len(best[1]):
                best = (g, nz)
    return best


def check_witness(wit, D0, p, r):
    for w in range(N):
        for v in range(N):
            if L[w] - L[v] <= p:
                assert sp.expand(wit[w][v] - (2 * a * D0[w][v] if D0 is Lder else a * D0[w][v]) * int(L[w] - L[v] == p)) == 0
    for x in range(N):
        for y in range(N):
            for v in range(N):
                if L[x] + L[y] - L[v] < p + r:
                    assert d1(M, wit, x, y, v) == 0, (x, y, v)
    return True


def bruhat_witness_ok(n, hv=Fraction(7, 3)):
    W, Ln, mult = P.structure(n); Nn = len(W)
    Mn = [[{c: sum(v * hv**k for k, v in p.items()) for c, p in mult[x][y].items()} for y in range(Nn)] for x in range(Nn)]
    idx = {w: i for i, w in enumerate(W)}
    c = [dict() for _ in range(Nn)]
    for i, w in enumerate(W):
        c[i][i] = Fraction(2 * Ln[i])
        for s in range(n):
            for t in range(s + 1, n):
                u = list(w); u[s], u[t] = u[t], u[s]; u = tuple(u)
                if P.length(u) == Ln[i] - 1:
                    c[i][idx[u]] = c[i].get(idx[u], 0) - hv
    for x in range(Nn):
        for y in range(Nn):
            d = {}
            for z, cz in c[y].items():
                for u, m in Mn[x][z].items(): d[u] = d.get(u, 0) + cz * m
            for u, m in Mn[x][y].items():
                for v, cv in c[u].items(): d[v] = d.get(v, 0) - m * cv
            for z, cz in c[x].items():
                for u, m in Mn[z][y].items(): d[u] = d.get(u, 0) + cz * m
            for v, e in d.items():
                if e != 0 and Ln[x] + Ln[y] - Ln[v] < 2:
                    return False
    return True


def main():
    res = {}
    # 1. HH^1(NC_3)
    eqs = [d1(NC, C, x, y, v) for x in range(N) for y in range(N) for v in range(N)]
    allc = [C[w][v] for w in range(N) for v in range(N)]
    sol = sp.solve([e for e in eqs if e != 0], allc, dict=True)[0]
    cocycle_dim = len([c for c in allc if c not in sol])
    X = sp.symbols('x0:6')
    cob = sp.Matrix([[sp.expand(sum(NC[w][y][v] * X[y] for y in range(N)) - sum(X[y] * NC[y][w][v] for y in range(N)))
                      for w in range(N) for v in range(N)]]).jacobian(X)
    res["HH1_NC3_dim"] = cocycle_dim - cob.rank()
    assert res["HH1_NC3_dim"] == 2
    # 2, 3. obstructions and survival
    Bcov = {(1, 0), (2, 0), (3, 1), (3, 2), (4, 1), (4, 2), (5, 3), (5, 4)}
    witL = [[2 * a * Lder[w][v] - a * h * int((w, v) in Bcov) for v in range(N)] for w in range(N)]
    wd = {(1, 2): -a, (1, 4): -a*h, (2, 1): -a, (2, 3): -2*a*h, (2, 4): a*h, (3, 1): -a*h, (3, 2): -3*a*h,
          (3, 3): -2*a*h**2, (3, 4): 2*a, (3, 5): 2*a*h, (4, 1): -2*a*h, (4, 3): 2*a, (5, 3): 2*a*h}
    witD = [[a * delta[w][v] + wd.get((w, v), 0) for v in range(N)] for w in range(N)]
    res["L_in_Z2_witness"] = check_witness(witL, Lder, 0, 2)
    res["delta_in_Z4_witness"] = check_witness(witD, delta, -2, 4)
    gL, cL = obstruction(Lder, 0, 3)
    gD, cD = obstruction(delta, -2, 5)
    res["L_obstruction_Z3"] = str(gL)
    res["delta_obstruction_Z5"] = str(gD)
    assert sp.expand(gL - (h**2 + 4)) == 0 and sp.expand(gD - 2 * (h**2 + 3) * (h**2 + 4)) == 0
    res["delta_survives_E5_at_h2_eq_-3"] = survives(delta, -2, 5, sp.sqrt(-3))
    res["delta_survives_E5_at_h2_eq_-4"] = survives(delta, -2, 5, 2 * sp.I)
    assert res["delta_survives_E5_at_h2_eq_-3"] and res["delta_survives_E5_at_h2_eq_-4"]
    # 4. Bruhat witness, other n
    res["bruhat_witness_in_Z2_at_h_7_3"] = {n: bruhat_witness_ok(n) for n in (2, 3, 4, 5)}
    res["conclusion"] = ("n = 3, degree-one row: E_1^{*,1} = <L> (wt 0) + <delta> (wt -2); d_2 L != 0 iff [2]_q != 0; "
                         "d_4 delta != 0 iff 2[2]_q[3]_q != 0; E_5^{*,1} = E_inf^{*,1} = 0 over Q(q). "
                         "Formalised in QOU/BraidsAndKnots/LengthSpectralSequenceH3.lean.")
    if "--lean" in sys.argv:
        res["lean_certificates"] = {"L_Z3": [[list(k), str(v)] for k, v in cL],
                                    "delta_Z5": [[list(k), str(v)] for k, v in cD]}
    Path(__file__).with_name("gb-spectral-sequence-h3-lean-certificates.result.json").write_text(
        json.dumps(res, indent=1, default=str) + "\n")
    print(json.dumps(res, indent=1, default=str))
    return 0


if __name__ == "__main__":
    sys.exit(main())
