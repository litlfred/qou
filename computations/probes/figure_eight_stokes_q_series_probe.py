"""Stokes matrices of the figure-eight knot 4_1 as integer q-series: two independent routes.

Bean qou-s5qs (option 5.2 of qou-gfsr, epic qou-dk7p). Companion to
folio/quantum-observable-universe/lean/QCalculus/FigureEightStokesQSeries.lean.

Exact arithmetic only: Python int and fractions.Fraction. No float anywhere.

Route W (GGM 2012.00062 v3, eqs. (5.43), (5.50), (5.51), (5.59)):
  G^0_m(q) = sum_n (-1)^n q^{n(n+1)/2 + m n} / (q;q)_n^2
  G^1_m(q) = sum_n (-1)^n q^{n(n+1)/2 + m n} / (q;q)_n^2
             * (2m + E_1(q) + 2 sum_{j=1}^n (1+q^j)/(1-q^j)),
  E_1(q)   = 1 - 4 sum_{n>=1} q^n / (1 - q^n),
  W_{-1}   = [[G^0_{-1}, G^1_{-1}], [G^0_0, G^1_0]],
  2 S^+    = A W J W^T B with J = [[0,1],[1,0]], B = [[0,-1],[1,2]].
  The printed left factor A = [[0,-1],[1,1]] gives S^+(0) = [[-1,-3],[0,1]],
  contradicting the paper's own (5.60) and (61); the row-sign-flipped
  A = [[0,1],[1,1]] gives [[1,3],[0,1]]. Both are computed and reported.

Route I (independent; GGM eq. (21), S^+_{11}(q) = Ind^rot_{4_1}(0, 1; q)):
  the Dimofte-Gaiotto-Gukov tetrahedral index
    I_D(m,e)(q) = sum_{n >= max(0,-e)} (-1)^n q^{n(n+1)/2 - (n + e/2) m} / ((q)_n (q)_{n+e}),
  and Ind^rot_{4_1}(0, 1; q) = sum_{k,e in Z} I_D(k, k+e) I_D(k+e, k), truncated in
  |k|, |e| <= K with K increased until the truncated coefficients are stable.
  Route I fixes the sign of S^+_{11} independently of the printed (5.59a).

Measured values: none. Nothing here is compared to experiment.
"""

from __future__ import annotations

import argparse
import json
import os
import sys
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from pathlib import Path

_HERE = Path(__file__).resolve()
REPO_ROOT = _HERE.parents[2]
for extra in (REPO_ROOT / "tools" / "qou-substrate" / "python", REPO_ROOT / "computations"):
    if str(extra) not in sys.path:
        sys.path.insert(0, str(extra))

ORDER = 9  # power series kept mod q^ORDER


# ---- truncated power series over Q, lists of Fraction of length ORDER ----

def ps_one():
    return [Fraction(1)] + [Fraction(0)] * (ORDER - 1)


def ps_mono(k, c=1):
    s = [Fraction(0)] * ORDER
    if 0 <= k < ORDER:
        s[k] = Fraction(c)
    return s


def ps_add(a, b):
    return [x + y for x, y in zip(a, b)]


def ps_scale(c, a):
    return [Fraction(c) * x for x in a]


def ps_mul(a, b):
    c = [Fraction(0)] * ORDER
    for i, x in enumerate(a):
        if x:
            for j in range(ORDER - i):
                c[i + j] += x * b[j]
    return c


def ps_inv(a):
    assert a[0] != 0
    r = [Fraction(0)] * ORDER
    r[0] = 1 / a[0]
    for n in range(1, ORDER):
        r[n] = -sum(a[k] * r[n - k] for k in range(1, n + 1)) / a[0]
    return r


def qpoch(n):
    r = ps_one()
    for k in range(1, n + 1):
        r = ps_mul(r, ps_add(ps_one(), ps_mono(k, -1)))
    return r


def e1():
    s = ps_one()
    for n in range(1, ORDER):
        for k in range(n, ORDER, n):
            s[k] -= 4
    return s


def ratio(j):
    return ps_mul(ps_add(ps_one(), ps_mono(j)), ps_inv(ps_add(ps_one(), ps_mono(j, -1))))


def G(j, m):
    s = [Fraction(0)] * ORDER
    E1 = e1()
    for n in range(0, ORDER + 3):
        expo = n * (n + 1) // 2 + m * n
        if expo >= ORDER:
            continue
        t = ps_mul(ps_mono(expo, (-1) ** n), ps_inv(ps_mul(qpoch(n), qpoch(n))))
        if j == 1:
            w = ps_add(ps_scale(2 * m, ps_one()), E1)
            for jj in range(1, n + 1):
                w = ps_add(w, ps_scale(2, ratio(jj)))
            t = ps_mul(t, w)
        s = ps_add(s, t)
    return s


def mat_mul(A, B):
    return [[ps_add(ps_mul(A[i][0], B[0][j]), ps_mul(A[i][1], B[1][j])) for j in range(2)] for i in range(2)]


def const(M):
    return [[ps_scale(x, ps_one()) for x in row] for row in M]


def transpose(A):
    return [[A[0][0], A[1][0]], [A[0][1], A[1][1]]]


def as_ints(s):
    out = []
    for x in s:
        assert x.denominator == 1, f"non-integer coefficient {x}"
        out.append(int(x))
    return out


def route_w():
    W = [[G(0, -1), G(1, -1)], [G(0, 0), G(1, 0)]]
    det = ps_add(ps_mul(W[0][0], W[1][1]), ps_scale(-1, ps_mul(W[0][1], W[1][0])))
    J = const([[0, 1], [1, 0]])
    core = mat_mul(mat_mul(W, J), transpose(W))
    out = {}
    for label, A, B in (
        ("plus_printed", [[0, -1], [1, 1]], [[0, -1], [1, 2]]),
        ("plus_corrected", [[0, 1], [1, 1]], [[0, -1], [1, 2]]),
        ("minus_printed", [[-1, -1], [0, 1]], [[1, 0], [-2, 1]]),
    ):
        S = mat_mul(mat_mul(const(A), core), const(B))
        out[label] = [[as_ints(ps_scale(Fraction(1, 2), S[i][j])) for j in range(2)] for i in range(2)]
    # det of S^+ (corrected) should be 1
    Sp = out["plus_corrected"]
    detSp = ps_add(
        ps_mul([Fraction(x) for x in Sp[0][0]], [Fraction(x) for x in Sp[1][1]]),
        ps_scale(-1, ps_mul([Fraction(x) for x in Sp[0][1]], [Fraction(x) for x in Sp[1][0]])),
    )
    return {"detW": as_ints(det), "detSplusCorrected": as_ints(detSp), "S": out}


# ---- route I: tetrahedral index, Laurent series in p = q^(1/2) ----

DP = 2 * 7  # keep p-degree < DP, i.e. q-degree < 7


@lru_cache(None)
def inv_poch_p(n, cut):
    r = {0: 1}
    for k in range(1, n + 1):
        nxt = defaultdict(int)
        for a, x in r.items():
            for i in range(0, cut, 2 * k):
                if a + i < cut:
                    nxt[a + i] += x
        r = dict(nxt)
    return r


def mul_p(a, b, cut):
    c = defaultdict(int)
    for i, x in a.items():
        for j, y in b.items():
            if i + j < cut:
                c[i + j] += x * y
    return c


@lru_cache(None)
def tet(m, e):
    s = defaultdict(int)
    for n in range(max(0, -e), 80):
        ex = n * (n + 1) - (2 * n + e) * m  # p-exponent
        if ex >= DP and n > abs(m) + abs(e) + 6:
            break
        cut = DP - ex
        if cut <= 0:
            continue
        for k, v in mul_p(inv_poch_p(n, cut), inv_poch_p(n + e, cut), cut).items():
            s[k + ex] += (-1) ** n * v
    return {k: v for k, v in s.items() if v}


def route_i(K):
    t = defaultdict(int)
    for k in range(-K, K + 1):
        for e in range(-K, K + 1):
            a, b = tet(k, k + e), tet(k + e, k)
            for i, x in a.items():
                for j, y in b.items():
                    if i + j < DP:
                        t[i + j] += x * y
    assert all(v == 0 for k, v in t.items() if k % 2), "odd p-power survived"
    assert all(v == 0 for k, v in t.items() if k < 0), "negative q-power survived"
    return [t.get(2 * d, 0) for d in range(DP // 2)]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--write-witness", action="store_true")
    args = ap.parse_args()

    w = route_w()
    ind = {K: route_i(K) for K in (7, 9)}
    published_61 = [1, -8, -9, 18, 46, 90, 62]  # GGM (61): S^+_11 - 1 = -8q - 9q^2 + ..., plus the constant 1
    sp11 = w["S"]["plus_corrected"][0][0]
    checks = {
        "detW_eq_2": w["detW"] == [2] + [0] * (ORDER - 1),
        "detSplus_eq_1": w["detSplusCorrected"] == [1] + [0] * (ORDER - 1),
        "printed_5_59a_gives_minus_at_q0": [[r[0] for r in row] for row in w["S"]["plus_printed"]] == [[-1, -3], [0, 1]],
        "corrected_gives_5_60": [[r[0] for r in row] for row in w["S"]["plus_corrected"]] == [[1, 3], [0, 1]],
        "minus_printed_gives_5_60": [[r[0] for r in row] for row in w["S"]["minus_printed"]] == [[1, 0], [-3, 1]],
        "index_route_stable_K7_K9": ind[7] == ind[9],
        "index_route_eq_published_61": ind[9] == published_61,
        "W_route_eq_index_route_to_q6": sp11[:7] == ind[9],
    }
    results = {
        "order": ORDER,
        "routeW": w,
        "routeIndex": {"K": 9, "Splus11": ind[9]},
        "checks": checks,
    }
    assert all(checks.values()), f"Failed checks: {checks}"

    if args.write_witness:
        from qou_substrate.witness import WitnessBuilder  # noqa: E402

        witness = {
            "schema": "probe-witness/v1",
            "probe": "figure_eight_stokes_q_series_probe",
            "source": "QCalculus/FigureEightStokesQSeries.lean; GGM arXiv 2012.00062 v3 eqs. (5.43),(5.51),(5.59),(5.60),(21),(61)",
            "scriptFile": os.path.basename(__file__),
            **results,
        }
        WitnessBuilder.stamp_staleness_metadata(witness, script_path=str(_HERE), engine=None, q0_anchor=False)
        out = _HERE.with_name("figure-eight-stokes-q-series.witness.json")
        out.write_text(json.dumps(witness, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(results, indent=2))


if __name__ == "__main__":
    main()
