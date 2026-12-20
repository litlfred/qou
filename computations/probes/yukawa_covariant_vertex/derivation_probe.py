"""Exact checks for the Conditional -> Derived routes (preregistered addendum 2026-12-13).

H_3 over Q at q = 2 (generic rational point), basis T_w for w in S_3, Fractions only.
"""
from fractions import Fraction as F
from itertools import permutations
import json

q = F(2); qi = 1 / q; h = q - qi
PERMS = list(permutations(range(3)))
IDX = {p: i for i, p in enumerate(PERMS)}

def compose(a, b):  # (a*b)(i) = a(b(i))
    return tuple(a[b[i]] for i in range(3))

def length(p):
    return sum(1 for i in range(3) for j in range(i + 1, 3) if p[i] > p[j])

S = [(1, 0, 2), (0, 2, 1)]

def rmul_gen(x, k):
    """x * T_{s_k}, relation T_s^2 = 1 + h T_s."""
    out = [F(0)] * 6
    for i, c in enumerate(x):
        if c == 0:
            continue
        w = PERMS[i]; ws = compose(w, S[k])
        if length(ws) > length(w):
            out[IDX[ws]] += c
        else:
            out[IDX[ws]] += c
            out[i] += h * c
    return out

def basis(w):
    v = [F(0)] * 6; v[IDX[w]] = F(1); return v

def word_of(w):
    # reduced word for w
    w = list(w); word = []
    while True:
        for k in range(2):
            if w[k] > w[k + 1]:
                w[k], w[k + 1] = w[k + 1], w[k]; word.append(k); break
        else:
            break
    return list(reversed(word))

def mul(x, y):
    out = [F(0)] * 6
    for j, c in enumerate(y):
        if c == 0:
            continue
        z = list(x)
        for k in word_of(PERMS[j]):
            z = rmul_gen(z, k)
        out = [o + c * zz for o, zz in zip(out, z)]
    return out

def add(*xs):
    return [sum(t) for t in zip(*xs)]

def sc(c, x):
    return [c * t for t in x]

one = basis((0, 1, 2)); s0 = basis(S[0]); s1 = basis(S[1])
J2 = mul(mul(mul(s1, s0), s0), s1)

def rank(rows):
    m = [list(r) for r in rows]; r = 0; ncol = len(m[0]) if m else 0
    for c in range(ncol):
        piv = next((i for i in range(r, len(m)) if m[i][c] != 0), None)
        if piv is None:
            continue
        m[r], m[piv] = m[piv], m[r]
        for i in range(len(m)):
            if i != r and m[i][c] != 0:
                f = m[i][c] / m[r][c]
                m[i] = [a - f * b for a, b in zip(m[i], m[r])]
        r += 1
    return r

def nullspace(rows, n):
    # solve rows * v = 0, return basis of v
    m = [list(r) for r in rows]; pivcols = []; r = 0
    for c in range(n):
        piv = next((i for i in range(r, len(m)) if m[i][c] != 0), None)
        if piv is None:
            continue
        m[r], m[piv] = m[piv], m[r]
        m[r] = [a / m[r][c] for a in m[r]]
        for i in range(len(m)):
            if i != r and m[i][c] != 0:
                f = m[i][c]; m[i] = [a - f * b for a, b in zip(m[i], m[r])]
        pivcols.append(c); r += 1
    free = [c for c in range(n) if c not in pivcols]
    out = []
    for fc in free:
        v = [F(0)] * n; v[fc] = F(1)
        for i, pc in enumerate(pivcols):
            v[pc] = -m[i][fc]
        out.append(v)
    return out

res = {}
# centraliser of s0: x with x s0 - s0 x = 0
cols = []
for i in range(6):
    e = basis(PERMS[i]); cols.append(add(mul(e, s0), sc(-1, mul(s0, e))))
A = [[cols[j][i] for j in range(6)] for i in range(6)]
cent = nullspace(A, 6)
res["centraliser_dim"] = len(cent)
span4 = [one, s0, J2, mul(s0, J2)]
res["span_1_s0_J2_s0J2_rank"] = rank(span4)
res["centraliser_equals_span"] = rank(cent + span4) == len(cent) == rank(span4)
res["J2_commutes_s0"] = mul(J2, s0) == mul(s0, J2)
# classical image: coefficients of T_w do not depend on q in this basis for 1,s0; for J2 need symbolic.
# Use the fact cl(T_w) = w and cl(J2) = 1 (J2 = 1 + h(...)); a + b s0 + c J2 + d s0 J2 has cl = (a+c) + (b+d) s0.
# So classically vanishing <=> a = -c, b = -d <=> element = (c + d s0)(J2 - 1).
res["classical_vanishing_part"] = "(c + d s0)(J2 - 1), by cl(J2) = 1 (Lean jucysMurphy_two)"

# Yukawa: e_L = Pi_L/[2], e_R = Pi_R/[2]
br2 = q + qi
PiL = add(s0, sc(qi, one)); PiR = add(sc(q, one), sc(-1, s0))
eL = sc(1 / br2, PiL); eR = sc(1 / br2, PiR)
res["eL_plus_eR_is_1"] = add(eL, eR) == one
res["eL_idempotent"] = mul(eL, eL) == eL
res["eL_eR_zero"] = mul(eL, eR) == [F(0)] * 6
X = s1
for _ in range(7):
    X = mul(X, s1)
odd_LR = mul(mul(eL, X), eR); odd_RL = mul(mul(eR, X), eL)
Y3 = mul(mul(PiL, X), PiR)
res["Y3_eq_br2sq_times_eLXeR"] = Y3 == sc(br2 * br2, odd_LR)
res["mirror_eRXeL_nonzero"] = any(t != 0 for t in odd_RL)
res["eLXeR_nonzero"] = any(t != 0 for t in odd_LR)
print(json.dumps(res, indent=1))
json.dump(res, open(__file__.replace("derivation_probe.py", "derivation_results.json"), "w"), indent=1)
