"""One charge on a row of n like strands. Exact, with q a variable."""
import sympy as sp
from itertools import product
q = sp.symbols("q", positive=True); h = q-1/q
br = lambda n: sum(q**(n-1-2*j) for j in range(n))
z = lambda e: sp.cancel(sp.together(e)) == 0
def g(n, i):
    """crossing of the strands i, i+1; state e_k = charge on strand k. (g-q)(g+1/q) = 0"""
    M = q*sp.eye(n); M[i, i] = 0; M[i+1, i+1] = h; M[i, i+1] = M[i+1, i] = 1; return M
p = lambda n, i: q**(n+1-2*i)/br(n)
def sym(n, flip=1): return sp.Matrix([q**(flip*(1-i)) for i in range(1, n+1)])
if __name__ == "__main__":
    for f in (1, -1): print("symmetric state q^(%+d(1-i)):" % f, all(z(e) for i in range(3) for e in g(4, i)*sym(4, f)-q*sym(4, f)))
    print("g symmetric, so states to q and -1/q are orthogonal:", all(g(4, i) == g(4, i).T for i in range(3)))
    for n in range(2, 12):
        R = lambda m: br(m)/(q*br(m+1))
        l = p(n+1, n+1)
        assert z(sum(p(n, i) for i in range(1, n+1))-1) and z(1-R(n-1)-p(n, 1))
        assert all(z(p(n+1, i)-p(n, i)*(1-l)) for i in range(1, n+1))                # conditional on no charge at the end
        assert z(p(n, 1)-p(n+1, 1)-p(n, 1)*l) and z(p(n, 1)*l-1/(q*br(n)*br(n+1)))
        assert z(sum(p(n, i)*l for i in range(1, n+1))-l)
        f1 = p(n+1, 1)
        assert z(p(n, n)*f1-q/(br(n)*br(n+1)))
    print("probabilities, conditional law, loss of strand 1 = p_1(n) p_(n+1)(n+1) = 1/(q[n][n+1]), total passed = q^-n/[n+1]: n = 2..11")
    # the same with any number c of charges: added strand, first strand
    for n, c in ((3, 1), (3, 2), (4, 2)):
        def w(n, c):
            d = {x: q**(-2*sum(i for i, a in enumerate(x) if a)) for x in product((0, 1), repeat=n) if sum(x) == c}
            s = sum(d.values()); return {x: v/s for x, v in d.items()}
        P = lambda n, i: sum(v for x, v in w(n, c).items() if x[i])
        print("charges", c, "strands", n, ": loss of strand 1 =", sp.factor(sp.cancel(P(n, 0)-P(n+1, 0))))
    # mixed chain: V copy at some links, W copy at others
    n = 4; t = q**2; a = sp.symbols("a0:3"); b = sp.symbols("b0:3")
    d = lambda i: sp.Matrix([q if k == i else -1 if k == i+1 else 0 for k in range(n)])      # eigenvector to -1/q
    print("d_i has the factor -1/q:", all(z(e) for i in range(3) for e in g(n, i)*d(i)+d(i)/q))
    G = [sp.diag(q*g(n, i), q*g(n, i)) for i in range(3)]                                      # S = q^2 on equal quarks
    u = [sp.Matrix.vstack(a[i]*d(i), b[i]*d(i)) for i in range(3)]
    for i, j in ((0, 1), (1, 0), (1, 2), (2, 1)):
        x = (G[i]*u[j]-t*u[j]).applyfunc(sp.expand)                                             # must be a multiple of u_i
        m = sp.Matrix.hstack(x, u[i])
        mi = {sp.factor(m.extract([r, s], [0, 1]).det()) for r in range(2*n) for s in range(r)}-{0}
        print("link", i, "on the state", j, ": conditions", mi)
    # amplitudes: entry (first, last) of the projection to the symmetric state
    for n in range(2, 8):
        v = sym(n, -1); P = v*v.T/(v.T*v)[0]
        assert z(P[0, n-1]-1/br(n)) and all(z(P[i, i]-p(n, n-i)) for i in range(n))
    print("projection entry (first, last) = 1/[n]; diagonal = the probabilities, heavy at the other end for this odd letter")
    # the odd letter the other way: u among d, or d among u
    flip = lambda n, i: g(n, n-2-i).extract(range(n-1, -1, -1), range(n-1, -1, -1))
    print("other odd letter, symmetric state q^(1-i):", all(z(e) for i in range(3) for e in flip(4, i)*sym(4, 1)-q*sym(4, 1)))
    # response of the chain between the first curve and the others
    for m in range(2, 9):
        A = sp.Matrix(m, m, lambda i, j: 1+t if i == j else -1 if j == i+1 else -t if i == j+1 else 0)
        col = sp.Matrix([q**(j-1)*br(m-j)/br(m+1) for j in range(m)]); row = sp.Matrix([q**(-1-j)*br(m-j)/br(m+1) for j in range(m)])
        assert all(z(e) for e in A*col-sp.eye(m)[:, 0]) and all(z(e) for e in A.T*row-sp.eye(m)[:, 0])
    print("response first curve to curve j+1, symmetric: [m-j]/(q[m+1]) for m = 2..8")
