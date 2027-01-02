"""Odd operators between n curves and n+1 strands whose square on the curves is A = V + t V^T. Exact."""
import sympy as sp
t, a1, q = sp.symbols("t a1 q"); z = lambda e: sp.cancel(sp.together(e)) == 0
def pair(n, a):
    """x_-: row j = (1, -1) on the strands j, j+1.  x_+: column j = (a_j, -b_j), a_j + b_j = 1 + t, b_j a_(j+1) = t"""
    m = sp.zeros(n, n+1); p = sp.zeros(n+1, n); w = [sp.Integer(1)]
    for j in range(n):
        b = sp.cancel(1+t-a); m[j, j] = 1; m[j, j+1] = -1; p[j, j] = a; p[j+1, j] = -b
        w.append(sp.cancel(w[-1]*a/b)); a = sp.cancel(t/b)
    return m, p, w                                    # w = weights of the massless state, not normalised
if __name__ == "__main__":
    n = 4; br = lambda k: sum(t**i for i in range(k))
    for name, a in (("a = 1", sp.Integer(1)), ("a = t", t), ("a free", a1)):
        m, p, w = pair(n, a); A = (m*p).applyfunc(sp.cancel)
        ok = all(z(A[i, j]-(1+t if i == j else 0)) for i in range(n) for j in range(n) if abs(i-j) != 1) and all(z(A[i, i+1]*A[i+1, i]-t) for i in range(n-1))
        right = all(z(e) for e in m*sp.ones(n+1, 1)); left = all(z(e) for e in sp.Matrix([w])*p)
        T = [t*sp.eye(n+1)-p[:, i]*m[i, :] for i in range(n)]; zero = lambda M: all(z(e) for e in M)
        hecke = all(zero((X-t*sp.eye(n+1))*(X+sp.eye(n+1))) for X in T) and all(zero(T[i]*T[i+1]*T[i]-T[i+1]*T[i]*T[i+1]) for i in range(n-1))
        lap = zero(p*m-sum((t*sp.eye(n+1)-X for X in T), sp.zeros(n+1)))
        print(name, ": form A up to scale", ok, "| massless state", right and left, "| crossings on strands obey Hecke", hecke, "| square on strands = sum (t - S_i)", lap, "| end weight", sp.factor(w[0]/sum(w)))
    for m in range(2, 7):                            # end weight = 1 - a_1 R for every n
        w = pair(m, a1)[2]; assert z(w[0]/sum(w)-1+a1*br(m)/br(m+1))
    print('end weight = 1 - a_1 * response: n = 2..6')
    # full row of N strands with two letters: massless states of sum (t - S_i), one for each number of charges
    from itertools import product
    N = 4; B = list(product((0, 1), repeat=N)); ix = {b: i for i, b in enumerate(B)}; v = sp.Rational(3, 2)
    H = sp.zeros(len(B))
    for i in range(N-1):
        for b in B:
            x, y = b[i], b[i+1]; s = b[:i]+(y, x)+b[i+2:]; k = ix[b]
            H[k, k] += v**2
            if x == y: H[k, k] -= v*v
            else: H[ix[s], k] -= v; H[k, k] -= v*(v-1/v) if x < y else 0
    ns = H.nullspace(); print("massless states on", N, "strands of two letters:", len(ns), "| symmetric matrix:", H == H.T, "| numbers of charges:", sorted(tuple(sorted({sum(B[i]) for i in range(len(B)) if u[i] != 0})) for u in ns))
