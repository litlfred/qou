#!/usr/bin/env python3
"""qou-qqm4: c_k of the trace difference on the ruled gamma-gamma bond V(2)^3.

Pre-registered in PREREGISTRATION.md (same directory). Exact sympy rational
functions in q; Markov trace on H_6, convention D, two-row blocks only.

    Delta(Y) = tr(Y) - tr(Y * V(2)^3),  q = 1 + eps,  c_k = [eps^k] Delta.

Seminormal (Young) representation of H_n(q), sigma^2 = h sigma + 1, built here
and CHECKED (quadratic + braid relations) before use. y_lambda from the corpus.
Run: python3 -u computations/probes/qqm4_gg_c2/gg_bond_c2_probe.py
"""
from __future__ import annotations
import sys
from pathlib import Path

_COMP = Path(__file__).resolve().parents[2]
for _p in (str(_COMP), str(_COMP / "hecke"), str(_COMP / "markov"),
           str(_COMP / "substrate"), str(_COMP / "habiro")):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402,F401
import sympy as sp  # noqa: E402
from canonical_braid_crossings import atom_canonical_crossings, d_for_ctype  # noqa: E402
from _li_2_q_util import flavor_split_leading  # noqa: E402
from wedderburn_jones_markov import y_lambda_at, Q_SYM  # noqa: E402

q = Q_SYM
h = q - 1 / q
DELTA_SYM = flavor_split_leading(q)   # closed form, exact in Q(q)
N = 6
ORDER = 7  # eps^0 .. eps^6


def syts(shape):
    out = []
    n = sum(shape)

    def rec(T, k):
        if k > n:
            out.append([row[:] for row in T]); return
        for r in range(len(shape)):
            if len(T[r]) < shape[r] and (r == 0 or len(T[r - 1]) > len(T[r])):
                T[r].append(k); rec(T, k + 1); T[r].pop()
    rec([[] for _ in shape], 1)
    return out


def content_of(T):
    c = {}
    for r, row in enumerate(T):
        for col, k in enumerate(row):
            c[k] = col - r
    return c


def gen_matrices(shape):
    Ts = syts(shape)
    key = [tuple(map(tuple, T)) for T in Ts]
    idx = {k: i for i, k in enumerate(key)}
    d = len(Ts)
    mats = []
    for i in range(1, N):
        M = sp.zeros(d, d)
        for a, T in enumerate(Ts):
            c = content_of(T)
            rr = c[i + 1] - c[i]
            if rr == 1:
                M[a, a] = q; continue
            if rr == -1:
                M[a, a] = -1 / q; continue
            ar = q**rr * h / (q**rr - q**(-rr))
            M[a, a] = ar
            Ts2 = [[(i + 1 if x == i else i if x == i + 1 else x) for x in row] for row in T]
            b = idx[tuple(map(tuple, Ts2))]
            amr = q**(-rr) * h / (q**(-rr) - q**rr)
            # gauge: entry (b,a) = 1 if a<b else a_r a_-r + 1
            M[b, a] = 1 if a < b else sp.together(ar * amr + 1)
        mats.append(sp.simplify(M))
    return mats


def check(mats):
    I = sp.eye(mats[0].shape[0])
    for i, S in enumerate(mats):
        assert sp.simplify(S * S - h * S - I) == sp.zeros(*I.shape), f"quadratic {i}"
        if i + 1 < len(mats):
            T = mats[i + 1]
            assert sp.simplify(S * T * S - T * S * T) == sp.zeros(*I.shape), f"braid {i}"
        for j in range(i + 2, len(mats)):
            assert sp.simplify(S * mats[j] - mats[j] * S) == sp.zeros(*I.shape), f"far {i},{j}"


def word_mat(mats, letters):
    """letters: list of (gen_index_0based, kind); kind is any ctype in CTYPES."""
    d = mats[0].shape[0]
    M = sp.eye(d)
    I = sp.eye(d)
    for g, kind in letters:
        S = mats[g]
        # Every ctype through the canonical `d_for_ctype` (bean qou-odkf), with
        # the closed-form symbolic delta so `averaged_weighted` stays a rational
        # function of q rather than baking in the q0-pinned constant. The old
        # private chain stopped at `averaged` and raised on the weighted kind.
        # An unknown ctype still raises (inside d_for_ctype).
        L = S + d_for_ctype(kind, h, delta=DELTA_SYM) * I
        M = sp.simplify(M * L)
    return M


def V3(s):
    return [(s, "sigma"), (s + 1, "sigma_inv")] * 3


def main():
    y = y_lambda_at(N)
    shapes = [(6,), (5, 1), (4, 2), (3, 3)]
    reps = {}
    for sh in shapes:
        m = gen_matrices(sh)
        check(m)
        reps[sh] = m
        print(f"rep {sh}: dim {m[0].shape[0]}  relations OK", flush=True)
    # normalisation tr(1)=1
    tr1 = sp.simplify(sum(y[sh] * reps[sh][0].shape[0] for sh in shapes))
    print("tr(1) =", tr1)
    assert tr1 == 1

    def tr(letters):
        return sp.together(sum(y[sh] * word_mat(reps[sh], letters).trace() for sh in shapes))

    B = V3(2)
    pn = atom_canonical_crossings(1, 1, include_inter=False)
    cells = {
        "G: V(0)^3 V(3)^3": V3(0) + V3(3),
        "P: production p,n": list(pn),
        "unbonded identity (Y=1)": [],
    }
    e = sp.Symbol("e")
    results = {}
    for name, Y in cells.items():
        tY = tr(Y)
        tYB = tr(Y + B)
        D = sp.factor(sp.together(tY - tYB))
        ser = sp.series(D.subs(q, 1 + e), e, 0, ORDER).removeO()
        cs = [sp.nsimplify(sp.expand(ser).coeff(e, k)) for k in range(ORDER)]
        results[name] = (D, cs, tY)
        print(f"\n== {name}")
        print("  Delta(q) =", D)
        print("  tr(Y) at q=1:", sp.simplify(tY.subs(q, 1)))
        for k, c in enumerate(cs):
            print(f"  c{k} = {c}")
    # prediction checks
    cG = results["G: V(0)^3 V(3)^3"][1]
    c1 = results["unbonded identity (Y=1)"][1]
    cP = results["P: production p,n"][1]
    checks = {
        "P1 c0=c1=0 all cells": all(r[1][0] == 0 and r[1][1] == 0 for r in results.values()),
        "P2 cell G c2=c3=0": cG[2] == 0 and cG[3] == 0,
        "P3 cell G c4 != 0": cG[4] != 0,
        "P4 cell P c2 != 0": cP[2] != 0,
    }
    print()
    for k, v in checks.items():
        print(f"  [{'PASS' if v else 'FAIL'}] {k}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
