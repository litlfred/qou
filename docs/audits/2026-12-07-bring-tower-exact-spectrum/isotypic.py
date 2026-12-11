"""S5-character of each Laplacian eigenspace on Bring's {5,4} map (level 0). Exact (sympy).
Run: python3 -I isotypic.py   (imports level0.py from this directory)"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import level0 as L
from sympy import Matrix, eye, Rational, sqrt, simplify, nsimplify, symbols, Poly, roots
def perm_matrix(g, cells, idx, h):
    n = len(cells); M = [[0]*n for _ in range(n)]
    for c in cells:
        img = L.coset(L.mul(g, next(iter(c))), h)
        M[idx[img]][idx[c]] = 1
    return Matrix(M)
reps = {}
for g in L.P:
    reps.setdefault(L.ctype(g), g)
order = [(1,1,1,1,1),(2,1,1,1),(2,2,1),(3,1,1),(3,2),(4,1),(5,)]
def projector(M, lam, allroots):
    n = M.shape[0]; P = eye(n)
    for mu in allroots:
        if mu != lam: P = P * (M - mu*eye(n)) / (lam - mu)
    return P
for name, M, cells, idx, h in [("vertex", L.L0, L.V, L.vi, L.S), ("face", L.L2, L.F, L.fi, L.SA)]:
    x = symbols('x'); rts = list(roots(Poly(M.charpoly(x).as_expr(), x)).keys())
    print(f"== {name} Laplacian")
    for lam in sorted(rts, key=lambda r: float(r)):
        Pj = projector(M, lam, rts)
        ch = [simplify((perm_matrix(reps[c], cells, idx, h) * Pj).trace()) for c in order]
        print(f"  lambda = {lam}: dim {simplify(Pj.trace())}, S5-character on classes {order}: {ch}")
