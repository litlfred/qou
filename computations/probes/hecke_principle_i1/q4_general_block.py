"""Q4 follow-up (run after probe.py): L = 3, weight-2 block {v0v2, v1v1, v2v0} free, every other
entry standard (c_ij = 1). Groebner at q = 2 found an even-rank (rank 3) solution mixing v1v1 into
v0v2; here it is checked at symbolic q, exactly."""
import sympy as sp
q = sp.symbols('q', positive=True); h = q - 1/q
L = 3; idx = lambda i, j: i*L + j
def build(e):
    R = sp.zeros(9, 9)
    for i in range(L):
        for j in range(L):
            col = idx(i, j)
            if i == j: R[col, col] = q
            elif i < j: R[idx(j, i), col] = 1
            else: R[idx(j, i), col] = 1; R[col, col] = h
    # weight-2 block, columns = images of v0v2, v1v1, v2v0
    R[idx(0,2), idx(0,2)] = 0;  R[idx(1,1), idx(0,2)] = -q**2*e; R[idx(2,0), idx(0,2)] = q
    R[idx(0,2), idx(1,1)] = 0;  R[idx(1,1), idx(1,1)] = q;       R[idx(2,0), idx(1,1)] = 0
    R[idx(0,2), idx(2,0)] = 1/q; R[idx(1,1), idx(2,0)] = e;      R[idx(2,0), idx(2,0)] = h
    return R
e = sp.symbols('e')
R = build(e)
I = sp.eye(3); K = sp.kronecker_product
print("Hecke:", sp.simplify(R*R - h*R - sp.eye(9)) == sp.zeros(9, 9))
print("braid:", sp.simplify(K(R,I)*K(I,R)*K(R,I) - K(I,R)*K(R,I)*K(I,R)) == sp.zeros(27, 27))
print("det:", sp.factor(R.det()))
ns = (R + sp.eye(9)/q).nullspace(simplify=True)
print("rank(-1/q channel):", len(ns))
for v in ns:
    print("  v1v1 coefficient:", sp.simplify(v[idx(1,1)]), " vector:", [sp.simplify(x) for x in v])
