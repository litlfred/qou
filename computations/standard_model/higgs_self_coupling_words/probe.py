#!/usr/bin/env python3
"""Higgs self-coupling and Higgs-gauge vertex words (bean qou-6pq2): exact h-orders.

Preregistration: PREREGISTRATION.md (committed before this script ran).
Hecke helpers copied verbatim from PR #14082
(computations/probes/yukawa_covariant_vertex/vertex_probe.py, lines 9-200) so both
threads measure with the same grammar. Exact integer Laurent arithmetic; the only measured
numbers appear in the comparison block of main(), never in a word.
"""
import json
import os
from itertools import permutations
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402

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


def connected(factors):
    deps = [dep(f) for f in factors]
    C = prod(*deps)
    return order(C), [order(d)[0] for d in deps]


LEG = {"H": 4, "W": 2, "Z": 3}   # sigma^(2k): H = sigma^8, W = sigma^4, Z = sigma^6


def legs_word(n, legs, crossings):
    return [word(n, [(c, 1)] * (2 * LEG[l])) for l, c in zip(legs, crossings)]


def main():
    from fractions import Fraction as F
    verts = {"HHH": "HHH", "HHHH": "HHHH", "HWW": "WHW", "HZZ": "ZHZ",
             "HHWW": "WHHW", "HHZZ": "ZHHZ"}
    res = {}
    for name, legs in verts.items():
        k = len(legs)
        n = k + 1
        chain = list(range(k))
        evenodd = [c for c in chain if c % 2 == 0] + [c for c in chain if c % 2 == 1]
        r = {}
        for oname, order_ in [("chain", chain), ("even_first", evenodd)]:
            # leg l_i sits on crossing i; ordering only changes multiplication order
            ws = legs_word(n, legs, chain)
            ws = [ws[c] for c in order_]
            x = prod(*ws)
            (cv, clead), fo = connected(ws)
            pv, plead = order(dep(x))
            r[oname] = {"plain_departure_order": pv, "connected_order": cv,
                        "factor_orders": fo, "connected_leading_(q-1)": clead,
                        "classical_image": {"".join(map(str, p)): c[0] for p, c in cl(x).items()}}
            print(name, oname, "plain", pv, "connected", cv, "lead", clead, flush=True)
        r["orderings_agree_on_orders"] = (
            r["chain"]["connected_order"] == r["even_first"]["connected_order"]
            and r["chain"]["plain_departure_order"] == r["even_first"]["plain_departure_order"])
        lc = list(r["chain"]["connected_leading_(q-1)"].values())
        r["leading_coefficient_chain"] = lc[0] if len(lc) == 1 else lc
        r["expected_8^k_prod_k"] = (2 ** k) * eval("*".join(str(LEG[l]) for l in legs))
        res[name] = r
    lead = {k: F(v["leading_coefficient_chain"]) for k, v in res.items()}
    q2 = {"HHHH/HHH": lead["HHHH"] / lead["HHH"] / 2,   # per extra leg, removing the extra 2 of (q-1)
          "HHWW/HWW": lead["HHWW"] / lead["HWW"] / 2,
          "HHZZ/HZZ": lead["HHZZ"] / lead["HZZ"] / 2}
    # ---- comparison only (Q3): on-shell m_W^2/m_Z^2, PDG 2024 central values ----
    from mpmath import mp, mpf
    with mp.workdps(60):
        mW, mZ = mpf("80.3692"), mpf("91.1880")
        target = mW**2 / mZ**2
        r44 = lead["HWW"] / lead["HZZ"]
        cmp = {}
        for nm, val in [("leading coefficient (4/9)", r44), ("sqrt of leading (2/3)", F(2, 3))]:
            v = mpf(val.numerator) / val.denominator
            cmp[nm] = {"value": str(val), "rel_dev": mp.nstr((v - target) / target, 8),
                       "within_1pct": bool(abs((v - target) / target) < mpf("0.01"))}
        out = {"preregistration": "PREREGISTRATION.md", "vertices": res,
               "Q2_per_extra_Higgs_leg": {k: str(v) for k, v in q2.items()},
               "Q2_universal": len(set(q2.values())) == 1,
               "Q3_comparison": {"mW2_over_mZ2_onshell": mp.nstr(target, 12),
                                 "inputs": "PDG 2024 mW 80.3692, mZ 91.1880 GeV (comparison only)",
                                 "readings": cmp}}
    path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "probe.out.json")
    with open(path, "w") as f:
        json.dump(out, f, indent=1, sort_keys=True, default=_mpf_strict_json_default)
    print(json.dumps({k: out[k] for k in ("Q2_per_extra_Higgs_leg", "Q2_universal", "Q3_comparison")}, indent=1, default=_mpf_strict_json_default))


if __name__ == "__main__":
    main()
