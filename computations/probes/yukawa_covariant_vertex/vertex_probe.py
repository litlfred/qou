#!/usr/bin/env python3
"""Candidate Yukawa (f f H) and covariant-derivative (D) vertex words: exact h-order.

Preregistration: PREREGISTRATION.md (committed before this script ran).
Hecke algebra H_n over Z[q, q^-1], sigma_i^2 = 1 + h sigma_i, h = q - q^-1.
Exact integer Laurent polynomials; no floating point, no measured value.
"""
import json
import os
from itertools import permutations

# ---------- Laurent polynomials in q: dict exponent -> int ----------


def padd(a, b, s=1):
    r = dict(a)
    for k, v in b.items():
        r[k] = r.get(k, 0) + s * v
        if r[k] == 0:
            del r[k]
    return r


def pmul(a, b):
    r = {}
    for k1, v1 in a.items():
        for k2, v2 in b.items():
            r[k1 + k2] = r.get(k1 + k2, 0) + v1 * v2
            if r[k1 + k2] == 0:
                del r[k1 + k2]
    return r


ONE = {0: 1}
Q = {1: 1}
QI = {-1: 1}
H = {1: 1, -1: -1}


def at1(a):
    return sum(a.values())


def val1(a):
    """(q-1)-adic valuation and leading coefficient of a Laurent polynomial."""
    if not a:
        return None, 0
    lo = min(a)
    coeffs = [a.get(lo + i, 0) for i in range(max(a) - lo + 1)]  # ascending
    v = 0
    while True:
        s = sum(coeffs)
        if s != 0:
            return v, s
        # divide by (q - 1): synthetic division of ascending coeffs
        # p(q) = (q-1) r(q); ascending: r_0 = -p_0, r_k = r_{k-1} - p_k
        r, acc = [], 0
        for c in coeffs[:-1]:
            acc = acc - c
            r.append(acc)
        coeffs = r
        v += 1


# ---------- Hecke elements: dict perm -> poly ----------


def ident(n):
    return tuple(range(n))


def eadd(x, y, s=1):
    r = dict(x)
    for p, c in y.items():
        r[p] = padd(r.get(p, {}), c, s)
        if not r[p]:
            del r[p]
    return r


def escale(x, c):
    r = {}
    for p, a in x.items():
        v = pmul(a, c)
        if v:
            r[p] = v
    return r


def rmul_gen(x, i):
    r = {}
    for p, c in x.items():
        q = list(p)
        q[i], q[i + 1] = q[i + 1], q[i]
        r = eadd(r, {tuple(q): c})
        if p[i] > p[i + 1]:
            r = eadd(r, {p: pmul(c, H)})
    return r


def reduced_word(p):
    p = list(p)
    w = []
    changed = True
    while changed:
        changed = False
        for i in range(len(p) - 1):
            if p[i] > p[i + 1]:
                p[i], p[i + 1] = p[i + 1], p[i]
                w.append(i)
                changed = True
    return list(reversed(w))


def emul(x, y):
    r = {}
    for p, c in y.items():
        t = escale(x, c)
        for i in reduced_word(p):
            t = rmul_gen(t, i)
        r = eadd(r, t)
    return r


def unit(n):
    return {ident(n): dict(ONE)}


def scal(n, c):
    return {ident(n): dict(c)}


def T(n, i, sign=1):
    e = rmul_gen(unit(n), i)
    if sign == -1:
        e = eadd(e, scal(n, H), -1)
    return e


def word(n, letters):
    e = unit(n)
    for i, s in letters:
        e = emul(e, T(n, i, s))
    return e


def prod(*xs):
    r = xs[0]
    for x in xs[1:]:
        r = emul(r, x)
    return r


def cl(x):
    """Classical image: coefficients at q=1 on the positive section."""
    r = {}
    for p, c in x.items():
        v = at1(c)
        if v:
            r[p] = {0: v}
    return r


def dep(x):
    return eadd(x, cl(x), -1)


def order(x):
    """(q-1)-valuation of x and leading symbol in Z[S_n]."""
    v = None
    for c in x.values():
        vv, _ = val1(c)
        if vv is not None:
            v = vv if v is None else min(v, vv)
    if v is None:
        return None, {}
    lead = {}
    for p, c in x.items():
        vv, lc = val1(c)
        if vv == v:
            lead["".join(map(str, p))] = lc
    return v, lead


def group_mult(a, b, n):
    """Product of leading symbols in Z[S_n] (classical group algebra)."""
    r = {}
    for pa, ca in a.items():
        for pb, cb in b.items():
            x = tuple(int(c) for c in pa)
            y = tuple(int(c) for c in pb)
            # matches emul at h=0: T_x T_y -> perm of word(x) then word(y)
            z = list(x)
            for i in reduced_word(y):
                z[i], z[i + 1] = z[i + 1], z[i]
            k = "".join(map(str, z))
            r[k] = r.get(k, 0) + ca * cb
            if r[k] == 0:
                del r[k]
    return r


def report(name, x):
    v, lead = order(dep(x))
    vx, _ = order(x)
    return {"name": name, "zero_element": not x, "ord_departure_q_minus_1": v,
            "h_order": v, "leading_symbol_(q-1)": lead,
            "h_leading_symbol_divisor": (2 ** v) if v is not None else None,
            "classical_image": {"".join(map(str, p)): c[0] for p, c in cl(x).items()}}


def connected(name, factors, n):
    deps = [dep(f) for f in factors]
    C = prod(*deps)
    v, lead = order(C)
    orders = [order(d)[0] for d in deps]
    L = None
    for d in deps:
        _, l = order(d)
        L = l if L is None else group_mult(L, l, n)
    s = sum(o for o in orders) if all(o is not None for o in orders) else None
    return {"name": name, "factor_orders": orders, "sum_of_orders": s,
            "connected_order": v, "connected_zero": not C,
            "leading_symbol_product_zero": (L == {}),
            "equality_holds": (v == s) if (v is not None and s is not None) else None}


def main():
    n = 3
    s0, s1 = T(n, 0), T(n, 1)
    s0i, s1i = T(n, 0, -1), T(n, 1, -1)
    PiR = lambda g: eadd(scal(n, Q), g, -1)        # q - sigma
    PiL = lambda g: eadd(g, scal(n, QI))           # sigma + q^-1
    V = prod(s0, s1i)
    e = word(n, [(0, 1), (1, 1), (0, 1)])
    H01 = word(n, [(0, 1)] * 8)
    H12 = word(n, [(1, 1)] * 8)
    J2 = word(n, [(1, 1), (0, 1), (0, 1), (1, 1)])

    # sanity: projectors
    checks = {}
    checks["PiR_PiL_zero"] = not prod(PiR(s0), PiL(s0))   # (q-s)(s+q^-1) = 0
    checks["sigma_minus_inverse_is_h"] = eadd(s0, s0i, -1) == scal(n, H)

    Y1 = prod(PiL(s0), PiR(s1))
    Y2 = prod(H01, J2)
    Y3 = prod(PiL(s0), H12, PiR(s0))
    D1 = eadd(J2, unit(n), -1)
    D2 = eadd(word(n, [(0, 1), (0, 1)]), unit(n), -1)
    ad = lambda a, x: eadd(prod(a, x), prod(x, a), -1)

    cands = [report("Y1 = Pi_L(s0) Pi_R(s1)", Y1),
             report("Y2 = sigma0^8 J2", Y2),
             report("Y3 = Pi_L(s0) sigma1^8 Pi_R(s0)", Y3),
             report("J2 = sigma1 sigma0^2 sigma1 (JM element)", J2),
             report("D1 = J2 - 1", D1),
             report("D2 = sigma0^2 - 1", D2),
             report("D3a = ad_V(e), e = electron", ad(V, e)),
             report("D3b = ad_V(V) (control)", ad(V, V)),
             report("D3c = ad_V(Y1)", ad(V, Y1)),
             report("photon letter V (reference)", V),
             report("Higgs word sigma0^8 (reference)", H01)]

    # D1 / h: check classical shadow equals classical JM element (02)+(12)
    v, lead = order(D1)
    checks["D1_order"] = v
    checks["D1_leading_(q-1)"] = lead  # = 2 * JM, since h ~ 2(q-1)

    # Y3 sandwich: Pi_L(s0) x Pi_R(s0); is it zero for any x in span? report x = 1, sigma1
    checks["PiL_1_PiR_same_crossing_zero"] = not prod(PiL(s0), PiR(s0))
    checks["PiL_s1_PiR_zero"] = not prod(PiL(s0), s1, PiR(s0))

    # Exact identities (post-run checks, recorded as such; not part of the preregistered measures)
    hs = lambda x: escale(x, H)
    checks["J2_eq_1_plus_h(s1 + s1 s0 s1)"] = (
        J2 == eadd(unit(n), hs(eadd(s1, prod(s1, s0, s1)))))
    n4 = 4
    J3 = word(n4, [(2, 1), (1, 1), (0, 1), (0, 1), (1, 1), (2, 1)])
    t = lambda i: T(n4, i)
    L3 = eadd(eadd(t(2), prod(t(2), t(1), t(2))), prod(t(2), t(1), t(0), t(1), t(2)))
    checks["J3_eq_1_plus_h(L3)_on_H4"] = (J3 == eadd(unit(n4), escale(L3, H)))
    s1sq = prod(s1, s1)
    poly = eadd(eadd(eadd(prod(s1sq, s1sq, s1sq), prod(s1sq, s1sq)), s1sq), unit(n))
    checks["Y3_eq_h_PiL_s1(s1^6+s1^4+s1^2+1)_PiR"] = (
        Y3 == hs(prod(PiL(s0), s1, poly, PiR(s0))))
    checks["Y3_classical_image_zero"] = (cl(Y3) == {})
    # Higgs-knot specificity: replace sigma1^8 by other torus words
    spec = {}
    for k in [2, 4, 6, 7, 8]:
        Yk = prod(PiL(s0), word(n, [(1, 1)] * k), PiR(s0))
        spec[f"sigma1^{k}"] = {"plain_order": order(Yk)[0],
                               "classical_image_zero": cl(Yk) == {}}
    checks["chirality_sandwich_by_word"] = spec
    # plain (whole-element) order of the Y3 class products
    checks["plain_order_Y3*s1^8*s0^8"] = order(prod(Y3, H12, H01))[0]
    checks["plain_order_Y3*V*V"] = order(prod(Y3, V, V))[0]

    classes = []
    for yname, Y in [("Y1", Y1), ("Y2", Y2), ("Y3", Y3)]:
        classes.append(connected(f"psi^2 H^3 = {yname} * sigma1^8 * sigma0^8", [Y, H12, H01], n))
        classes.append(connected(f"psi^2 X H = {yname} * V * V", [Y, V, V], n))
    for dname, Dx in [("J2", J2), ("D2word", word(n, [(0, 1), (0, 1)]))]:
        classes.append(connected(f"H^4 D^2 = {dname} * {dname} * sigma0^8", [Dx, Dx, H01], n))
        classes.append(connected(f"psi^2 H^2 D = {dname} * sigma0^8 * V", [Dx, H01, V], n))

    out = {"preregistration": "PREREGISTRATION.md", "n": n, "checks": checks,
           "candidates": cands, "classes": classes}
    path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "vertex_results.json")
    with open(path, "w") as f:
        json.dump(out, f, indent=1, sort_keys=True)
    print(json.dumps(out, indent=1, sort_keys=True))


if __name__ == "__main__":
    main()
