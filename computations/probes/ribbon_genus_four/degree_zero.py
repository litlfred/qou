"""Fields that survive one return, and quantities of degree 0 at the end of a chain.
Exact: rational functions in t over the rationals; q^2 = t. S_n = 1 + t + ... + t^(n-1) = q^(n-1) [n]."""
import sympy as sp
from sympy.polys.matrices import DomainMatrix
t = sp.symbols("t")
K = sp.QQ.frac_field(t); T = K(t); one = K.one
S = lambda n, x=T: sum((x**k for k in range(n)), K.zero)
V = lambda n: [[K(int(i == j)-int(j == i+1)) for j in range(n)] for i in range(n)]
mul = lambda A, B: [[sum((a*b for a, b in zip(r, c)), K.zero) for c in zip(*B)] for r in A]
def inv(A): return DomainMatrix(A, (len(A), len(A)), K).inv().to_Matrix()
def share(n, a, b):
    """G0 = A^-1 aV and G1 = A^-1 bV^T for A = aV + bV^T"""
    W = V(n); aV = [[a*x for x in r] for r in W]; bW = [[b*x for x in r] for r in zip(*W)]
    A = [[x+y for x, y in zip(r, s)] for r, s in zip(aV, bW)]
    I = DomainMatrix(A, (n, n), K).inv().to_list()
    return mul(I, aV), mul(I, bW)
if __name__ == "__main__":
    for n in (8, 9):
        W = sp.Matrix(n, n, lambda i, j: int(i == j)-int(j == i+1)); M = W.inv()*W.T
        N = (M.T-sp.eye(n)).nullspace()
        print(n, "curves: det(V - V^T) =", (W-W.T).det(), "| fields with chi(Mx) = chi(x):", [list(v) for v in N])
    unit = T**8/(S(9)*S(10))                                       # = q^-1/([9][10])
    for dname, x in (("t", T), ("1/t", one/T)):
        for name, (a, b) in {"V + xV^T": (one, x), "scale 1/x": (one/x, one), "scale 1+x": (one+x, x*(one+x))}.items():
            g9, g8 = share(9, a, b), share(8, a, b)
            d = [g9[j][0][0]-g8[j][0][0] for j in (0, 1)]
            print("x =", dname, name, "| change of the two shares over q^-1/([9][10]):", [str(y/unit) for y in d])
    for n in (8, 9):
        g0, g1 = share(n, one, T)
        print(n, "shares at the end: no turn = [n]/(q[n+1]):", g0[0][0] == S(n)/S(n+1), "; they add to 1:", g0[0][0]+g1[0][0] == one,
              "; product = q^n [n]/[n+1]^2:", g0[0][0]*g1[0][0] == T**n*S(n)/S(n+1)**2)
    # second derivative of log det(V + t V^T D), D = diag(u^c), at u = 1; c = charges on the chain, curves turned alike
    f = lambda n, c: (lambda G: sum((K(c[i]*c[j])*(G[i][j]*(K(int(i == j))-G[j][i])) for i in range(n) for j in range(n)), K.zero))(share(n, one, T)[1])
    for name, c in {"hypercharge/5": [1, 1, 1, -1, 1, -1, -1, -1], "3 x electric, V (3,0)": [4, 1, 1, -1, 4, -4, -4, -1],
                    "3 x electric, V (0,3)": [1, 4, 4, -4, 1, -1, -1, -4]}.items():
        r = f(8, c); print("charge field,", name, "| second derivative:", sp.factor(r.as_expr()))
    print("hole field on nine curves | the same formal expression:", sp.factor(f(9, [1, -1]*4+[1]).as_expr()))
