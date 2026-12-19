#!/usr/bin/env python3
"""Yukawa vertex word and the h-order of psi^2H^3, psi^2XH (bean qou-wlkl).

Reuses the exact Z[h] Hecke arithmetic of ../dim6_h_order/h_order_probe.py.
Y1 = sigma0 - sigma0^-1 (PR #14160 reading P1). Y2 = q - sigma0 (P2) is handled by the
scalar argument in the audit: D(Y2) = (q - 1) * 1, with q not in Z[h].
No floating point, no measured value. Preregistration: PREREGISTRATION.md.
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "dim6_h_order"))
import h_order_probe as hp  # noqa: E402

MINUS = {(0, 0, 0, 0): -1}


def y1_terms(k=0):
    return [(hp.ONE, [(k, +1)]), (MINUS, [(k, -1)])]


def single(letters):
    return [(hp.ONE, letters)]


def factor(n, terms):
    e, sec = hp.lin(n, terms)
    return e, {s: hp.departure(e, sec, s) for s in (+1, -1)}


def product(label, n, factors, reading):
    elems, deps, vs, leads = [], [], [], []
    for _, terms in factors:
        e, d = factor(n, terms)
        v = hp.hval(d[+1])
        elems.append(e)
        deps.append(d[+1])
        vs.append(v)
        leads.append(hp.leading(d[+1], v))
    C = deps[0]
    for d in deps[1:]:
        C = hp.emul(C, d)
    rest = deps[1]
    for d in deps[2:]:
        rest = hp.emul(rest, d)
    L = leads[0]
    for l in leads[1:]:
        L = hp.gmul(L, l)
    cv, rv = hp.hval(C), hp.hval(rest)
    # claim 3: C == h * (connected part of the remaining factors) when factor 0 is Y1
    h_times_rest = {p: hp.pmul(c, hp.H) for p, c in rest.items()}
    return {"class": label, "reading": reading, "strands": n,
            "factors": [f for f, _ in factors],
            "factor_ord+": vs, "connected_ord": cv,
            "connected_ord_without_yukawa": rv,
            "claim3_C_equals_h_times_rest": C == h_times_rest,
            "leading_symbol_product_nonzero": bool(L),
            "claim1_prev": "pass" if (cv == sum(vs)) == bool(L) and cv >= sum(vs) else "FAIL"}


def main():
    e, d = factor(2, y1_terms())
    one2 = {hp.ident(2): hp.H}
    claim1 = {"D+(Y1) == h*1": d[+1] == one2, "D-(Y1) == h*1": d[-1] == one2,
              "Y1 == h*1": e == one2}

    Vl = [(0, +1), (1, -1)]
    H0 = [(0, +1)] * 8
    tests = [
        ("psi^2 H^3", 3, [("Y1(0,1)", y1_terms(0)), ("H(0,1)", single(H0))], "tree; same strands"),
        ("psi^2 H^3", 3, [("Y1(0,1)", y1_terms(0)), ("H(1,2)", single(hp.shift(H0, 1)))], "tree; shared strand"),
        ("psi^2 H^3", 4, [("Y1(0,1)", y1_terms(0)), ("H(2,3)", single(hp.shift(H0, 2)))], "tree; disjoint"),
        ("psi^2 X H", 3, [("Y1(0,1)", y1_terms(0)), ("V", single(Vl)), ("H(0,1)", single(H0))], "loop; same strands"),
        ("psi^2 X H", 3, [("Y1(1,2)", y1_terms(1)), ("V", single(Vl)), ("H(0,1)", single(H0))], "loop; shared strand"),
        ("psi^2 X H", 4, [("Y1(2,3)", y1_terms(2)), ("V", single(Vl)), ("H(0,1)", single(H0))], "loop; Y disjoint"),
    ]
    prods = [product(*t) for t in tests]
    res = {"bean": "qou-wlkl", "source": "PR #14160 @ 9501519caf, readings P1/P2",
           "claim1_Y1": claim1, "products": prods,
           "failures": sum(1 for p in prods if p["claim1_prev"] == "FAIL" or not p["claim3_C_equals_h_times_rest"])}
    with open(os.path.join(HERE, "yukawa_results.json"), "w") as fh:
        json.dump(res, fh, indent=1)
    print(json.dumps(claim1))
    for p in prods:
        print(p["class"], "|", p["reading"], "| ords", p["factor_ord+"], "| connected", p["connected_ord"],
              "| without Y", p["connected_ord_without_yukawa"], "| C=h*rest", p["claim3_C_equals_h_times_rest"],
              "|", p["claim1_prev"])
    print("failures", res["failures"])


if __name__ == "__main__":
    main()
