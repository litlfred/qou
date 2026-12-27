"""N18 slot clause, Verma case (addendum of PREREGISTRATION.md, same folder).

Lambda_sigma(M(-1)) = T(M)/<S^2_sigma>, graded by degree k and depth d = sum of level indices,
exact in every piece of depth <= N. Exact rationals at q = 2 and q = 3.
"""
from fractions import Fraction as Fr
from itertools import product, combinations
from collections import Counter
import json, os
from n18_braided_fock_levels_probe import qint, add, nullspace

LAM = -1
N = 12

def qi(n, q):  # quantum integer for any integer n
    return qint(n, q) if n >= 0 else -qint(-n, q)

def E1(i, q):  # E v_i = [LAM - i + 1] v_{i-1}
    return qi(LAM - i + 1, q)

def F1(i, q):  # F v_i = [i+1] v_{i+1}
    return qint(i + 1, q)

def K1(i, q):
    return q ** (LAM - 2 * i)

def DeltaE(vec, q):
    out = {}
    for (a, b), c in vec.items():
        if a >= 1: out[(a - 1, b)] = out.get((a - 1, b), 0) + c * E1(a, q) * K1(b, q)
        if b >= 1: out[(a, b - 1)] = out.get((a, b - 1), 0) + c * E1(b, q)
    return {k: v for k, v in out.items() if v != 0}

def DeltaF(vec, q):
    out = {}
    for (a, b), c in vec.items():
        out[(a + 1, b)] = out.get((a + 1, b), 0) + c * F1(a, q)
        out[(a, b + 1)] = out.get((a, b + 1), 0) + c / K1(a, q) * F1(b, q)
    return {k: v for k, v in out.items() if v != 0}

def S2(q):
    S = []
    for j in range(N + 1):
        ws = [(a, j - a) for a in range(j + 1)]
        rows = {}
        for idx, w in enumerate(ws):
            for k, c in DeltaE({w: Fr(1)}, q).items():
                rows.setdefault(k, {})[idx] = c
        hw = nullspace(list(rows.values()), len(ws))
        assert len(hw) == 1, (j, len(hw))
        v = {ws[i]: c for i, c in hw[0].items()}
        while v and sum(next(iter(v))) <= N:
            if j % 2 == 0: S.append(v)
            v = DeltaF(v, q)
    return S

def dims(q, kmax=4):
    S = S2(q)
    res = {}
    for k in range(2, kmax + 1):
        words = [w for w in product(range(N + 1), repeat=k) if sum(w) <= N]
        piv = {}
        def ins(r):
            for p, pr in piv.items():
                if p in r:
                    c = r[p]; r = add(r, {kk: -c * vv for kk, vv in pr.items()})
            if r:
                p = min(r); c = r[p]; piv[p] = {kk: vv / c for kk, vv in r.items()}
        for a in range(k - 1):
            for pre in product(range(N + 1), repeat=a):
                for post in product(range(N + 1), repeat=k - 2 - a):
                    rest = sum(pre) + sum(post)
                    if rest > N: continue
                    for s in S:
                        if sum(next(iter(s))) + rest > N: continue
                        ins({pre + (x, y) + post: c for (x, y), c in s.items()})
        allc = Counter(sum(w) for w in words); relc = Counter(sum(p) for p in piv)
        braided = [allc[d] - relc[d] for d in range(N + 1)]
        classical = [sum(1 for c in combinations(range(d + 1), k) if sum(c) == d) for d in range(N + 1)]
        res[k] = {"braided_by_depth": braided, "classical_by_depth": classical}
    return res

if __name__ == "__main__":
    out = {"N": N, "q=2": dims(Fr(2)), "q=3": dims(Fr(3))}
    here = os.path.dirname(os.path.abspath(__file__))
    with open(os.path.join(here, "n18-verma-fock.raw.json"), "w") as f:
        json.dump(out, f, indent=1, sort_keys=True)
    for qk in ("q=2", "q=3"):
        for k, r in out[qk].items():
            print(qk, "k =", k, "braided", r["braided_by_depth"])
            print(qk, "k =", k, "classic", r["classical_by_depth"])
