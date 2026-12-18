"""Backups B (Kauffman state graph) and C (TL diagram graph) vs A, gamma gamma in electrical TL_3.
Exact integer arithmetic only. Preregistration: docs/audits/2026-12-12-braid-word-network-backups-prereg.md"""
from itertools import product

# electrical TL_3: basis 1,e1,e2,e12,e21 ; e_i^2=0, e1e2e1=e1, e2e1e2=e2
B = ["1", "e1", "e2", "e12", "e21"]
def mul_basis(a, b):
    if a == "1": return b
    if b == "1": return a
    def word(x): return {"e1": "1", "e2": "2", "e12": "12", "e21": "21"}[x]
    s = word(a) + word(b)
    # reduce: repeated letter -> 0 ; 121->1 ; 212->2
    while True:
        if any(s[i] == s[i+1] for i in range(len(s)-1)): return None
        if "121" in s: s = s.replace("121", "1", 1); continue
        if "212" in s: s = s.replace("212", "2", 1); continue
        break
    return {"1": "e1", "2": "e2", "12": "e12", "21": "e21"}[s]

LET = [(1, +1), (2, -1), (1, +1), (2, -1)]  # sigma0, sigma1^-1, sigma0, sigma1^-1

def prod_state(S):
    cur, sign = "1", 1
    for j in S:
        cur = mul_basis(cur, {1: "e1", 2: "e2"}[LET[j][0]])
        if cur is None: return None, 0
        sign *= LET[j][1]
    return cur, sign

def comps_b1(V, E):
    p = {v: v for v in V}
    def f(x):
        while p[x] != x: p[x] = p[p[x]]; x = p[x]
        return x
    for a, b in E: p[f(a)] = f(b)
    pi0 = len({f(v) for v in V}); return pi0, len(E) - len(V) + pi0

def row(name, k, V, E):
    pi0, b1 = comps_b1(V, E); print(f"{name} k={k} V={len(V)} E={len(E)} pi0={pi0} b1={b1}")

for k in range(5):
    # A: edges (0,1,+),(1,2,-),(0,1,+),(1,2,-), conductance +-t, nonzero iff k>=1
    E = [("n0", "n1", 0), ("n1", "n2", 1), ("n0", "n1", 2), ("n1", "n2", 3)] if k >= 1 else []
    # parallel edges must stay distinct: use edge ids for b1
    V = ["n0", "n1", "n2"]
    p = {v: v for v in V}
    def f(x):
        while p[x] != x: x = p[x]
        return x
    for a, b, _ in E: p[f(a)] = f(b)
    pi0 = len({f(v) for v in V}); print(f"A  k={k} V=3 E={len(E)} pi0={pi0} b1={len(E)-3+pi0}")
    states = list(product((0, 1), repeat=4))
    ok1 = [s for s in states if sum(s) <= k]
    ok2 = [s for s in ok1 if prod_state([j for j in range(4) if s[j]])[0] is not None]
    for nm, ok in (("B1", ok1), ("B2", ok2)):
        S = set(ok)
        E = [(s, tuple(1-s[i] if i == j else s[i] for i in range(4))) for s in ok for j in range(4) if s[j] == 0 and tuple(1-s[i] if i == j else s[i] for i in range(4)) in S]
        row(nm, k, ok, E)
    # C: coefficients of the word in basis, mod t^(k+1) (exact ints: coefficient of t^m)
    coef = {}
    for s in states:
        S = [j for j in range(4) if s[j]]
        d, sg = prod_state(S)
        if d is None: continue
        coef.setdefault(d, {}).setdefault(len(S), 0)
        coef[d][len(S)] += sg
    V = [d for d in B if any(c != 0 and m <= k for m, c in coef.get(d, {}).items())]
    E = {tuple(sorted((d, mul_basis(d, e)))) for d in V for e in ("e1", "e2") if mul_basis(d, e) in V}
    row("C ", k, V, list(E))
