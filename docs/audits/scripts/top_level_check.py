"""Exact checks for 2027-01-02-top-level-of-a-finite-sphere.md. Relations of the corpus (q_ns_spin_chain.lean):
k E = q^-2 E k, k F = q^2 F k, E F - q^2 F E = (1 - k^2)/(1 - q^-2), and X(fg) = X(f) k(g) + f X(g) for X = E, F."""
import sympy as sp
def nb(n, q): return sum(q**(n-1-2*i) for i in range(n))
for q in (sp.Rational(2), sp.Rational(3, 2)):
    for n in range(1, 11):
        d = n+1; k = sp.diag(*[q**-(n-2*i) for i in range(d)]); E = sp.zeros(d); Fm = sp.zeros(d); c = sp.Integer(0)
        for i in range(n):
            c = q**2*c+(1-q**(-2*(n-2*i)))/(1-q**-2); Fm[i+1, i] = 1; E[i, i+1] = c
        assert k*E == E*k/q**2 and k*Fm == q**2*Fm*k and E*Fm-q**2*Fm*E == (sp.eye(d)-k*k)/(1-q**-2)
        ad = lambda X, M: (X*M-M*X)*k.inv()
        M, P = sp.diag(*range(1, d+1)), sp.diag(*[j*j+1 for j in range(d)])
        for X in (E, Fm): assert ad(X, M*P) == ad(X, M)*(k*P*k.inv())+M*ad(X, P)
        cols = []
        for i in range(d):
            e = sp.zeros(d); e[i, i] = 1; R = ad(E, ad(Fm, e)); assert R.is_diagonal(); cols.append([R[j, j] for j in range(d)])
        A = sp.Matrix(cols).T; lev = [q*nb(j, q)*nb(j+1, q) for j in range(n+1)]
        assert len(set(lev)) == d and all((A-l*sp.eye(d)).det() == 0 for l in lev)
        assert sum(nb(2*j+1, q) for j in range(n+1)) == nb(n+1, q)**2
        assert sum(1/l for l in lev[1:]) == nb(n, q)/nb(n+1, q)/q
        if n > 1: assert nb(2*n+1, q)/nb(n+1, q)**2 != 1/(nb(n, q)*nb(n+1, q))
    print(f'q={q}: X+X- on the diagonal operators of V_n has the levels q[k][k+1], k = 0..n, each once, n <= 10; top share [2n+1]/[n+1]^2')
q = sp.symbols('q'); w = [(a, b, c) for a in (2, 0, -2) for b in (2, 0, -2) for c in (2, 0, -2) if a >= b >= c]
assert sp.expand(sum(q**sum(x) for x in w)-nb(7, q)-nb(3, q)) == 0; print('ten states of three symmetric colours: [7] + [3], not [10]')
