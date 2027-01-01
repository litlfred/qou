#!/usr/bin/env python3
"""Column removal at colour 3, exact rationals at q = 3/2: an independent seminormal model of H_9(q), cut by three
symmetrisers, against the two-row channels used by strand_binding_cost_probe.py. Run after the probe."""
import sys
from pathlib import Path

from flint import arb, fmpq, fmpq_mat

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import strand_binding_cost_probe as P  # noqa: E402

J, N = 3, 9
qv = fmpq(3, 2)
br = lambda m: (qv ** m - qv ** -m) / (qv - 1 / qv)


def model(mu):
    tabs = []

    def rec(t, sh):
        if len(t) == N:
            tabs.append(tuple(t))
            return
        for r in range(len(mu)):
            if sh[r] < mu[r] and (r == 0 or sh[r] < sh[r - 1]):
                rec(t + [(r, sh[r])], sh[:r] + [sh[r] + 1] + sh[r + 1:])
    rec([], [0] * len(mu))
    idx = {t: i for i, t in enumerate(tabs)}
    n = len(tabs)
    one = fmpq_mat(n, n, [fmpq(int(a == b)) for a in range(n) for b in range(n)])
    gens = []
    for i in range(N - 1):
        M = fmpq_mat(n, n)
        for t, c in idx.items():
            (r1, c1), (r2, c2) = t[i], t[i + 1]
            d = (c2 - r2) - (c1 - r1)
            M[c, c] = qv ** d / br(d)
            t2 = t[:i] + (t[i + 1], t[i]) + t[i + 2:]
            if t2 in idx:
                M[idx[t2], c] = br(d + 1) / br(d)
        gens.append(M)
    for M in gens:
        assert (M - qv * one) * (M + (1 / qv) * one) == fmpq_mat(n, n)
    for a in range(N - 2):
        assert gens[a] * gens[a + 1] * gens[a] == gens[a + 1] * gens[a] * gens[a + 1]
    # image of the product of the three cable symmetrisers: (g + 1/q)-type products; use the common eigenspace
    rows = []
    for i in range(N - 1):
        if (i + 1) % J:
            A = gens[i] - qv * one
            rows += [[A[r, c] for c in range(n)] for r in range(n)]
    R, rk = fmpq_mat(len(rows), n, [v for r in rows for v in r]).rref()
    piv, free = [], []
    r = 0
    for c in range(n):
        if r < rk and R[r, c] == 1 and all(R[r, c2] == 0 for c2 in range(c)):
            piv.append(c)
            r += 1
        else:
            free.append(c)
    d = len(free)
    B = fmpq_mat(n, max(d, 1))
    for b, c in enumerate(free):
        B[c, b] = fmpq(1)
        for a, pc in enumerate(piv):
            B[pc, b] = -R[a, c]
    out = []
    for s in (0, 1):
        X = B
        word = [s * J + (J - 1 - a) + b for a in range(J) for b in range(J)]
        for g in reversed(word):
            X = gens[g] * X
        C = fmpq_mat(d, d, [X[free[a], b] for a in range(d) for b in range(d)])
        assert B * C == X
        out.append(C)
    return n, d, out


def main():
    P.E.set_q("1.5")
    words = {"G": P.CORE, "E": P.WORDS["E"], "mix": [P.S(0), P.S(0), P.I(1), P.S(0), P.I(1)]}
    bad, count = arb(0), 0
    for mu in ((3, 3, 3), (4, 3, 2), (4, 4, 1), (5, 2, 2), (5, 3, 1), (6, 2, 1), (7, 1, 1), (5, 4), (6, 3)):
        n, d, B = model(mu)
        inv = [b.inv() for b in B]
        for nm, w in words.items():
            X = fmpq_mat(d, d, [fmpq(int(a == b)) for a in range(d) for b in range(d)])
            for g, a, b in w:
                X = X * (B[g] if a else inv[g])
            t = sum((X[i, i] for i in range(d)), fmpq(0))
            dd, tt = P.channels(w, J, 3, arb(1))[tuple(list(mu) + [0] * (3 - len(mu)))]
            assert dd == d, (mu, d, dd)
            dev = abs(tt - arb(int(t.p)) / int(t.q)).upper()
            bad = dev if dev > bad else bad
            count += 1
        print(mu, "dim", n, "cut", d, flush=True)
    assert bad < arb("1e-50")
    print("colour 3:", count, "traces, max abs dev", bad.str(5, radius=False))


if __name__ == "__main__":
    main()
