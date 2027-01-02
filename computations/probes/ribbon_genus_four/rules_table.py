"""Whole-number checks for docs/audits/2027-01-02-ribbon-between-the-genus-four-knots.md.

The binary icosahedral group is realised as SL(2, F_5). An element g of a finite subgroup of SU(2) has
eigenvalues z, 1/z, where the order of z is the order of g. The character of the n-dimensional
representation vanishes at g (g not 1, -1) exactly when the order of z^2 divides n.
No floating point number is used.
"""
from itertools import permutations, product
from math import gcd, lcm

P = 5


def mul(x, y):
    a, b, c, d = x
    e, f, g, h = y
    return ((a*e+b*g) % P, (a*f+b*h) % P, (c*e+d*g) % P, (c*f+d*h) % P)


I2 = (1, 0, 0, 1)
ICO = [m for m in product(range(P), repeat=4) if (m[0]*m[3]-m[1]*m[2]) % P == 1]


def inv(x):
    a, b, c, d = x
    return (d, -b % P, -c % P, a)


def order(x):
    n, y = 1, x
    while y != I2:
        y, n = mul(y, x), n+1
    return n


def classes(G):
    left, out = set(G), []
    while left:
        x = left.pop()
        c = {mul(mul(g, x), inv(g)) for g in G}
        left -= c
        out.append(c)
    return out


def smallest_n(orders):
    """least n with vanishing character at every element other than 1 and -1"""
    return lcm(*[k//gcd(k, 2) for k in orders if k > 2])


def span_rank_det(a):
    """determinant of an integer matrix (Bareiss)"""
    a = [r[:] for r in a]
    n, s, prev = len(a), 1, 1
    for k in range(n-1):
        if a[k][k] == 0:
            j = next((j for j in range(k+1, n) if a[j][k]), None)
            if j is None:
                return 0
            a[k], a[j], s = a[j], a[k], -s
        for i in range(k+1, n):
            for j in range(k+1, n):
                a[i][j] = (a[i][j]*a[k][k]-a[i][k]*a[k][j])//prev
        prev = a[k][k]
    return s*a[-1][-1]


def gram(edges, n=8):
    return [[2 if i == j else (-1 if (i, j) in edges or (j, i) in edges else 0)
             for j in range(n)] for i in range(n)]


def coxeter_number(c):
    """order of the product of the simple reflections, as an integer matrix"""
    n = len(c)
    ident = [[int(i == j) for j in range(n)] for i in range(n)]
    mm = lambda x, y: [[sum(x[i][k]*y[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
    w = ident
    for k in range(n):
        w = mm(w, [[int(i == j)-(c[k][j] if i == k else 0) for j in range(n)] for i in range(n)])
    m, y = 1, w
    while y != ident:
        y, m = mm(y, w), m+1
    return m


if __name__ == "__main__":
    cl = classes(ICO)
    ordI = sorted({order(x) for x in ICO})
    ord9 = [9//gcd(9, k) if k else 1 for k in range(9)]
    assert len(ICO) == 120 and ordI == [1, 2, 3, 4, 5, 6, 10]
    dims = [1, 2, 3, 4, 5, 6, 4, 2, 3]          # McKay labels of affine E8
    assert sum(d*d for d in dims) == 120 and len(dims) == len(cl) == 9
    A8 = gram({(i, i+1) for i in range(7)})
    E8 = gram({(i, i+1) for i in range(6)} | {(4, 7)})
    rows = [
        ("order", 9, len(ICO)),
        ("irreducible representations", 9, len(cl)),
        ("sum of their dimensions", 9, sum(dims)),
        ("largest order of an element", max(ord9), max(ordI)),
        ("exponent", lcm(*ord9), lcm(*ordI)),
        ("least n, character zero off 1,-1", smallest_n(ord9), smallest_n(ordI)),
        ("crossing number", 9, 10),
        ("letters, shortest positive braid", 9, 10),
        ("braid index", 2, 3),
        ("determinant", span_rank_det(A8), span_rank_det(E8)),
        ("rank of the form", 8, 8),
        ("Coxeter number of the form", coxeter_number(A8), coxeter_number(E8)),
        ("sum of exponents", 2+2+9, 2+3+5),
    ]
    for r in rows:
        print("| %s | %d | %d |" % r)
    # the 10-dimensional and the 5-dimensional representation on a cyclic subgroup of order 10
    for n in (5, 10):
        w = [(n-1-2*i) % 10 for i in range(n)]
        print("dimension", n, "on Z_10: multiplicities", [w.count(k) for k in range(10)])
    print("dimension 9 on Z_9:", sorted((8-2*i) % 9 for i in range(9)))
    print("dimension 30 on 2I: multiplicity = half the dimension:",
          all(30 % (k//gcd(k, 2)) == 0 for k in ordI if k > 2))
    # actions: automorphisms of 2I with phi^9 = 1, from images of two generators
    s = next(x for x in ICO if order(x) == 4)
    t = next(x for x in ICO if order(x) == 6 and order(mul(s, x)) == 10)

    def extend(a, b):
        m, todo = {I2: I2}, [I2]
        while todo:
            x = todo.pop()
            for g, h in ((s, a), (t, b)):
                y, z = mul(x, g), mul(m[x], h)
                if y not in m:
                    m[y] = z
                    todo.append(y)
                elif m[y] != z:
                    return None
        return m if len(m) == 120 and len(set(m.values())) == 120 else None
    auts = [m for a in ICO if order(a) == 4 for b in ICO if order(b) == 6 for m in [extend(a, b)] if m]
    inner = {tuple(mul(mul(g, x), inv(g)) for x in (s, t)) for g in ICO}

    def power_is_one(m, n):
        ok = True
        for x in (s, t):
            y = x
            for _ in range(n):
                y = m[y]
            ok &= y == x
        return ok
    act = [m for m in auts if power_is_one(m, 9)]
    print("automorphisms", len(auts), "inner", len(inner), "with ninth power 1:", len(act),
          "all inner:", all((m[s], m[t]) in inner for m in act))
    lifts = {tuple(mul(mul(g, x), inv(g)) for x in (s, t)) for g in ICO if 9 % order(g) == 0}
    print("each of them is conjugation by g with g^9 = 1:", all((m[s], m[t]) in lifts for m in act))
