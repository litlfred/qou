#!/usr/bin/env python3
"""Bulk edge share probe (preregistered: PREREGISTRATION.md in this directory).

Exact arithmetic (fractions.Fraction) only. No measured value, no fit, no q0.
A1: classical A_N s A_N = (1/N) A_N on (C^N)^{(x)(N+1)}, N = 2, 3, 4.
A2: q-antisymmetriser in Jimbo's Hecke representation at the test point q = 11/10.
F : FCC disjoint-quartet contact counts on a periodic box.
Writes bulk-edge-share.witness.json next to this file.
"""
from __future__ import annotations

import itertools
import json
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # noqa: E402  (q0-anchor refill ratchet)
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent


def qint(n: int, q: Fraction) -> Fraction:
    return sum((q ** (n - 1 - 2 * k) for k in range(n)), Fraction(0))


def apply_T(vec: dict, i: int, q: Fraction, inverse: bool = False) -> dict:
    """Jimbo Hecke generator on factors i, i+1: (T - q)(T + 1/q) = 0. T^{-1} = T - (q - 1/q)."""
    out: dict = {}
    d = q - 1 / q

    def add(key, val):
        if val:
            out[key] = out.get(key, Fraction(0)) + val
            if out[key] == 0:
                del out[key]

    for key, c in vec.items():
        a, b = key[i], key[i + 1]
        sw = key[:i] + (b, a) + key[i + 2:]
        if a == b:
            add(key, c * q)
        elif a < b:
            add(sw, c)
        else:
            add(sw, c)
            add(key, c * d)
        if inverse:
            add(key, -d * c)
    return out


def inversions(w) -> int:
    return sum(1 for x, y in itertools.combinations(w, 2) if x > y)


def antisym(vec: dict, n: int, q: Fraction) -> dict:
    """A_n^q v = (1/norm) sum_w (-q)^{-l(w)} T_w v on factors 0..n-1, norm = sum_w q^{-2 l(w)}."""
    ident = tuple(range(n))
    tw = {ident: dict(vec)}
    frontier = [ident]
    while frontier:
        nxt = []
        for w in frontier:
            for i in range(n - 1):
                w2 = tuple(i + 1 if x == i else i if x == i + 1 else x for x in w)  # s_i w
                if inversions(w2) == inversions(w) + 1 and w2 not in tw:
                    tw[w2] = apply_T(tw[w], i, q)
                    nxt.append(w2)
        frontier = nxt
    norm = sum((q ** (-2 * inversions(w)) for w in tw), Fraction(0))
    out: dict = {}
    for w, v in tw.items():
        coef = (-q) ** (-inversions(w)) / norm
        for k, c in v.items():
            out[k] = out.get(k, Fraction(0)) + coef * c
    return {k: c for k, c in out.items() if c != 0}


def ratio(w: dict, v: dict):
    """Return c with w = c v, or None if not proportional."""
    if not v:
        return None
    k0 = next(iter(v))
    c = w.get(k0, Fraction(0)) / v[k0]
    keys = set(w) | set(v)
    if all(w.get(k, Fraction(0)) == c * v.get(k, Fraction(0)) for k in keys):
        return c
    return None


def coeff(n: int, q: Fraction, op: str):
    """c with A_n op_n A_n = c A_n on (C^n)^{(x)(n+1)}, checked on the n image vectors."""
    cs = []
    idem = True
    for k in range(n):
        v = antisym({tuple(range(n)) + (k,): Fraction(1)}, n, q)
        idem &= antisym(v, n, q) == v
        if op == "T":
            u = apply_T(v, n - 1, q)
        elif op == "Tinv":
            u = apply_T(v, n - 1, q, inverse=True)
        else:  # q - T
            t = apply_T(v, n - 1, q)
            u = {kk: q * v.get(kk, Fraction(0)) - t.get(kk, Fraction(0)) for kk in set(v) | set(t)}
            u = {kk: c for kk, c in u.items() if c != 0}
        cs.append(ratio(antisym(u, n, q), v))
    return cs, idem


def fcc_counts(m: int = 4):
    basis = [(0, 0, 0), (1, 1, 0), (1, 0, 1), (0, 1, 1)]
    L = 2 * m
    sites = {}
    for cell in itertools.product(range(m), repeat=3):
        for b in basis:
            p = tuple((2 * cell[t] + b[t]) % L for t in range(3))
            sites[p] = cell
    nn = [v for v in itertools.product((-1, 0, 1), repeat=3) if sum(x * x for x in v) == 2]
    nn2 = [v for v in itertools.product((-2, 0, 2), repeat=3) if sum(x * x for x in v) == 4]
    rows = set()
    for p, cell in sites.items():
        nbr = [tuple((p[t] + v[t]) % L for t in range(3)) for v in nn]
        nbr2 = [tuple((p[t] + v[t]) % L for t in range(3)) for v in nn2]
        assert all(x in sites for x in nbr + nbr2)
        inside = sum(1 for x in nbr if sites[x] == cell)
        inside2 = sum(1 for x in nbr2 if sites[x] == cell)
        rows.add((len(nbr), inside, len(nbr2), inside2))
    return sorted(rows)


def main() -> int:
    wit: dict = {"A1_classical": {}, "A2_q": {}, "F_fcc": {}}
    ok = True
    one = Fraction(1)
    print("A1 classical: A_N s A_N = c A_N")
    for n in (2, 3, 4):
        cs, idem = coeff(n, one, "T")
        good = idem and all(c == Fraction(1, n) for c in cs)
        ok &= good
        print(f"  N={n}: c = {sorted(set(map(str, cs)))}, idempotent={idem}, == 1/N: {good}")
        wit["A1_classical"][str(n)] = {"c": [str(c) for c in cs], "idempotent": idem, "equals_1_over_N": good}
    q = Fraction(11, 10)
    print("A2 q = 11/10 (test point)")
    for n in (2, 3, 4):
        row = {}
        for op, pred in (("T", q ** n / qint(n, q)), ("q-T", qint(n - 1, q) / qint(n, q)),
                         ("Tinv", q ** (-n) / qint(n, q))):
            cs, idem = coeff(n, q, op)
            good = idem and all(c == pred for c in cs)
            neg = all(c == -1 / qint(n, q) for c in cs if c is not None)
            ok &= good
            row[op] = {"c": [str(c) for c in cs], "predicted": str(pred), "holds": good,
                       "equals_minus_1_over_[N]": neg, "idempotent": idem}
            print(f"  N={n} op={op:4s}: c={cs[0]} pred={pred} holds={good} idem={idem} (= -1/[N]: {neg})")
        wit["A2_q"][str(n)] = row
    rows = fcc_counts()
    print("F FCC (degree, NN inside quartet, #2nd NN, 2nd NN inside):", rows)
    fgood = rows == [(12, 3, 6, 0)]
    ok &= fgood
    avg = (3 * one + 9 * Fraction(1, 4)) / 12
    print(f"  inside 1 / across 1/4 average share = {avg}")
    wit["F_fcc"] = {"rows": rows, "as_predicted": fgood, "average_share_inside1_across_quarter": str(avg)}
    wit["all_predictions_held"] = ok
    (HERE / "bulk-edge-share.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(wit, "independent", 'producer reads no q0: exact Fraction arithmetic at the test point q = 11/10'), script_path=__file__, engine=None, q0_anchor=False), indent=2) + "\n")
    print("all predictions held:", ok)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
