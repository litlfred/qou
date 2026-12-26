"""Check S(u_ij) = c_ij * (q-minor on rows != j, cols != i) satisfies sum_k u_ik S(u_kj) = delta_ij D and sum_k S(u_ik) u_kj = delta_ij D in M_q(3), q=2 exact."""
import sys, itertools
sys.argv = ['x', '2', '2']
src = open('su3_invariance.py').read().split("# monomials")[0]
exec(src)
def qminor(rs, cs):
    (r1, r2), (c1, c2) = rs, cs
    X = {}
    for w, c in reduce(((r1, c1), (r2, c2))).items(): X[w] = X.get(w, 0) + c
    for w, c in reduce(((r1, c2), (r2, c1))).items(): X[w] = X.get(w, 0) - q * c
    return {k: v for k, v in X.items() if v != 0}
def scale(X, c): return {k: v * c for k, v in X.items() if v * c != 0}
def addd(X, Y):
    o = dict(X)
    for k, v in Y.items(): o[k] = o.get(k, 0) + v
    return {k: v for k, v in o.items() if v != 0}
def cof(i, j):  # q-minor of rows != j, cols != i  (S(u_ij) ~ minor deleting row j, col i)
    rs = tuple(r for r in range(3) if r != j); cs = tuple(c for c in range(3) if c != i)
    return qminor(rs, cs)
cands = [s * q ** a for a in range(-4, 5) for s in (1, -1)]
Dm = Det
ok_all = True; found = {}
for j in range(3):
    for combo in itertools.product(cands, repeat=3):  # c_{0j}, c_{1j}, c_{2j}
        good = True
        for i in range(3):
            tot = {}
            for k in range(3): tot = addd(tot, scale(mulw({((i, k),): F(1)}, cof(k, j)), combo[k]))
            target = Dm if i == j else {}
            if tot != target: good = False; break
        if good: found[j] = combo; break
    print("column", j, "right-antipode constants c_kj (k=0..2):", found.get(j))
S = {}
for j in range(3):
    if j not in found: ok_all = False; continue
    for k in range(3): S[(k, j)] = scale(cof(k, j), found[j][k])
# left axiom: sum_k S(u_ik) u_kj = delta_ij D
if len(S) == 9:
    leftok = True
    for i in range(3):
        for j in range(3):
            tot = {}
            for k in range(3): tot = addd(tot, mulw(S[(i, k)], {((k, j),): F(1)}))
            if tot != (Dm if i == j else {}): leftok = False
    print("left antipode axiom sum_k S(u_ik) u_kj = delta_ij D:", leftok)
    for i in range(3):
        print("c_ii =", found[i][i], "-> S(u_%d%d) = c * minor_%d%d" % (i+1, i+1, i+1, i+1), "c==1:", found[i][i] == 1)
