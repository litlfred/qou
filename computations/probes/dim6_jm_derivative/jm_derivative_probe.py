#!/usr/bin/env python3
"""Jucys-Murphy element as the derivative (D) word (bean qou-wlkl).

Reuses the exact Z[h] Hecke arithmetic of ../dim6_h_order/h_order_probe.py.
No floating point, no measured value. Preregistration: PREREGISTRATION.md.
"""
import itertools
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "dim6_h_order"))
import h_order_probe as hp  # noqa: E402


def jm_letters(m):
    """J_m = T_{m-1}..T_1 T_1..T_{m-1}; 0-indexed generators (m >= 2)."""
    down = [(i, +1) for i in range(m - 2, -1, -1)]
    return down + list(reversed(down))


def transposition(n, a, b):
    p = list(range(n))
    p[a], p[b] = p[b], p[a]
    return tuple(p)


def claim1_jm():
    out = []
    for m in range(2, 6):
        n = m
        e, sec = hp.lin(n, [(hp.ONE, jm_letters(m))])
        d = hp.departure(e, sec, +1)
        v = hp.hval(d)
        lead = hp.leading(d, v)
        expect = {}
        for i in range(m - 1):
            expect = hp.eadd(expect, {transposition(n, i, m - 1): hp.ONE})
        out.append({"m": m, "strands": n, "ord+": v,
                    "classical_image_identity": hp.perm_of(n, jm_letters(m)) == hp.ident(n),
                    "leading_equals_additive_JM": lead == expect,
                    "h_degree_of_J_m": max(k[0] for c in e.values() for k in c)})
    return out


def commutes(n, a, b):
    ea, _ = hp.lin(n, [(hp.ONE, a)])
    eb, _ = hp.lin(n, [(hp.ONE, b)])
    return not hp.eadd(hp.emul(ea, eb), hp.emul(eb, ea), -1)


def main():
    n = 4
    H12 = ("H(1,2)=T1^8", [(0, +1)] * 8)
    H34 = ("H(3,4)=T3^8", [(2, +1)] * 8)
    W12 = ("W(1,2)=T1^4", [(0, +1)] * 4)
    W34 = ("W(3,4)=T3^4", [(2, +1)] * 4)
    H23 = ("H(2,3)=T2^8", [(1, +1)] * 8)
    J = {m: (f"J{m}", jm_letters(m)) for m in (2, 3, 4)}

    products = []
    for m, mp in itertools.combinations_with_replacement((2, 3, 4), 2):
        for order in ("HHDD", "DHDH"):
            f = ([H12, H34, J[m], J[mp]] if order == "HHDD"
                 else [J[m], H12, J[mp], H34])
            products.append(hp.product_test(
                "H^4 D^2", n, f,
                f"H-words on pairs (1,2),(3,4); D = J{m}, J{mp}; order {order}"))
    for (w, hh) in ((W12, H34), (W34, H12), (W12, H23)):
        for m in (2, 3, 4):
            for order in ("WHD", "DWH"):
                f = [w, hh, J[m]] if order == "WHD" else [J[m], w, hh]
                products.append(hp.product_test(
                    "psi^2 H^2 D", n, f,
                    f"psi pair {w[0]}, {hh[0]}, D = J{m}; order {order}"))

    comm = {}
    for m in (2, 3, 4):
        for x in (H12, H34, H23, W12, W34):
            comm[f"J{m} vs {x[0]}"] = commutes(n, J[m][1], x[1])

    res = {
        "bean": "qou-wlkl",
        "claim1_jm_order_and_leading_symbol": claim1_jm(),
        "products": products,
        "claim1_failures": sum(1 for p in products if p.get("claim1") == "FAIL"),
        "connected_orders_seen": sorted({str(p["connected_ord"]) for p in products}),
        "commutation": comm,
    }
    with open(os.path.join(HERE, "jm_derivative_results.json"), "w") as fh:
        json.dump(res, fh, indent=1)
    print(json.dumps({k: res[k] for k in ("claim1_jm_order_and_leading_symbol",
                                           "claim1_failures", "connected_orders_seen")}, indent=1))
    for p in products:
        print(p["class"], "|", p["reading"], "| factor ords", p["factor_ord+"],
              "| plain", p["plain_ord+_of_product"], "| connected", p["connected_ord"],
              "| claim1", p["claim1"])
    print(json.dumps(comm, indent=1))


if __name__ == "__main__":
    main()
