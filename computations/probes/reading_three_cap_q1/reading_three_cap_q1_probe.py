#!/usr/bin/env python3
"""reading_three_cap_q1_probe.py — at q = 1, which routings reach the reading-3 cap n - log2(n+1) (bean qou-brng).
Enumerates every cycle type of S_n, n <= 15; checks the trace identity, reading 3 at the top level, the max merge count
(= n - ceil(log2(n+1)), PR 9590) and which cycle types make every non-trivial two-row character vanish (cap attained).
Result: only n = 3, 7, 15, by cycle types (2,1), (4,2,1), (8,4,2,1). Pure combinatorics; nothing fitted."""
# q = 1: two-row character of a permutation with cycle lengths ls:
# psi_k = coeff of t^k in prod (1 + t^l)  (k-subsets fixed),  chi_(n-k,k) = psi_k - psi_{k-1}.
# trace identity: sum_k (n-2k+1) chi_(n-k,k) = 2^c. Reading 3 top level: chi >= 0 for k <= n/2.
import itertools, math
from sympy.utilities.iterables import partitions
def psi(ls, n):
    p = [1] + [0]*n
    for l in ls:
        p = [p[k] + (p[k-l] if k >= l else 0) for k in range(n+1)]
    return p
for n in range(3, 16):
    best = None; hits = []
    for part in partitions(n):
        ls = [l for l, m in part.items() for _ in range(m)]
        p = psi(ls, n)
        chi = [p[k] - (p[k-1] if k else 0) for k in range(n//2 + 1)]
        assert sum((n-2*k+1)*chi[k] for k in range(n//2+1)) == 2**len(ls)
        if all(c >= 0 for c in chi):
            m = n - len(ls)
            if best is None or m > best: best = m
            if all(c == 0 for c in chi[1:]): hits.append(sorted(ls, reverse=True))
    print(n, 'max merges', best, 'bound n-ceil(log2(n+1))', n - math.ceil(math.log2(n+1)), 'cap attained by', hits)
