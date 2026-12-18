#!/usr/bin/env python3
"""Exact IBP defect: the full twist acts on channel lambda by q^(2 c(lambda))
(bean qou-wlkl; follow-on to ibp_probe.py). Exact sympy over Q(q), h = q - 1/q.
Left multiplication by Delta^2 on H_n in the T_w basis; its characteristic
polynomial must be prod_lambda (x - q^(2 c(lambda)))^((dim lambda)^2).
No floats, no measured value.
"""
import itertools
import json
import os
import sys

import sympy as sp

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "dim6_h_order"))
sys.path.insert(0, HERE)
import h_order_probe as hp  # noqa: E402
from ibp_probe import partitions, content_sum, dim_lambda, full_twist_letters  # noqa: E402

q, X = sp.symbols("q x")
hsym = q - 1 / q


def poly_to_sym(c):
    return sum(v * hsym ** k[0] for k, v in c.items() if not any(k[1:]))


def check(n):
    perms = list(itertools.permutations(range(n)))
    idx = {p: i for i, p in enumerate(perms)}
    D2 = hp.word(n, full_twist_letters(n))
    M = sp.zeros(len(perms))
    for col, g in enumerate(perms):
        prod = hp.emul(D2, hp.section(n, g, +1))
        for p, c in prod.items():
            M[idx[p], col] += poly_to_sym(c)
    cp = sp.factor(M.charpoly(X).as_expr())
    want = 1
    for lam in partitions(n):
        want *= (X - q ** (2 * content_sum(lam))) ** (dim_lambda(lam) ** 2)
    return {"n": n, "charpoly_matches_prod_(x - q^(2c))^(dim^2)": sp.simplify(cp - sp.expand(want)) == 0}


def main():
    res = {"bean": "qou-wlkl", "claim": "Delta_n^2 acts on lambda by q^(2 c(lambda))",
           "checks": [check(n) for n in (2, 3, 4)]}
    res["pass"] = all(list(c.values())[1] for c in res["checks"])
    with open(os.path.join(HERE, "exact_twist_scalar_results.json"), "w") as fh:
        json.dump(res, fh, indent=1)
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()
