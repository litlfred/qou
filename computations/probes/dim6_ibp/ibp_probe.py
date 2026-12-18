#!/usr/bin/env python3
"""Integration by parts decides how a derivative counts (bean qou-wlkl).

Exact Z[h] Hecke arithmetic reused from ../dim6_h_order/h_order_probe.py, and
exact integer / sympy arithmetic for the group-algebra spectrum. No floats, no
measured value. Preregistration: PREREGISTRATION.md (committed before this run).
"""
import itertools
import json
import os
import sys
from math import comb

import sympy

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "dim6_h_order"))
import h_order_probe as hp  # noqa: E402


def jm_letters(m):
    down = [(i, +1) for i in range(m - 2, -1, -1)]
    return down + list(reversed(down))


def full_twist_letters(n):
    return [(i, +1) for i in range(n - 1)] * n


def transposition(n, a, b):
    p = list(range(n))
    p[a], p[b] = p[b], p[a]
    return tuple(p)


def all_transpositions(n):
    s = {}
    for a, b in itertools.combinations(range(n), 2):
        s = hp.eadd(s, {transposition(n, a, b): hp.ONE})
    return s


def ident_elt(n):
    return {hp.ident(n): hp.ONE}


def partitions(n, maxpart=None):
    maxpart = n if maxpart is None else maxpart
    if n == 0:
        yield ()
        return
    for k in range(min(n, maxpart), 0, -1):
        for rest in partitions(n - k, k):
            yield (k,) + rest


def content_sum(lam):
    return sum(j - i for i, row in enumerate(lam) for j in range(row))


def dim_lambda(lam):
    n = sum(lam)
    cells = [(i, j) for i, row in enumerate(lam) for j in range(row)]
    conj = [sum(1 for r in lam if r > j) for j in range(lam[0])]
    hooks = 1
    for i, j in cells:
        hooks *= (lam[i] - j - 1) + (conj[j] - i - 1) + 1
    f = 1
    for k in range(2, n + 1):
        f *= k
    return f // hooks


def spectrum_check(n):
    perms = list(itertools.permutations(range(n)))
    idx = {p: k for k, p in enumerate(perms)}
    S = all_transpositions(n)
    M = sympy.zeros(len(perms))
    for col, g in enumerate(perms):
        prod = hp.gmul(S, {g: hp.ONE})
        for p, c in prod.items():
            M[idx[p], col] += int(c.get((0, 0, 0, 0), 0))
    x = sympy.symbols("x")
    cp = sympy.factor_list(M.charpoly(x).as_expr())
    got = {}
    for fac, mult in cp[1]:
        root = sympy.solve(fac, x)
        assert len(root) == 1
        got[int(root[0])] = got.get(int(root[0]), 0) + int(mult)
    want = {}
    for lam in partitions(n):
        c = content_sum(lam)
        want[c] = want.get(c, 0) + dim_lambda(lam) ** 2
    return {"n": n, "eigenvalue_multiplicities": {str(k): v for k, v in sorted(got.items())},
            "content_sum_prediction": {str(k): v for k, v in sorted(want.items())},
            "match": got == want}


def main():
    c1, c2, c3 = [], [], []
    for n in range(2, 6):
        J = {m: hp.word(n, jm_letters(m)) for m in range(2, n + 1)}
        prodJ = ident_elt(n)
        for m in range(2, n + 1):
            prodJ = hp.emul(prodJ, J[m])
        D2 = hp.word(n, full_twist_letters(n))
        c1.append({"n": n, "Delta2_equals_prod_J": not hp.eadd(D2, prodJ, -1)})

        totF = {}
        totR = {}
        for m in range(2, n + 1):
            totF = hp.eadd(totF, hp.eadd(J[m], ident_elt(n), -1))
            totR = hp.eadd(totR, J[m])
        S = all_transpositions(n)
        vF = hp.hval(totF)
        D2dep = hp.eadd(D2, ident_elt(n), -1)
        vD = hp.hval(D2dep)
        c2.append({"n": n, "ord_sum_departures": vF,
                   "leading_is_all_transpositions": hp.leading(totF, vF) == S,
                   "ord_Delta2_minus_1": vD,
                   "Delta2_leading_is_all_transpositions": hp.leading(D2dep, vD) == S})
        c3.append({"n": n,
                   "factor_reading_h0": hp.leading(totF, 0) == {},
                   "dressing_reading_h0_is_(n-1)id":
                       hp.leading(totR, 0) == {hp.ident(n): {(0, 0, 0, 0): n - 1}}})

    c4 = [spectrum_check(n) for n in (2, 3, 4)]
    c5 = [{"n": n, "symmetric_channel_content": content_sum((n,)),
           "equals_C(n,2)": content_sum((n,)) == comb(n, 2),
           "antisymmetric_channel_content": content_sum(tuple([1] * n)),
           "zero_content_channels": [list(l) for l in partitions(n) if content_sum(l) == 0]}
          for n in range(2, 7)]

    res = {"bean": "qou-wlkl", "C1": c1, "C2": c2, "C3": c3, "C4": c4, "C5": c5}
    ok = (all(r["Delta2_equals_prod_J"] for r in c1)
          and all(r["ord_sum_departures"] == 1 and r["leading_is_all_transpositions"]
                  and r["ord_Delta2_minus_1"] == 1 and r["Delta2_leading_is_all_transpositions"]
                  for r in c2)
          and all(r["factor_reading_h0"] and r["dressing_reading_h0_is_(n-1)id"] for r in c3)
          and all(r["match"] for r in c4))
    res["all_claims_pass"] = ok
    with open(os.path.join(HERE, "ibp_results.json"), "w") as fh:
        json.dump(res, fh, indent=1)
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()
