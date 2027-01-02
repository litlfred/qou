"""Exact check for docs/audits/2027-01-02-photon-green-function-on-the-quantum-sphere.md (sympy Rationals).

Book's data (OqSU2LittleQJacobiBasis.lean, OqSU2HaarState.lean):
  jk(x, n) = sum_{i<n} x^i;  lam(k) = jk(q^-2, k) jk(q^2, k+1);  subd(k) = jk(q^-2, k+1) q jk(q^2, k+1)
  L X^0 = 0,  L X^(k+1) = subd(k) X^k + lam(k+1) X^(k+1);  p_n = prod_{k<n} (L - lam k) X^n
  Haar: qSqNum(m) h(zeta^m) = (-q)^m, qSqNum(m) = sum_{j<=m} q^(2j).
"""
import sympy as sp

X = sp.symbols('X')


def run(q, nmax):
    jk = lambda x, n: sum(x ** i for i in range(n))
    lam = lambda k: jk(q ** -2, k) * jk(q ** 2, k + 1)
    subd = lambda k: jk(q ** -2, k + 1) * q * jk(q ** 2, k + 1)

    def L(p):
        p = sp.Poly(p, X); out = 0
        for (n,), c in p.terms():
            if n > 0:
                out += c * (subd(n - 1) * X ** (n - 1) + lam(n) * X ** n)
        return sp.expand(out)

    def haar(p):
        p = sp.Poly(sp.expand(p), X)
        return sum(c * (-q) ** n / sum(q ** (2 * j) for j in range(n + 1)) for (n,), c in p.terms())

    # support of the Haar state from the moments: points x_n = -q^-1 q^(-2n), weights (1 - q^-2) q^(-2n)  (q > 1)
    r = q ** -2
    for m in range(6):
        lhs = (-q) ** m / sum(q ** (2 * j) for j in range(m + 1))
        rhs = (1 - r) * (-1 / q) ** m / (1 - r ** (m + 1))
        assert sp.simplify(lhs - rhs) == 0
    pts = {"classical point z=0": sp.Integer(0), "largest point z=-1/q": -1 / q}
    rows = []
    G = {(a, b): sp.Integer(0) for a in pts for b in pts}
    for n in range(1, nmax + 1):
        p = X ** n
        for k in range(n):
            p = sp.expand(L(p) - lam(k) * p)
        # check eigen
        assert sp.expand(L(p) - lam(n) * p) == 0
        h = haar(p * p)
        vals = {a: p.subs(X, v) for a, v in pts.items()}
        terms = {}
        for a in pts:
            for b in pts:
                t = vals[a] * vals[b] / (h * lam(n))
                G[(a, b)] += t; terms[(a, b)] = t
        rows.append((n, lam(n), terms))
    return rows, G


for q in (sp.Rational(3, 2), sp.Rational(11, 10)):
    nmax = 12 if q == sp.Rational(3, 2) else 10
    rows, G = run(q, nmax)
    print(f"== q = {q}")
    keys = list(G.keys())
    for n, l, terms in rows:
        print(f" k={n:2d} level={sp.N(l, 8)}  " + "  ".join(f"{a[:9]}/{b[:9]}: {sp.N(terms[(a, b)], 10)}" for (a, b) in keys))
    for k in keys:
        print(f" partial sum up to k={nmax}, {k}: {sp.N(G[k], 15)}")
