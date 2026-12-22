#!/usr/bin/env python3
"""C3 of the certified H2+ chain (issue 14736): proved bounds on the Born-Oppenheimer rovibrational levels.

Exact rational arithmetic. Inputs: the C2 envelopes U_lo <= U <= U_hi (certify_c2_envelope.py) and the
reduced mass mu = M/2, M = m_p/m_e (CAL-2 input, codata_2022_source).

Upper bounds (this module; certify_c3.py runs it). Min-max: lambda_k(T + U) <= lambda_k(T + U_hi), and restricting to
functions supported in [a, b] (Dirichlet) only raises the levels; any trial space gives upper bounds
(Rayleigh-Ritz). The trial space is chi = R^2 phi with phi a C1 piecewise polynomial on [a, b]
(cubic Hermite plus bubbles t^2 (1-t)^2 t^k), with phi = phi' = 0 at a and b. On each envelope cell
R^4 U_hi = R^2 (A + B R) + R^3, so every matrix element is an exact rational. If H - E S has at least k+1
negative eigenvalues (Sylvester inertia of an exact LDL^T), then lambda_k <= E.
"""
from __future__ import annotations

import json
import sys
import time
from fractions import Fraction as F
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parents[1]))
import certify_c2_envelope as ENV  # noqa: E402
from codata_2022_source import MASS_RATIO_P_E  # noqa: E402

A_, B_ = F(3, 5), F(61, 10)       # Dirichlet window (a0); element ends are C2 grid points
HE = F(1, 4)                       # element length
P = 10                             # polynomial degree per element
MU = F(str(mp.nstr(MASS_RATIO_P_E, 30))) / 2     # exact rational from the CAL-2 decimal


# ---- polynomials in t as lists of Fractions --------------------------------------------------
def pmul(p, q):
    out = [F(0)] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        if a:
            for j, b in enumerate(q):
                out[i + j] += a * b
    return out


def padd(p, q):
    n = max(len(p), len(q))
    return [(p[i] if i < len(p) else 0) + (q[i] if i < len(q) else 0) for i in range(n)]


def pder(p):
    return [i * p[i] for i in range(1, len(p))] or [F(0)]


def pscale(p, s):
    return [s * a for a in p]


def pint01(p):
    return sum(a / (i + 1) for i, a in enumerate(p))


def local_basis():
    """C1 basis on t in [0,1]: (value-left, slope-left, value-right, slope-right) Hermite, then bubbles.
    Slope functions are in d/dt; the caller multiplies them by h to make the dof a d/dR slope."""
    H = [[F(1), F(0), F(-3), F(2)], [F(0), F(1), F(-2), F(1)], [F(0), F(0), F(3), F(-2)], [F(0), F(0), F(-1), F(1)]]
    bub = [F(0), F(0), F(1), F(-2), F(1)]                         # t^2 (1-t)^2
    return H + [pmul(bub, [F(0)] * k + [F(1)]) for k in range(P - 3)]


def envelope(which):
    """Cells of the C2 envelope inside [a, b] as (R0, R1, A, B) with U = (A + B R)/R^2 + 1/R."""
    pts = ENV.load()
    out = []
    for R0, R1, lo, ups in ENV.cells(pts):
        if R0 < A_ or R1 > B_:
            continue
        if which == "lo":
            out.append((R0, R1) + lo)
            continue
        if len(ups) == 1:
            out.append((R0, R1) + ups[0])
            continue
        (a1, b1), (a2, b2) = ups
        x = (a2 - a1) / (b1 - b2) if b1 != b2 else None
        if x is not None and R0 < x < R1:
            # min of two lines. Each line alone is a valid upper bound on the whole cell, so the split point
            # may be moved to a short rational: only tightness is lost, never validity.
            x = F(round(x * 2 ** 24), 2 ** 24)
        if x is not None and R0 < x < R1:
            first = ups[0] if a1 + b1 * R0 <= a2 + b2 * R0 else ups[1]
            second = ups[1] if first is ups[0] else ups[0]
            out += [(R0, x) + first, (x, R1) + second]
        else:
            m = (R0 + R1) / 2
            out.append((R0, R1) + min(ups, key=lambda u: u[0] + u[1] * m))
    return out


def assemble(cells, N):
    """Banded exact matrices H, S (lists of dicts) for the rotational level N."""
    loc = local_basis()
    nel = int((B_ - A_) / HE)
    nb = len(loc)
    # global dof numbering: node n has (2n, 2n+1); bubbles of element e follow the nodes in position order
    # order: node0 v,s, bubbles e0, node1 v,s, bubbles e1, ... (keeps the matrix banded)
    idx, k = {}, 0
    for e in range(nel + 1):
        idx[("v", e)] = k
        idx[("s", e)] = k + 1
        k += 2
        if e < nel:
            for j in range(nb - 4):
                idx[("b", e, j)] = k
                k += 1
    fixed = {idx[("v", 0)], idx[("s", 0)], idx[("v", nel)], idx[("s", nel)]}
    keep = [i for i in range(k) if i not in fixed]
    ren = {g: n for n, g in enumerate(keep)}
    H = [dict() for _ in keep]
    S = [dict() for _ in keep]
    emap = []                                                    # per element: local index -> reduced dof or None
    rot = F(N * (N + 1)) / (2 * MU)
    ci = 0
    for e in range(nel):
        e0 = A_ + e * HE
        h = HE
        funcs = [pscale(loc[0], 1), pscale(loc[1], h), pscale(loc[2], 1), pscale(loc[3], h)] + loc[4:]
        gids = [idx[("v", e)], idx[("s", e)], idx[("v", e + 1)], idx[("s", e + 1)]] + \
               [idx[("b", e, j)] for j in range(nb - 4)]
        Rt = [e0, h]                                              # R as a polynomial in t
        R2 = pmul(Rt, Rt)
        chi = [pmul(R2, f) for f in funcs]
        dchi = [pscale(pder(c), 1 / h) for c in chi]             # d/dR
        # potential moments on this element: W_k = int_e t^k (A + (B+1) R(t)) h dt over the cells
        deg = 2 * (len(funcs[-1]) - 1) + 2 + 2
        W = [F(0)] * (deg + 2)
        while ci < len(cells) and cells[ci][1] <= e0 + h:
            R0, R1, Ac, Bc = cells[ci]
            t0, t1 = (R0 - e0) / h, (R1 - e0) / h
            lin = padd([Ac], pscale(Rt, Bc + 1))                 # A + (B+1) R(t)
            p0, p1 = [F(1)], [F(1)]
            for kk in range(deg + 1):
                # int_{t0}^{t1} t^kk * lin(t) * h dt
                W[kk] += h * sum(c * (t1 ** (kk + i + 1) - t0 ** (kk + i + 1)) / (kk + i + 1) for i, c in enumerate(lin))
            ci += 1
        emap.append((e0, funcs, [None if g in fixed else ren[g] for g in gids]))
        for a in range(len(funcs)):
            for b in range(a, len(funcs)):
                ga, gb = gids[a], gids[b]
                if ga in fixed or gb in fixed:
                    continue
                ff = pmul(funcs[a], funcs[b])
                s = h * pint01(pmul(pmul(R2, R2), ff))
                t = h * pint01(pmul(dchi[a], dchi[b])) / (2 * MU)
                v = sum(c * W[i] for i, c in enumerate(pmul(R2, ff)) if c)
                r = rot * h * pint01(pmul(R2, ff))
                i, j = sorted((ren[ga], ren[gb]))
                H[i][j] = H[i].get(j, 0) + t + v + r
                S[i][j] = S[i].get(j, 0) + s
    assemble.emap = emap
    return H, S, len(keep)


def to_mp(M, n):
    A = mp.matrix(n, n)
    for i in range(n):
        for j, v in M[i].items():
            A[i, j] = A[j, i] = mp.mpf(v.numerator) / v.denominator
    return A


def negatives(H, S, n, E):
    """Number of negative eigenvalues of H - E S (exact banded LDL^T, symmetric, no pivoting)."""
    bw = max((j - i) for i in range(n) for j in H[i]) if n else 0
    M = [dict() for _ in range(n)]
    for i in range(n):
        for j in set(H[i]) | set(S[i]):
            M[i][j] = H[i].get(j, 0) - E * S[i].get(j, 0)
    neg = 0
    for k in range(n):
        d = M[k].get(k, F(0))
        if d == 0:
            return None
        if d < 0:
            neg += 1
        row = {j: v for j, v in M[k].items() if j > k}
        for i, vi in row.items():
            f = vi / d
            for j, vj in row.items():
                if j >= i:
                    M[i][j] = M[i].get(j, 0) - f * vj
    return neg


if __name__ == "__main__":
    print("library module: run certify_c3.py")
