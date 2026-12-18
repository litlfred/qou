#!/usr/bin/env python3
"""h-order of vertex words and of dimension-6 operator classes (bean qou-ase8).

Exact arithmetic over Z[h, phi0, phi1, phi01] in the Hecke algebra H_n with
T_i^2 = 1 + h T_i (repo convention sigma^2 = (q - q^-1) sigma + 1).
No floating point, no measured value. Preregistration: PREREGISTRATION.md.

ord+(w): h-valuation of w - T_{pi(w)} (positive / Matsumoto section).
ord-(w): same against the negative section pi -> prod of T_i^-1 along a reduced word.
Connected part of g_1...g_k: prod_j D(g_j). Connected order: its h-valuation.
"""
import itertools
import json
import os
import sys

NVARS = 4  # exponents of (h, phi0, phi1, phi01)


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
            k = tuple(x + y for x, y in zip(k1, k2))
            r[k] = r.get(k, 0) + v1 * v2
            if r[k] == 0:
                del r[k]
    return r


ONE = {(0, 0, 0, 0): 1}
H = {(1, 0, 0, 0): 1}


def var(i):
    e = [0] * NVARS
    e[i] = 1
    return {tuple(e): 1}


# ---- Hecke algebra elements: dict perm(tuple) -> poly ----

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
    """x * T_i."""
    r = {}
    for p, c in x.items():
        q = list(p)
        q[i], q[i + 1] = q[i + 1], q[i]
        q = tuple(q)
        r = eadd(r, {q: c})
        if p[i] > p[i + 1]:  # length drops: T_p T_i = T_{p s_i} + h T_p
            r = eadd(r, {p: pmul(c, H)})
    return r


def reduced_word(p):
    """A reduced word i_1..i_k with T_p = T_{i_1}...T_{i_k} (bubble sort)."""
    p = list(p)
    word = []
    changed = True
    while changed:
        changed = False
        for i in range(len(p) - 1):
            if p[i] > p[i + 1]:
                p[i], p[i + 1] = p[i + 1], p[i]
                word.append(i)
                changed = True
    return list(reversed(word))


def emul(x, y):
    r = {}
    for p, c in y.items():
        t = escale(x, c)
        for i in reduced_word(p):
            t = rmul_gen(t, i)
        r = eadd(r, t)
    return r


def T(n, i, sign=1):
    e = {ident(n): ONE}
    e = rmul_gen(e, i)
    if sign == -1:  # T_i^-1 = T_i - h
        e = eadd(e, {ident(n): H}, -1)
    return e


def word(n, letters):
    """letters: list of (i, +-1)."""
    e = {ident(n): ONE}
    for i, s in letters:
        e = emul(e, T(n, i, s))
    return e


def perm_of(n, letters):
    p = list(range(n))
    for i, _ in letters:
        p[i], p[i + 1] = p[i + 1], p[i]
    return tuple(p)


def section(n, p, sign):
    return word(n, [(i, sign) for i in reduced_word(p)])


def hval(x):
    v = None
    for c in x.values():
        for k in c:
            v = k[0] if v is None else min(v, k[0])
    return v  # None = zero element (order infinity)


def leading(x, v):
    """Coefficient of h^v, specialised to the group algebra Z[phi][S_n]."""
    r = {}
    for p, c in x.items():
        for k, a in c.items():
            if k[0] == v:
                kk = (0,) + k[1:]
                r.setdefault(p, {})
                r[p] = padd(r[p], {kk: a})
                if not r[p]:
                    del r[p]
    return r


def gmul(a, b):
    """Group algebra product (perm composition matching rmul convention)."""
    r = {}
    for p, c in a.items():
        for q, d in b.items():
            # T_p T_q at h=0 is the permutation p*q with p acting by positions:
            pq = tuple(p[q[j]] for j in range(len(q)))
            r = eadd(r, {pq: pmul(c, d)})
    return r


# ---- vertex generators (dict name -> (n, linear combination of words)) ----

def lin(n, terms):
    """terms: list of (poly coeff, letters)."""
    e, sec = {}, {+1: {}, -1: {}}
    for c, letters in terms:
        e = eadd(e, escale(word(n, letters), c))
        p = perm_of(n, letters)
        for s in (+1, -1):
            sec[s] = eadd(sec[s], escale(section(n, p, s), c))
    return e, sec


def shift(letters, k):
    return [(i + k, s) for i, s in letters]


GENS = {
    "sigma0": [(+1, [(0, +1)])],
    "sigma0^-1": [(+1, [(0, -1)])],
    "V=sigma0 sigma1^-1": [(+1, [(0, +1), (1, -1)])],
    "V^2": [(+1, [(0, +1), (1, -1)] * 2)],
    "V^3": [(+1, [(0, +1), (1, -1)] * 3)],
    "electron sigma0 sigma1 sigma0": [(+1, [(0, +1), (1, +1), (0, +1)])],
    "W = sigma0^4": [(+1, [(0, +1)] * 4)],
    "Z-word sigma0^6": [(+1, [(0, +1)] * 6)],
    "H-word sigma0^8": [(+1, [(0, +1)] * 8)],
}


def build(n, spec):
    terms = [(ONE, letters) for _, letters in spec]
    return lin(n, terms)


def departure(e, sec, s):
    return eadd(e, sec[s], -1)


def report_word(name, n, e, sec):
    out = {"name": name, "strands": n}
    for s, lab in ((+1, "ord+"), (-1, "ord-")):
        d = departure(e, sec, s)
        v = hval(d)
        out[lab] = "inf" if v is None else v
    out["h_degree_of_word"] = max(k[0] for c in e.values() for k in c)
    return out


def photon(n=3):
    terms = [
        (ONE, []),
        (var(1), [(0, +1)]),
        (var(2), [(1, +1)]),
        (var(3), [(0, +1), (1, -1)]),
    ]
    return lin(n, terms)


def product_test(label, n, factors, reading):
    """factors: list of (name, letters placed in H_n)."""
    elems, deps, vs, leads = [], [], [], []
    for _, letters in factors:
        e, sec = lin(n, [(ONE, letters)])
        d = departure(e, sec, +1)
        v = hval(d)
        elems.append(e)
        deps.append(d)
        vs.append(v)
        leads.append(None if v is None else leading(d, v))
    total = elems[0]
    for e in elems[1:]:
        total = emul(total, e)
    all_letters = [l for _, ls in factors for l in ls]
    _, tsec = lin(n, [(ONE, all_letters)])
    plain = hval(departure(total, tsec, +1))
    res = {"class": label, "reading": reading, "strands": n,
           "factors": [f for f, _ in factors],
           "factor_ord+": ["inf" if v is None else v for v in vs],
           "plain_ord+_of_product": "inf" if plain is None else plain}
    if any(v is None for v in vs):
        res["connected_ord"] = "inf (a factor equals its section)"
        res["claim1"] = "n/a"
        return res
    C = deps[0]
    for d in deps[1:]:
        C = emul(C, d)
    cv = hval(C)
    L = leads[0]
    for l in leads[1:]:
        L = gmul(L, l)
    nonzero = bool(L)
    res["sum_of_factor_orders"] = sum(vs)
    res["connected_ord"] = "inf" if cv is None else cv
    res["leading_symbol_product_nonzero"] = nonzero
    ok = (cv is None and not nonzero) or (cv is not None and cv >= sum(vs) and
                                          ((cv == sum(vs)) == nonzero))
    res["claim1"] = "pass" if ok else "FAIL"
    return res


def main():
    words = []
    for name, spec in GENS.items():
        n = 2 if name.startswith(("W", "Z", "H", "sigma0")) else 3
        e, sec = build(n, spec)
        words.append(report_word(name, n, e, sec))
    e, sec = photon()
    words.append(report_word("photon 1+phi0 s0+phi1 s1+phi01 s0 s1^-1", 3, e, sec))

    Vl = [(0, +1), (1, -1)]
    W0 = [(0, +1)] * 4
    H0 = [(0, +1)] * 8
    tests = [
        # control products
        ("control: sigma0 * sigma0^-1", 2, [("sigma0", [(0, +1)]), ("sigma0^-1", [(0, -1)])], "control"),
        ("control: V * V^-1 type, sigma1^-1 sigma1^-1", 3, [("s1^-1", [(1, -1)]), ("s1^-1", [(1, -1)])], "control"),
        ("control: disjoint V(0,1) V(3,4)", 6, [("V", Vl), ("V", shift(Vl, 3))], "control, far commutation"),
        # Warsaw classes, readings
        ("psi^4 via two W vertices, shared mediator strand", 3,
         [("W(0,1)", W0), ("W(1,2)", shift(W0, 1))],
         "Reading: tree W exchange; W = sigma^4 per catalogue"),
        ("psi^4 via two V vertices, shared strand", 4,
         [("V(0,1,2)", Vl), ("V(1,2,3)", shift(Vl, 1))],
         "Reading: tree gauge exchange with strong/photon chiral vertex V"),
        ("X^3 via V^3 (three V on the same strands)", 3,
         [("V", Vl), ("V", Vl), ("V", Vl)],
         "Reading (handoff note): X^3 <-> Borromean core V^3; loop-generated in AEW"),
        ("H^6 via two H-words, shared strand", 3,
         [("H(0,1)", H0), ("H(1,2)", shift(H0, 1))],
         "Weak reading: H = sigma^8 is a closure word of T(2,8), not a vertex word"),
        ("X^2 H^2 via V V H", 3,
         [("V", Vl), ("V", Vl), ("H(0,1)", H0)],
         "Weak reading: loop-generated in AEW; H as sigma^8"),
    ]
    prods = [product_test(*t) for t in tests]

    gaps = [
        {"class": "psi^2 H^3", "missing": "Yukawa vertex word (catalogue: Yukawa replaced by a volume)"},
        {"class": "psi^2 X H", "missing": "Yukawa vertex word"},
        {"class": "H^4 D^2", "missing": "covariant derivative D has no word"},
        {"class": "psi^2 H^2 D", "missing": "covariant derivative D has no word"},
    ]
    out = {"bean": "qou-ase8", "convention": "T_i^2 = 1 + h T_i, h = q - q^-1",
           "words": words, "products": prods, "gaps": gaps}
    path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "h_order_results.json")
    with open(path, "w") as f:
        json.dump(out, f, indent=1)
    json.dump(out, sys.stdout, indent=1)
    fails = [p for p in prods if p.get("claim1") == "FAIL"]
    print(f"\nclaim1 failures: {len(fails)}")


if __name__ == "__main__":
    main()
