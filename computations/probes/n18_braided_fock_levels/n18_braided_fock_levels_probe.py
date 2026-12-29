"""N18 slot clause: braided exclusion (exterior) algebra of the levels of a U_q(sl2) module.

Preregistered in PREREGISTRATION.md (same folder). Exact rationals at q = 2 and q = 3.
Lambda_sigma(V_l) = T(V)/<S^2_sigma V>, with S^2_sigma = sum of the components V_{2l-2j},
j even, of V_l (x) V_l. Output: graded dimensions and K-graded characters, compared with the
joint factor prod_m (1 + x K_m) of MathlibExt/SlotFockTrace.lean.
"""
from fractions import Fraction as Fr
from itertools import product
import json, sys, os

def qint(n, q):
    return sum((q ** (n - 1 - 2 * i) for i in range(n)), Fr(0)) if n > 0 else Fr(0)

def module(l, q):
    n = l + 1
    E = [[Fr(0)] * n for _ in range(n)]; F = [[Fr(0)] * n for _ in range(n)]
    Kd = [q ** (l - 2 * i) for i in range(n)]
    for i in range(n):
        if i + 1 < n: F[i + 1][i] = qint(i + 1, q)          # F v_i = [i+1] v_{i+1}
        if i - 1 >= 0: E[i - 1][i] = qint(l - i + 1, q)     # E v_i = [l-i+1] v_{i-1}
    return E, F, Kd

def apply2(op1, op2, vec, n):
    """(op1 (x) op2) on a vector in V(x)V given as dict (a,b)->coef; ops are matrices or diag lists."""
    out = {}
    for (a, b), c in vec.items():
        col1 = [(r, op1[r][a]) for r in range(n) if op1[r][a] != 0] if isinstance(op1[0], list) else [(a, op1[a])]
        col2 = [(r, op2[r][b]) for r in range(n) if op2[r][b] != 0] if isinstance(op2[0], list) else [(b, op2[b])]
        for r1, c1 in col1:
            for r2, c2 in col2:
                out[(r1, r2)] = out.get((r1, r2), 0) + c * c1 * c2
    return {k: v for k, v in out.items() if v != 0}

def add(u, v):
    w = dict(u)
    for k, c in v.items(): w[k] = w.get(k, 0) + c
    return {k: c for k, c in w.items() if c != 0}

def nullspace(rows, ncols):
    """Basis of {x : M x = 0} for M given as list of dict col->coef rows."""
    piv = {}
    for r in rows:
        r = dict(r)
        for p, pr in piv.items():
            if p in r:
                c = r[p]; r = add(r, {k: -c * v for k, v in pr.items()})
        if not r: continue
        p = min(r); c = r[p]; r = {k: v / c for k, v in r.items()}
        for p2 in list(piv):
            if p in piv[p2]:
                c2 = piv[p2][p]; piv[p2] = add(piv[p2], {k: -c2 * v for k, v in r.items()})
        piv[p] = r
    free = [j for j in range(ncols) if j not in piv]
    basis = []
    for f in free:
        v = {f: Fr(1)}
        for p, pr in piv.items():
            if f in pr: v[p] = -pr[f]
        basis.append(v)
    return basis

def S2_sigma(l, q):
    n = l + 1; E, F, Kd = module(l, q)
    Kinv = [1 / k for k in Kd]; I = [Fr(1)] * n
    pairs = [(a, b) for a in range(n) for b in range(n)]
    idx = {p: i for i, p in enumerate(pairs)}
    comps = {}
    for j in range(n):          # highest weight 2l-2j: weight space a+b = j
        ws = [(a, j - a) for a in range(n) if 0 <= j - a < n]
        rows = {}
        for (a, b) in ws:
            img = add(apply2(E, Kd, {(a, b): Fr(1)}, n), apply2(I, E, {(a, b): Fr(1)}, n))
            for k, c in img.items(): rows.setdefault(k, {})[ws.index((a, b))] = c
        hw = nullspace(list(rows.values()), len(ws))
        assert len(hw) == 1, (l, j, len(hw))
        v = {ws[i]: c for i, c in hw[0].items()}
        span = []
        while v:
            span.append(v)
            v = add(apply2(F, I, v, n), apply2(Kinv, F, v, n))
        assert len(span) == 2 * l - 2 * j + 1
        comps[j] = span
    S = [v for j, sp in comps.items() if j % 2 == 0 for v in sp]
    return S, comps

def rank_and_quotient_weights(l, q, k, S):
    """dim and K-weight multiset of Lambda^k = T^k / sum_a V^a (x) S (x) V^(k-2-a)."""
    n = l + 1
    words = list(product(range(n), repeat=k))
    piv = {}
    def reduce_insert(r):
        for p, pr in piv.items():
            if p in r:
                c = r[p]; r = add(r, {kk: -c * vv for kk, vv in pr.items()})
        if r:
            p = min(r); c = r[p]; piv[p] = {kk: vv / c for kk, vv in r.items()}
    for a in range(k - 1):
        for pre in product(range(n), repeat=a):
            for post in product(range(n), repeat=k - 2 - a):
                for s in S:
                    r = {pre + (x, y) + post: c for (x, y), c in s.items()}
                    reduce_insert(r)
    # relations are weight-homogeneous, so the quotient weights = all weights minus pivot weights
    wt = lambda w: sum(l - 2 * i for i in w)
    from collections import Counter
    allw = Counter(wt(w) for w in words); relw = Counter(wt(p) for p in piv)
    qw = allw - relw
    return len(words) - len(piv), dict(sorted(qw.items()))

def run(q):
    res = {}
    for l in range(5):
        S, comps = S2_sigma(l, q)
        dims, chars = [1], [{l * 0: 1}]
        for k in range(1, min(l + 1, 5) + 1):
            if k == 1:
                d, w = l + 1, {l - 2 * i: 1 for i in range(l + 1)}
            else:
                d, w = rank_and_quotient_weights(l, q, k, S)
            dims.append(d); chars.append(w)
        # classical: subsets of levels; weight of a k-subset = sum of level weights
        from itertools import combinations
        from collections import Counter
        classical = [dict(sorted(Counter(sum(l - 2 * i for i in c) for c in combinations(range(l + 1), k)).items()))
                     for k in range(len(dims))]
        res[l] = {"dims": dims, "classical_dims": [sum(c.values()) for c in classical],
                  "K_weights": [{str(a): b for a, b in c.items()} for c in chars],
                  "classical_K_weights": [{str(a): b for a, b in c.items()} for c in classical],
                  "character_equals_joint_factor": all(chars[k] == classical[k] for k in range(len(dims)))}
    return res

if __name__ == "__main__":
    out = {"q=2": run(Fr(2)), "q=3": run(Fr(3))}
    here = os.path.dirname(os.path.abspath(__file__))
    with open(os.path.join(here, "n18-braided-fock-levels.raw.json"), "w") as f:
        json.dump(out, f, indent=1, sort_keys=True)
    for qk, r in out.items():
        for l, d in r.items():
            print(qk, "l =", l, "dims", d["dims"], "classical", d["classical_dims"], "char==joint", d["character_equals_joint_factor"])
