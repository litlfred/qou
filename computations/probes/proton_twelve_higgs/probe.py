"""Probe: do the Higgs / Yukawa results derive the 12 in m_p/m_e = 2(Vol/hbar_q^2)F_Bor - 12?

Preregistration: PREREGISTRATION.md (committed before this script ran).
Exact H_3(q) over Q(q) with sympy (T_i^2 = h T_i + 1, h = q - 1/q), convention-D Markov trace.
No float, no measured value. Emits probe.out.json beside itself.
"""
import json
import os
from itertools import permutations

import sympy as sp

q, z = sp.symbols('q z', positive=True)
h = q - 1 / q
qi = 1 / q
ID = (0, 1, 2)


def s(i):
    p = list(range(3)); p[i], p[i + 1] = p[i + 1], p[i]; return tuple(p)


def comp(a, b):
    return tuple(a[b[k]] for k in range(3))


def length(p):
    return sum(1 for i in range(3) for j in range(i + 1, 3) if p[i] > p[j])


def clean(x):
    return {k: sp.cancel(v) for k, v in x.items() if sp.cancel(v) != 0}


def add(x, y, c=1):
    r = dict(x)
    for k, v in y.items():
        r[k] = r.get(k, 0) + c * v
    return clean(r)


def mulT(x, i):
    out = {}
    si = s(i)
    for w, c in x.items():
        ws = comp(w, si)
        out[ws] = out.get(ws, 0) + c
        if length(ws) < length(w):
            out[w] = out.get(w, 0) + c * h
    return clean(out)


def red(p):
    p = list(p); w = []; ch = True
    while ch:
        ch = False
        for i in range(2):
            if p[i] > p[i + 1]:
                p[i], p[i + 1] = p[i + 1], p[i]; w.append(i); ch = True
    return list(reversed(w))


def mul(x, y):
    r = {}
    for p, c in y.items():
        t = {k: v * c for k, v in x.items()}
        for i in red(p):
            t = mulT(t, i)
        r = add(r, t)
    return r


def gen(i, e=1):
    x = mulT({ID: sp.Integer(1)}, i)
    return x if e == 1 else add(x, {ID: h}, -1)


def power(x, n):
    r = {ID: sp.Integer(1)}
    for _ in range(n):
        r = mul(r, x)
    return r


def trw(p):
    L = length(p)
    return [sp.Integer(1), z, z ** 2, z * (h * z + 1)][L]


def tr(x):
    return sp.cancel(sum(c * trw(w) for w, c in x.items()))


zD = q ** 3 / (q ** 2 + 1)
qf3 = (q ** 2 + 1 + q ** -2) * (q + 1 / q)
S0, S1 = gen(0), gen(1)
PL = add(S0, {ID: qi})          # q-eigen element of sigma_0
PR = add(S0, {ID: q}, -1)       # -q^{-1}-eigen element of sigma_0


def F(x):
    return sp.factor(sp.cancel(tr(x).subs(z, zD) * qf3 / q ** 3))


def qseries(f, n=3):
    e = sp.symbols('e')
    ser = sp.series(sp.cancel(f).subs(q, 1 + e), e, 0, n).removeO()
    return [sp.nsimplify(ser.coeff(e, k)) for k in range(n)]


out = {"PR_times_PL": str(clean(mul(PR, PL))), "T1": {}, "T2": {}}

# T1: sandwich traces, generic z, middle words sigma_1^k and a generic word
mids = {"Y3 sigma1^8": power(S1, 8), "W sigma1^4": power(S1, 4), "Z sigma1^6": power(S1, 6),
        "generic s1 s0^-1 s1": mul(mul(S1, gen(0, -1)), S1)}
for name, m in mids.items():
    out["T1"][name] = str(sp.simplify(tr(mul(mul(PL, m), PR))))

# T2: M = Y . Ybar, Ybar = PR m PL ; variants m' = m or its inverse power
hits = 0
for k in (4, 6, 8):
    for var, mb in (("same", power(S1, k)), ("inverse", power(gen(1, -1), k))):
        Y = mul(mul(PL, power(S1, k)), PR)
        Yb = mul(mul(PR, mb), PL)
        FM = F(mul(Y, Yb))
        ratio = sp.cancel(FM / h ** 2)
        ser = qseries(ratio)
        const = sp.simplify(ratio - ratio.subs(q, 2)) == 0
        val1 = ser[0]
        if val1 in (6, 12, -6, -12):
            hits += 1
        out["T2"][f"k={k} {var}"] = {
            "F(M)": str(FM), "F(M) at q=1": str(sp.limit(FM, q, 1)),
            "F(M)/h^2 series in (q-1)": [str(c) for c in ser],
            "F(M)/h^2 q-independent": bool(const)}
out["T2_hits_of_6_or_12_in_6_cells"] = hits
print(json.dumps(out, indent=1))
with open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "probe.out.json"), "w") as f:
    json.dump(out, f, indent=1)
