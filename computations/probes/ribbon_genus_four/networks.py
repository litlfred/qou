"""Connected sets of eight zigzags with intersection determinant 1 and a positive form. Exact integers.
Arrows a->b on five letters; a->b meets b->c (sign +1) and c->a (sign -1), checked against the surface
by zigzag_letters.py up to signs; signs of the surface are taken from there."""
import os, sys, io, contextlib
from fractions import Fraction
from itertools import combinations, product
from collections import Counter
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
with contextlib.redirect_stdout(io.StringIO()):
    import zigzag_letters as z
n, lab = z.n, z.lab
I = [[z.pair(z.F[i], z.F[j]) for j in range(n)] for i in range(n)]
assert {abs(a) for r in I for a in r} == {0, 1}


def det(M):
    M = [[Fraction(a) for a in r] for r in M]; d = Fraction(1); m = len(M)
    for c in range(m):
        p = next((r for r in range(c, m) if M[r][c]), None)
        if p is None: return 0
        if p != c: M[c], M[p] = M[p], M[c]; d = -d
        d *= M[c][c]
        for r in range(c+1, m):
            f = M[r][c]/M[c][c]
            if f: M[r] = [a-f*b for a, b in zip(M[r], M[c])]
    return int(d)


def positive_det(M):
    """determinant if positive definite, else None (elimination without row exchange)"""
    M = [[Fraction(a) for a in r] for r in M]; d = Fraction(1); m = len(M)
    for c in range(m):
        if M[c][c] <= 0: return None
        d *= M[c][c]
        for r in range(c+1, m):
            f = M[r][c]/M[c][c]
            if f: M[r] = [a-f*b for a, b in zip(M[r], M[c])]
    return int(d)


def types(adj):
    """all determinants of positive forms with 2 on the diagonal and +-1 for each meeting"""
    m = len(adj); seen, tree, todo = {0}, [], [0]
    while todo:
        x = todo.pop()
        for y in adj[x]:
            if y not in seen: seen.add(y); tree.append((x, y)); todo.append(y)
    if len(seen) < m: return None
    E = [(a, b) for a in range(m) for b in adj[a] if a < b]
    rest = [e for e in E if e not in tree and e[::-1] not in tree]
    out = set()
    if len(rest) > 10: return out | {"many"}
    for s in product((1, -1), repeat=len(rest)):
        M = [[2*int(a == b) for b in range(m)] for a in range(m)]
        for (a, b), v in list(zip(tree, [-1]*len(tree)))+list(zip(rest, s)):
            M[a][b] = M[b][a] = v
        d = positive_det(M)
        if d: out.add(d)
    return out


name = {9: "A8", 4: "D8", 1: "E8"}
if __name__ == "__main__":
    perm = z.perm; seen = set(); tab = Counter(); full = Counter(); literal = Counter()
    rep0 = {}
    for s in combinations(range(n), 8):
        if s in seen: continue
        orb = {tuple(sorted(p[i] for i in s)) for p in perm}; seen |= orb
        adj = [[b for b in range(8) if I[s[a]][s[b]]] for a in range(8)]
        t = types(adj)
        if t is None: continue
        d = det([[I[a][b] for b in s] for a in s]); e = sum(map(len, adj))//2
        full[(d, )] += len(orb)
        if d == 1 and positive_det([[2 if a == b else -int(b in adj[a]) for b in range(8)] for a in range(8)]):
            literal[e] += len(orb)        # rule of section 1 word for word: -1 for EACH meeting
        if d == 1 and t:
            k = (e, "+".join(sorted(name.get(x, str(x)) for x in t))); tab[k] += len(orb); rep0.setdefault(k, []).append([lab[i] for i in s])
    print("connected sets of eight by determinant of the intersection form:", sorted(full.items()))
    print("determinant 1 and positive with -1 for each meeting, by number of meetings:", dict(literal))
    for k, v in sorted(tab.items()):
        print("meetings", k[0], "type", k[1], "sets", v, "orbits", len(rep0[k]))
    # resistance of trees with unit resistors: sum over pairs
    def wiener(ed):
        D = [[0 if a == b else 99 for b in range(8)] for a in range(8)]
        for a, b in ed: D[a][b] = D[b][a] = 1
        for k in range(8):
            for a in range(8):
                for b in range(8): D[a][b] = min(D[a][b], D[a][k]+D[k][b])
        return sum(map(sum, D))//2
    print("sum of resistances: A8", wiener([(i, i+1) for i in range(7)]), "E8",
          wiener([(i, i+1) for i in range(6)]+[(4, 7)]), "star", wiener([(0, i) for i in range(1, 8)]))
    # the 20 curves as 20 pairs +-root of the lattice E8
    ed = [(i, i+1) for i in range(6)]+[(4, 7)]
    want = [[int((a, b) in ed or (b, a) in ed) for b in range(8)] for a in range(8)]

    def grow(ch):
        if len(ch) == 8: return ch
        for c in range(n):
            if c not in ch and all(abs(I[c][ch[a]]) == want[len(ch)][a] for a in range(len(ch))):
                r = grow(ch+[c])
                if r: return r
    B = grow([])
    ip = lambda x, y: sum(x[a]*y[b]*(2*int(a == b)-want[a][b]) for a in range(8) for b in range(8))
    unit = [tuple(int(a == b) for b in range(8)) for a in range(8)]
    roots, todo = set(unit), list(unit)
    while todo:
        x = todo.pop()
        for u in unit:
            c = ip(x, u); y = tuple(a-c*b for a, b in zip(x, u))
            if y not in roots: roots.add(y); todo.append(y)
    fits = [[x for x in roots if all((ip(x, unit[a])-I[c][B[a]]) % 2 == 0 for a in range(8))] for c in range(n)]
    print("roots", len(roots), "roots that belong to each curve", sorted({len(f) for f in fits}))
    R = [f[0] for f in fits]
    print("meeting = inner product +-1, not meeting = 0:",
          all(abs(ip(R[a], R[b])) == abs(I[a][b]) for a in range(n) for b in range(n) if a != b))
    print("sets with determinant 1:", full[(1,)], "; of these with a positive form:", sum(tab.values()))
