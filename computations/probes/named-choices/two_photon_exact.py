# Shared exact machinery for the two-photon V^3 = gamma(phi)gamma(psi) system in H3(q) (faithful rep
# triv+sign+2-dim). Equations are built from the repo's own rep; solutions at a rational q come from the
# exact lex Groebner basis (FGLM) of the zero-dimensional ideal: the univariate eliminant in p01 is
# factored over QQ, its roots are sympy CRootOf (exact, certified), and the other five coordinates are
# polynomials/rational functions of p01 (shape position). No float64, no random-start search.
# Numbers are produced only for display (sp.N of exact algebraic numbers).
import sympy as sp
from sympy import groebner, symbols, Matrix, eye

q = sp.symbols('q')
VARS = symbols('f0 f1 f01 p0 p1 p01')
f0, f1, f01, p0, p1, p01 = VARS
V = [(0, 1), (1, -1)]


def _mats():
    a_ = -1 / (q * (q**2 + 1)); c_ = (q**2 - q + 1) * (q**2 + q + 1) / (q**2 + 1)**2; d_ = q**3 / (q**2 + 1)
    return sp.diag(q, -1 / q), Matrix([[a_, 1], [c_, d_]])


S0, S1 = _mats()


def rep(w):
    M2 = eye(2); t = 1; s = 1
    for i, e in w:
        M = S0 if i == 0 else S1
        M2 = M2 * (M if e == 1 else M.inv())
        t *= (q if e == 1 else 1 / q)
        s *= (-1 / q if e == 1 else -q)
    return t, s, M2


def gam(x0, x1, x01):
    t = 1; s = 1; M = eye(2)
    for coef, w in [(x0, [(0, 1)]), (x1, [(1, 1)]), (x01, V)]:
        tt, ss, MM = rep(w); t += coef * tt; s += coef * ss; M += coef * MM
    return t, s, M


def equations():
    g = gam(f0, f1, f01); k = gam(p0, p1, p01)
    t3, s3, M3 = rep(V * 3)
    eqs = [g[0] * k[0] - t3, g[1] * k[1] - s3] + list(g[2] * k[2] - M3)
    return [sp.expand(sp.numer(sp.together(sp.expand(e)))) for e in eqs]


def chars(qq, x0, x1, x01):
    """Characters (triv, sign, 2-dim trace) of 1 + x0 s0 + x1 s1 + x01 V at q=qq (exact in x)."""
    s0 = S0.subs(q, qq); s1 = S1.subs(q, qq); Vm = s0 * s1.inv()
    tr = lambda M: M[0, 0] + M[1, 1]
    return (1 + (x0 + x1) * qq + x01, 1 - (x0 + x1) / qq + x01,
            2 + x0 * tr(s0) + x1 * tr(s1) + x01 * tr(Vm))


class ExactSolutions:
    """All solutions at rational q. Each solution is (poly, root, coords) with coords exact expressions
    in the CRootOf root of the irreducible factor `poly` of the eliminant."""

    def __init__(self, qq):
        self.qq = sp.nsimplify(qq)
        self.vals = [e.subs(q, self.qq) for e in equations()]
        G = groebner(self.vals, *VARS, order='grevlex', domain='QQ').fglm('lex')
        elim = [g_ for g_ in G.exprs if g_.free_symbols <= {p01}]
        assert len(elim) == 1
        self.eliminant = sp.Poly(elim[0], p01)
        shape = {}
        for g_ in G.exprs:
            P = sp.Poly(g_, *VARS)
            lead = P.monoms(order='lex')[0]
            if sum(lead) == 1 and lead[:5] != (0, 0, 0, 0, 0):
                v = VARS[lead.index(1)]; assert P.coeff_monomial(v) != 0
                shape[v] = sp.solve(g_, v)[0]
        assert set(shape) == set(VARS[:5]), shape
        self.shape = shape
        _, factors = sp.factor_list(self.eliminant.as_expr())
        self.sols = []
        for fac, mult in factors:
            fp = sp.Poly(fac, p01)
            for r in fp.all_roots():
                coords = [shape[v].subs(p01, r) if v != p01 else r for v in VARS]
                self.sols.append((fp, r, coords))

    def is_real(self, sol):
        return bool(sol[1].is_real)

    def is_zero(self, sol, expr):
        """Exact test expr(r)==0 in Q(r): numerator reduced mod the minimal polynomial of r."""
        fp, r, _ = sol
        e = sp.together(expr.subs(r, p01) if expr.has(r) else expr)
        n = sp.Poly(sp.numer(e), p01)
        return n.rem(fp).is_zero

    def residuals_vanish(self, sol, point):
        """Exact: every equation vanishes at `point` (exprs in r) modulo the minimal polynomial."""
        fp, r, _ = sol
        for e in self.vals:
            ev = sp.together(e.subs(dict(zip(VARS, [c.subs(r, p01) for c in point])), simultaneous=True))
            if not sp.Poly(sp.numer(ev), p01).rem(fp).is_zero:
                return False
        return True
