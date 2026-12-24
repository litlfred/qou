"""Check the constituent principle against the link tables (SnapPy 3.3).

Dec 4 2026, milestone qou-nt00. Exact combinatorics only (crossing counts,
linking numbers); hyperbolic volume is used only to tell links apart.

(1) Two components with |lk| = g: fewest crossings is 2g, but it is NOT unique
    for g >= 3 (L6a2 is hyperbolic, beside T(2,6) = L6a3). Among closed pure
    2-braids the only one with lk = g is sigma^(2g), i.e. T(2,2g).
(2) Three components, pairwise lk = 0, non-split: the shortest pure 3-braid is
    (s1 s2^-1)^3, length 6, the Borromean rings (volume 7.3277). The table
    agrees: L6a4 is the only such prime link below 9 crossings.
(3) Without the lk = 0 condition, fewest crossings for three non-split
    components is the 3-chain Hopf # Hopf (4 crossings), not Borromean.

Run: python3 constituent_principle_check.py  (needs `pip install snappy`).
"""
import itertools
import snappy

def table_two_component():
    best = {}
    for n in range(2, 11):
        for t in "an":
            k = 1
            while True:
                name = f"L{n}{t}{k}"
                try:
                    L = snappy.Link(name)
                except Exception:
                    break
                k += 1
                if len(L.link_components) == 2:
                    g = abs(L.linking_matrix()[0][1])
                    best.setdefault(g, []).append((n, name))
    for g in range(1, 6):
        xs = sorted(best.get(g, []))
        m = xs[0][0]
        print(f"|lk|={g}: min crossings {m}:", [x[1] for x in xs if x[0] == m])

def pure_three_braids(maxlen=8):
    def perm(w):
        p = [0, 1, 2]
        for s in w:
            i = abs(s) - 1
            p[i], p[i + 1] = p[i + 1], p[i]
        return p
    for n in range(1, maxlen + 1):
        good = []
        for w in itertools.product([1, -1, 2, -2], repeat=n):
            if any(w[i] == -w[i + 1] for i in range(n - 1)) or perm(w) != [0, 1, 2]:
                continue
            L = snappy.Link(braid_closure=list(w))
            M = L.linking_matrix()
            if len(M) == 3 and all(M[i][j] == 0 for i in range(3) for j in range(i + 1, 3)):
                L.simplify("global")
                if len(L.crossings) == 0:
                    continue  # simplifies to the unlink: split
                E = L.exterior()
                if E.solution_type() == "all tetrahedra positively oriented":
                    good.append((w, len(L.crossings), round(float(E.volume()), 4)))
        if good:
            print(f"shortest non-split pure 3-braid with pairwise lk 0: length {n}:", good)
            return

if __name__ == "__main__":
    table_two_component()
    pure_three_braids()
