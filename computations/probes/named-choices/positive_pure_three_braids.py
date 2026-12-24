"""Shortest positive pure 3-braids with non-split closure (SnapPy). Dec 5 2026, qou-nt04.

Prints, for each pairwise-linking type, the first positive word found.
Expected: (0,1,1) at length 4 = s0^2 s1^2 (3-chain); (1,1,1) at length 6 =
the full twist (T(3,3)). No (0,0,0) word: positive + pairwise lk 0 => split.
"""
import itertools
import snappy

def perm(w):
    p = [0, 1, 2]
    for s in w:
        i = s - 1
        p[i], p[i + 1] = p[i + 1], p[i]
    return p

seen = {}
for n in range(2, 7):
    for w in itertools.product([1, 2], repeat=n):
        if perm(w) != [0, 1, 2]:
            continue
        L = snappy.Link(braid_closure=list(w))
        M = L.linking_matrix()
        lk = tuple(sorted(abs(M[i][j]) for i, j in [(0, 1), (0, 2), (1, 2)]))
        if lk.count(0) >= 2:
            continue  # some component unlinked from both others: split
        seen.setdefault(lk, (n, w))
for lk, (n, w) in sorted(seen.items(), key=lambda x: x[1][0]):
    print(f"pairwise lk {lk}: length {n}, word {w}")
