"""Exact check for docs/audits/2027-01-02-d4-weight-from-the-two-three-move.md (sympy, no float).

Twisted Hodge-Dirac operator (book's face rule; cells based at the smallest corner, direct-edge transport),
old nine edges flat (gauge 1), new edge 34 with turn z (conj z = 1/z). tr D^2 and tr D^4 on two and three
tetrahedra.
"""
import itertools
import sympy as sp

z = sp.symbols('z')


def conj(e):
    return sp.expand(sp.sympify(e).subs(z, 1 / z))


def ph(u, a, b):
    return u[(a, b)] if a < b else conj(u[(b, a)])


def build(verts, edges, faces, cells, u):
    ei = {e: n for n, e in enumerate(edges)}; fi = {f: n for n, f in enumerate(faces)}; vi = {v: n for n, v in enumerate(verts)}
    d0 = sp.zeros(len(edges), len(verts))
    for n, (a, b) in enumerate(edges):
        d0[n, vi[b]] += u[(a, b)]; d0[n, vi[a]] += -1
    d1 = sp.zeros(len(faces), len(edges))
    for n, (i, j, k) in enumerate(faces):
        T = sp.Integer(1)
        for (p, r) in [(i, j), (j, k), (k, i)]:
            if p < r:
                d1[n, ei[(p, r)]] += T
            else:
                d1[n, ei[(r, p)]] += -T * ph(u, p, r)
            T = sp.expand(T * ph(u, p, r))
    mats = [d0, d1]; dims = [len(verts), len(edges), len(faces)]
    if cells:
        d2 = sp.zeros(len(cells), len(faces))
        for n, c in enumerate(cells):
            base = c[0]
            for k in range(4):
                f = tuple(x for m, x in enumerate(c) if m != k)
                t = sp.Integer(1) if f[0] == base else ph(u, base, f[0])
                d2[n, fi[f]] += (-1) ** k * t
        mats.append(d2); dims.append(len(cells))
    N = sum(dims); off = [sum(dims[:k]) for k in range(len(dims))]
    D = sp.zeros(N, N)
    for k, M in enumerate(mats):
        for r in range(M.rows):
            for c in range(M.cols):
                D[off[k + 1] + r, off[k] + c] += M[r, c]
                D[off[k] + c, off[k + 1] + r] += conj(M[r, c])
    return D


def faces_of(cells):
    return sorted({f for c in cells for f in itertools.combinations(c, 3)})


def edges_of(faces):
    return sorted({e for f in faces for e in itertools.combinations(f, 2)})


two = [(0, 1, 2, 3), (0, 1, 2, 4)]; three = [(0, 1, 3, 4), (0, 2, 3, 4), (1, 2, 3, 4)]
V = list(range(5))
res = {}
for name, cells in (("two", two), ("three", three)):
    F = faces_of(cells); E = edges_of(F)
    u = {e: sp.Integer(1) for e in E}
    if (3, 4) in u:
        u[(3, 4)] = z
    for withc in (False, True):
        D = build(V, E, F, cells if withc else [], u)
        D2 = sp.expand(D * D)
        t2 = sp.expand(sum(D2[i, i] for i in range(D2.rows)))
        t4 = sp.expand(sum((D2 * D2)[i, i] for i in range(D2.rows)))
        res[(name, withc)] = (t2, t4)
        print(name, "cells" if withc else "no cells", " tr D^2 =", t2, "  tr D^4 =", sp.simplify(t4))
for withc in (False, True):
    d2 = sp.expand(res[("three", withc)][0] - res[("two", withc)][0])
    d4 = sp.expand(res[("three", withc)][1] - res[("two", withc)][1])
    print("cells" if withc else "no cells", ": Delta tr D^2 =", d2, " Delta tr D^4 =", sp.simplify(d4),
          " at z=1:", d4.subs(z, 1))
