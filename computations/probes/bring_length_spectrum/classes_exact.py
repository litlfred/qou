"""Exact count of closed geodesics on Bring's surface by trace: Gamma-conjugacy classes.

All arithmetic is exact in the quaternion algebra over Q(sqrt5) (q5.py). The enumeration
box (displacement of i bounded by C, enum_gamma.py) only selects candidates; class identity is
decided by exact equality g x g^-1 = y with g in Gamma.

For a trace t: S = {x in Gamma/{+-1} : tr x = +-t, cosh d(i, x i) <= C}. Two elements of S are
joined when one is the conjugate of the other by an element of G = {g in Gamma/{+-1} :
cosh d(i, g i) <= Cg}. The number of components is the number of oriented Gamma-classes met;
unoriented closed geodesics = components / 2 (x and x^-1 are never conjugate in a torsion-free
Fuchsian group). The count is reported for increasing (C, Cg) and must be stable.
"""
import sys
from q5 import *
from enum_gamma import enumerate_gamma


def qinv(g):  # nrd g = 1
    return qconj(g)


def canon(g):
    """Key of g up to sign."""
    k1, k2 = qkey(g), qkey(qscale(-1, g))
    return min(k1, k2)


def count(C, Cg, tkeys):
    elems = enumerate_gamma(max(C, Cg))
    disp = lambda g: (g[0] * g[0] + g[1] * g[1] + PHI * (g[2] * g[2] + g[3] * g[3])).val()
    G = [g for g in elems if disp(g) <= Cg]
    out = {}
    for tk in tkeys:
        t = K(*tk)
        S = {canon(g): g for g in elems if disp(g) <= C and (trd(g) == t or trd(g) == -t)}
        parent = {k: k for k in S}

        def find(k):
            while parent[k] != k:
                parent[k] = parent[parent[k]]
                k = parent[k]
            return k
        for k, x in S.items():
            for g in G:
                y = canon(qmul(qmul(g, x), qinv(g)))
                if y in S:
                    a, b = find(k), find(y)
                    if a != b:
                        parent[a] = b
        comps = len({find(k) for k in S})
        out[tk] = (len(S), comps)
    return out


if __name__ == "__main__":
    C, Cg = float(sys.argv[1]), float(sys.argv[2])
    tk = [(F(9, 2), F(5, 2)), (F(11, 2), F(5, 2)), (F(13), F(5)), (F(31, 2), F(15, 2)), (F(22), F(10)), (F(59, 2), F(25, 2))]
    for k, (n, c) in count(C, Cg, tk).items():
        t = K(*k)
        print(f"t = {t!r:>10}  elements {n:5d}  oriented classes {c:4d}  geodesics {c / 2:g}")
