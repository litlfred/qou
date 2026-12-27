#!/usr/bin/env python3
"""Test B: three strands of colours a, b, c summed over their orders. Exact rational arithmetic, s = q^(1/2)."""
import itertools

from flint import fmpq, fmpq_mat

WORDS = {"V3": [1, -2] * 3, "V2": [1, -2] * 2, "e": [1, 2, 1], "mu": [1] * 4 + [-2],
         "tauW": [1, 1, -2, 1, -2], "tauT": [1] * 6 + [-2], "1": []}
POINTS = [fmpq(1), fmpq(11, 10), fmpq(3, 2)]


def qi(n, q):
    return sum((q ** (n - 1 - 2 * k) for k in range(n)), fmpq(0))


def crossing(A, B, i, j, s):
    """V_A (x) V_B -> V_B (x) V_A on e_i (x) e_j, as {(j', i'): coefficient}."""
    q, out = s * s, {}
    h = q - 1 / q
    for n in range(min(i, B - 1 - j) + 1):
        c = q ** (n * (n - 1) // 2) * h**n
        for k in range(n):
            c *= qi(A - i + k, q) * qi(j + 1 + k, q) / qi(k + 1, q)
        out[j + n, i - n] = c * s ** ((A - 1 - 2 * (i - n)) * (B - 1 - 2 * (j + n)))
    return out


def channels(col, s):
    orders, top, tr = sorted(set(itertools.permutations(col))), sum(col) - 3, []
    for total in range(top // 2 + 1):
        B = [(o, t) for o in orders for t in itertools.product(*map(range, o)) if sum(t) == total]
        ix, d, g = {x: n for n, x in enumerate(B)}, len(B), {}
        for p in (1, 2):
            M = fmpq_mat(d, d)
            for (o, t), n in ix.items():
                for (x, y), c in crossing(o[p - 1], o[p], t[p - 1], t[p], s).items():
                    o2, t2 = list(o), list(t)
                    o2[p - 1], o2[p], t2[p - 1], t2[p] = o[p], o[p - 1], x, y
                    M[ix[tuple(o2), tuple(t2)], n] = c
            g[p], g[-p] = M, M.inv()
        assert g[1] * g[2] * g[1] == g[2] * g[1] * g[2]
        row = {}
        for name, w in WORDS.items():
            P = fmpq_mat(d, d, [int(a == b) for a in range(d) for b in range(d)])
            for x in w:
                P = P * g[x]
            row[name] = sum((P[k, k] for k in range(d)), fmpq(0))
        tr.append(row)
    return {top - 2 * t + 1: {w: tr[t][w] - (tr[t - 1][w] if t else 0) for w in WORDS} for t in range(len(tr))}


for col in itertools.combinations_with_replacement(range(2, 6), 3):
    res = [channels(col, s) for s in POINTS]
    print(f"colours {col}")
    for J in res[0]:
        v = [r[J]["V3"] for r in res]
        const = len(set(v)) == 1
        blind = [w for w in ("V2", "e", "mu", "tauW", "tauT") if any(r[J][w] != 0 for r in res)]
        ok = const and not blind and v[0] in (6, 12)
        print(f"  J={J:2d} dimension {str(res[0][J]['1']):>3} V3 {'= ' + str(v[0]) if const else 'depends on q'}"
              f"; nonzero on {blind or 'none'}{'   PASS' if ok else ''}")
