"""Probe 2: Yukawa self-energy ratio E(beta_Bor)/E(e); do Higgs results derive the 12 in m_p/m_e = 2(Vol/hbar_q^2)F_Bor - 12?

Preregistration: PREREGISTRATION-2.md (committed before this script ran).
Exact H_3(q) over Q(q) with sympy (T_i^2 = h T_i + 1, h = q - 1/q), convention-D Markov trace.
No float, no measured value. Emits probe2.out.json beside itself.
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



def Pl(s):
    return add(s, {ID: qi})


def Pr(s):
    return add(s, {ID: q}, -1)


def E(w, k, inv):
    tot = 0
    for i, j in ((0, 1), (1, 0)):
        si, sj = gen(i), gen(j)
        Y = mul(mul(Pl(si), power(sj, k)), Pr(si))
        Yb = mul(mul(Pr(si), power(gen(j, -1) if inv else sj, k)), Pl(si))
        tot += tr(mul(w, mul(Y, Yb))).subs(z, zD) * qf3 / q ** 3
    return sp.cancel(tot)


def wordof(letters):
    x = {ID: sp.Integer(1)}
    for i, e in letters:
        x = mul(x, gen(i, e))
    return x


bor = wordof([(0, 1), (1, -1)] * 3)
ele = wordof([(0, 1), (1, 1), (0, 1)])
res = {}
hits = []
for k in (4, 6, 8):
    for inv in (False, True):
        Eb, Ee = E(bor, k, inv), E(ele, k, inv)
        R = sp.cancel(Eb / Ee) if Ee != 0 else None
        cell = f"k={k} {'inverse' if inv else 'same'}"
        if R is None:
            res[cell] = {"E_e": "0"}
            continue
        ser = qseries(R)
        res[cell] = {"R": str(sp.factor(R)), "R series in (q-1)": [str(c) for c in ser]}
        if ser[0] in (6, 12):
            hits.append(cell)
res["hits_R1_in_6_12"] = hits
print(json.dumps(res, indent=1))
with open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "probe2.out.json"), "w") as f:
    json.dump(res, f, indent=1)
