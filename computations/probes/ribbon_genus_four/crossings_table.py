"""Whole-number checks for docs/audits/2027-01-02-light-counts-crossings.md. No floating point."""
from itertools import permutations, product
from math import factorial, gcd


def two_g(N):
    """twice the genus of the surface with 2g - 2 = N!(1/2 - 1/(N-1) - 1/N)"""
    return 2 + factorial(N-2)*(N*N-5*N+2)//2


def torus_knots(g):
    """(p, m), p < m coprime, (p-1)(m-1) = 2g"""
    return [(a+1, 2*g//a+1) for a in range(1, 2*g+1)
            if (2*g) % a == 0 and a < 2*g//a and gcd(a+1, 2*g//a+1) == 1]


def on_strands(d, tg):
    return tg % (d-1) == 0 and tg//(d-1)+1 > d and gcd(d, tg//(d-1)+1) == 1


def partitions(n, lo=2):
    if n == 0:
        yield ()
    for k in range(lo, n+1):
        for r in partitions(n-k, k):
            yield (k,)+r


# ---- the tiling {5,4} of Bring's surface as a map on S_5 ------------------------------------------
def comp(a, b):  # first a then b
    return tuple(b[a[i]] for i in range(5))


def ordp(a):
    e, n, x = tuple(range(5)), 1, a
    while x != e:
        x, n = comp(x, a), n+1
    return n


def straight_curves():
    """darts = elements of S_5; r turns a dart round its vertex (order 4), e reverses its edge (order 2),
    and r e has order 5 (the pentagons). Straight on: reverse the edge, then turn by two."""
    S5 = list(permutations(range(5)))
    e = idn = tuple(range(5))
    for r in S5:
        if ordp(r) != 4:
            continue
        for e in S5:
            if ordp(e) == 2 and ordp(comp(r, e)) == 5:
                grp, todo = {idn}, [idn]
                while todo:
                    x = todo.pop()
                    for s in (r, e):
                        y = comp(x, s)
                        if y not in grp:
                            grp.add(y)
                            todo.append(y)
                if len(grp) == 120:
                    return S5, r, e
    raise SystemExit("none")


def curve_data():
    # g -> g*s as "first s then g": left cosets; use products on one fixed side
    S5, r, e = straight_curves()
    act = lambda g, s: comp(s, g)
    vertex = {}
    for g in S5:
        x, orb = g, []
        for _ in range(4):
            orb.append(x)
            x = act(x, r)
        vertex[g] = (min(orb), orb.index(min(orb)))
    V = {v for v, _ in vertex.values()}
    step = lambda g: act(act(act(g, e), r), r)
    seen, curves = set(), []
    for g in S5:
        if g in seen:
            continue
        orb, x = [], g
        while x not in orb:
            orb.append(x)
            x = step(x)
        back = [act(y, e) for y in orb]      # the same curve run backwards
        seen |= set(orb) | set(back)
        curves.append(orb)
    # curve through each vertex: a dart of the curve leaves the vertex; the two strands at a vertex
    where = {}
    for i, c in enumerate(curves):
        for g in c:
            where.setdefault(vertex[g][0], []).append(i)
    n = len(curves)
    inter = [[0]*n for _ in range(n)]
    for v, l in where.items():
        assert len(l) == 2
        i, j = l
        inter[i][j] += 1
        if i != j:
            inter[j][i] += 1
    return len(V), curves, inter


def find(inter, adj_target):
    """induced configuration: distinct curves, one point for an edge, none otherwise, no self crossing"""
    n, k = len(inter), len(adj_target)
    good = [i for i in range(n) if inter[i][i] == 0]

    def rec(ch):
        if len(ch) == k:
            return ch
        t = len(ch)
        for c in good:
            if c not in ch and all(inter[c][ch[s]] == adj_target[t][s] for s in range(t)):
                r = rec(ch+[c])
                if r:
                    return r
        return None
    return rec([])


def tree(edges, k=8):
    return [[int((i, j) in edges or (j, i) in edges) for j in range(k)] for i in range(k)]


if __name__ == "__main__":
    for N in range(4, 15):
        tg = two_g(N)
        ok = [p for p in partitions(N) if tg > 0 and all(on_strands(d, tg) for d in set(p))]
        tk = torus_knots(tg//2) if N <= 9 and tg > 0 else None
        print("N", N, "g", tg//2, "data:", ok, "| torus knots of that genus:", tk)
    two = [g for g in range(1, 41) if len(torus_knots(g)) == 2]
    print("genera up to 40 with exactly two torus knots:", two)
    nv, curves, inter = curve_data()
    print("vertices", nv, "straight curves", len(curves), "lengths", sorted({len(c) for c in curves}))
    print("self crossings", sorted({inter[i][i] for i in range(len(curves))}),
          "mutual", sorted({inter[i][j] for i in range(len(curves)) for j in range(i)}),
          "row", sorted(inter[0]))
    A8 = tree({(i, i+1) for i in range(7)})
    E8 = tree({(i, i+1) for i in range(6)} | {(4, 7)})
    print("chain A8:", find(inter, A8))
    print("tree E8:", find(inter, E8))
    for k in range(8, 2, -1):
        f = find(inter, tree({(i, i+1) for i in range(k-1)}, k))
        if f:
            print("longest chain", k)
            break
