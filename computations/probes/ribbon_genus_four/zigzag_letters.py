"""The 20 zigzags of Bring's tiling in letters. Exact, permutations only. For the note on V and W."""
from itertools import permutations, combinations
from collections import Counter
import importlib.util, os
sp = importlib.util.spec_from_file_location("sc", os.path.join(os.path.dirname(os.path.abspath(__file__)), "systole_chain.py"))
sc = importlib.util.module_from_spec(sp); sp.loader.exec_module(sc)
comp, ONE, S5, inv, order = sc.comp, sc.ONE, sc.S5, sc.inv, sc.order
r, e = sc.generators()
rp = [ONE, r, comp(r, r), comp(r, comp(r, r))]
# zigzag: cross an edge, turn by 1, cross, turn by 3, ...; a curve = its set of darts with phase, both directions
def walk(g):
    out = []
    for k in (1, 3)*3:
        out.append(g); g = comp(comp(g, e), rp[k])
    return out, g
curves = {}
for g in S5:
    w, end = walk(g)
    assert end == g
    key = frozenset(min(x, comp(x, e)) for x in w)      # the six edges
    curves.setdefault(key, w)
keys = list(curves); n = len(keys)
idx = {k: i for i, k in enumerate(keys)}
edge = lambda g: min(g, comp(g, e))
perm = [[idx[frozenset(edge(comp(s, x)) for x in k)] for k in keys] for s in S5]
print("zigzags", n)
stab = [[S5[a] for a, p in enumerate(perm) if p[i] == i] for i in range(n)]
# ordered pair: a labelling i -> (a,b) compatible with S5, if the stabiliser fixes two letters one by one
fixl = [[l for l in range(5) if all(s[l] == l for s in st)] for st in stab]
print("letters fixed by every symmetry of a curve:", Counter(map(len, fixl)), "stabiliser sizes", Counter(map(len, stab)))
base = fixl[0]
lab = {}
for a, p in enumerate(perm):
    l = (S5[a][base[0]], S5[a][base[1]])
    assert lab.setdefault(p[0], l) == l
print("curves = ordered pairs of letters:", len(set(lab.values())) == n)
# crossings of two zigzags: crossing numbers from homology, as in the other script
darts = {g: i for i, g in enumerate(S5)}
V = sorted({min(comp(g, x) for x in rp) for g in S5})
def flow(w):
    x = [0]*120
    for g in w:
        x[darts[g]] += 1; x[darts[comp(g, e)]] -= 1
    return x
def pair(x, y):
    t = 0
    for v in V:
        d = [darts[comp(v, p)] for p in rp]
        for i, j in combinations(range(4), 2):
            t += x[d[i]]*y[d[j]]-x[d[j]]*y[d[i]]
    return t//2
F = [flow(curves[k]) for k in keys]
adj = [{j for j in range(n) if pair(F[i], F[j]) != 0} for i in range(n)]
i0 = 0
print("curve", lab[i0], "meets", sorted(lab[j] for j in adj[i0]))
def chains(k, allowed):
    out = set()
    def rec(ch):
        if len(ch) == k:
            out.add(min(tuple(ch), tuple(ch[::-1]))); return
        for c in adj[ch[-1]]:
            if c in allowed and c not in ch and all(c not in adj[d] for d in ch[:-1]):
                rec(ch+[c])
    for i in allowed:
        rec([i])
    return out
kind = ["VV" if max(lab[i]) < 2 else "WW" if min(lab[i]) > 1 else "VW" for i in range(n)]
print("curves of each kind", Counter(kind))
C8 = chains(8, set(range(n)))
can = lambda c, ps: min(min(d, d[::-1]) for p in ps for d in [tuple(p[i] for i in c)])
sub = [p for p, s in zip(perm, S5) if {s[0], s[1]} == {0, 1}]
orb = {}; fam = {}
for c in C8:
    orb.setdefault(can(c, sub), c); fam.setdefault(can(c, perm), []).append(c)
typ = lambda c: (sum(kind[i] == "VV" for i in c), sum(kind[i] == "VW" for i in c), sum(kind[i] == "WW" for i in c))
print("chains of eight", len(C8), "orbits under S2xS3", len(orb))
print("kinds (VV,VW,WW): chains", sorted(Counter(map(typ, C8)).items()))
print("kinds (VV,VW,WW): orbits", sorted(Counter(map(typ, orb)).items()))
for f, cs in sorted(fam.items()):
    und = Counter(tuple(sorted(lab[i])) for i in f)
    print("  family", [lab[i] for i in f], "pairs used twice", sum(v == 2 for v in und.values()),
          "letter counts", sorted(Counter(x for i in f for x in lab[i]).values()), dict(sorted(Counter(map(typ, cs)).items())))
for name, kinds in (("no VV", {"VW", "WW"}), ("no VW", {"VV", "WW"}), ("no WW", {"VV", "VW"}),
                    ("only VW", {"VW"}), ("only WW", {"WW"}), ("only VV", {"VV"})):
    al = {i for i in range(n) if kind[i] in kinds}
    k = 0
    while chains(k+1, al):
        k += 1
    print(name, "curves", len(al), "longest chain", k, "how many", len(chains(k, al)))
# the mirror image: u inverts r and keeps e; g -> g u^-1 reverses the surface and commutes with S5
us = [u for u in S5 if comp(comp(u, r), inv(u)) == inv(r) and comp(comp(u, e), inv(u)) == e]
assert len(us) == 1
mir = lambda g: comp(g, inv(us[0]))
im = [lab[idx[frozenset(edge(mir(x)) for x in k)]] for k in keys]
print("mirror sends a->b to b->a:", all(im[i] == lab[i][::-1] for i in range(n)),
      "| to itself:", all(im[i] == lab[i] for i in range(n)))
