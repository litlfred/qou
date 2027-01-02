"""Controls: arrows a->b on N letters; two meet if one starts where the other ends (and they are not reverse)."""
from itertools import permutations, product
from collections import Counter
def meets(x, y):
    return x != y and (x[1], x[0]) != y and (x[1] == y[0] or x[0] == y[1])
def graph(N, keep=lambda a: True):
    A = [(a, b) for a in range(N) for b in range(N) if a != b and keep((a, b))]
    return A, {x: [y for y in A if meets(x, y)] for x in A}
def longest(A, adj):
    L = [(x,) for x in A]; k = 1 if A else 0; last = L
    while True:
        new = [c+(y,) for c in last for y in adj[c[-1]] if y not in c and not any(meets(y, z) for z in c[:-1])]
        if not new: return k, {min(c, c[::-1]) for c in last}
        last = new; k += 1
def orbits(cs, N, blocks):
    G = [s for s in permutations(range(N)) if all({s[i] for i in b} == set(b) for b in blocks)]
    return len({min(min(d, d[::-1]) for s in G for d in [tuple((s[a], s[b]) for a, b in c)]) for c in cs}), len(G)
if __name__ == "__main__":
    A, adj = graph(5); k, cs = longest(A, adj); print("all arrows, 5 letters: longest", k, "chains", len(cs))
    for blocks in ([[0, 1], [2, 3, 4]], [[0], [1, 2, 3, 4]], [[0], [1], [2, 3, 4]], [[0], [1, 2], [3, 4]]):
        bl = {i: j for j, b in enumerate(blocks) for i in b}
        A, adj = graph(5, lambda x: bl[x[0]] != bl[x[1]]); k2, c2 = longest(A, adj)
        kd = {}
        for c in cs:
            kd.setdefault(tuple(sorted(Counter(tuple(sorted((bl[a], bl[b]))) for a, b in c).items())), []).append(c)
        one = [(t, len(v)) for t, v in kd.items() if orbits(v, 5, blocks)[0] == 1]
        print("split", [len(b) for b in blocks], "mixed arrows", len(A), "longest mixed chain", k2, "how many", len(c2),
              "orbits", orbits(c2, 5, blocks), "| kinds", len(kd), "with one orbit:", one)
    print("one of the 2+3 chains:", sorted(longest(*graph(5, lambda x: (x[0] < 2) != (x[1] < 2)))[1])[0])
    # charges in thirds: V = (3, 0), W = (-1, -1, -1), sum zero; an arrow a->b carries the difference
    Y = [3, 3, -2, -2, -2]                       # the charge that is equal on V and on W, sum zero
    Q = [3, 0, -1, -1, -1]
    mix = longest(*graph(5, lambda x: (x[0] < 2) != (x[1] < 2)))[1]
    for name, q in (("equal on V and on W", Y), ("electric", Q)):
        A, adj = graph(5, lambda x: q[x[0]] != q[x[1]]); k, c = longest(A, adj)
        print("charge", name, ": charged arrows", len(A), "longest", k, "how many", len(c), "same as the mixed chains:", c == mix)
        A, adj = graph(5, lambda x: q[x[0]] == q[x[1]]); k, c = longest(A, adj)
        print("   neutral arrows", len(A), "longest", k, "how many", len(c))
    for d, f in ((1, 1), (1, 2), (2, 2), (1, 3), (2, 3), (1, 4), (3, 3), (2, 4)):
        A, adj = graph(d+f, lambda x: (x[0] < d) != (x[1] < d)); k, c = longest(A, adj)
        print("general split", d, f, "mixed longest", k, "how many", len(c), "orbits", orbits(c, d+f, [list(range(d)), list(range(d, d+f))]))
    for N in (2, 3, 4, 5):
        k, c = longest(*graph(N)); print("all arrows N", N, "longest", k, "how many", len(c))
