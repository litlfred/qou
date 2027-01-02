"""Exact checks for 2027-01-02-size-of-a-unit-of-charge.md."""
import sympy as sp, itertools
from fractions import Fraction as F
q = sp.symbols('q', positive=True)
def charges(d, e): return [F(1, d-1)]*(d-1)+[F(0)]+[F(-1, e)]*e
def states(Q, even=None):
    n = len(Q)
    for k in range(n+1):
        if even is None or (k % 2 == 0) == even:
            for S in itertools.combinations(range(n), k): yield S, sum((Q[i] for i in S), F(0))
for d in range(2, 5):
    for e in range(1, 5):
        Q = charges(d, e); n = d+e; N = sum(x*x for x in Q); assert sum(Q) == 0 and N == F(1, d-1)+F(1, e)
        assert sum(x*x for _, x in states(Q)) == F(2)**(n-2)*N
        for ev in (True, False):
            if n > 2: assert sum(x*x for _, x in states(Q, ev)) == F(2)**(n-3)*N
print('F-a: tr Q^2 = 2^(n-2) (Q,Q) on the exterior object, 2^(n-3) (Q,Q) on each half, (Q,Q) = 1/(d-1) + 1/e')
Q = charges(2, 3); print('     Standard Model: (Q,Q) =', sum(x*x for x in Q), '; one generation', sum(x*x for _, x in states(Q, True)), '; three', 3*sum(x*x for _, x in states(Q, True)))
def qgen(d, e, sgn, even=None):
    Q = charges(d, e); k = [q**(sgn*w) for m in (d, e) for w in range(m-1, -m, -2)]
    return sp.simplify(sum(sp.prod([k[i] for i in S])*sp.Rational(x.numerator, x.denominator)**2 for S, x in states(Q, even)))
for d in range(2, 5):
    for e in range(1, 5):
        assert sp.simplify(qgen(d, e, 1)-qgen(d, e, -1)) == 0
        if d+e > 2: assert (sp.simplify(qgen(d, e, 1, True)-qgen(d, e, -1, True)) == 0) == ((d+e) % 2 == 0)
print('F-b: all states, both sides of the trace:', sp.factor(qgen(2, 3, 1)))
def qtr(sgn):
    """Trace with the weights q^(+-1) on V and q^(2, 0, -2) on W, the neutral line counting 1; sgn is the side of the trace."""
    k = [q**sgn, q**-sgn, q**(2*sgn), sp.Integer(1), q**(-2*sgn)]
    return sp.simplify(sum(sp.prod([k[i] for i in S])*sp.Rational(x.numerator, x.denominator)**2 for S, x in states(Q, True)))
left, right = qtr(1), qtr(-1)
assert left.subs(q, 1) == right.subs(q, 1) == sp.Rational(16, 3) and sp.simplify(left-right) != 0
print('F-b: one generation, category trace, one side:', sp.factor(left)); print('     the other side:', sp.factor(right), '; they differ because n = 5 is odd')
a, b = sp.symbols('a b'); print('F-c: exponent of a full turn, charge part, under the one-scale premise: 2ab/(Q,Q) =', sp.Rational(3, 2)*a*b)
for g in range(1, 7):
    assert sp.simplify(sum(q**(2*k) for k in range(g)) - q**(g-1)*(q**g-q**-g)/(q-1/q)) == 0
print('F-e: weights q^(2k) on g generations: factor q^(g-1) [g]')
c, n_, j, A, v = sp.symbols('c n j A v', positive=True)
sol = sp.solve(sp.diff(c*n_*A**2/2-j*A, A), A)[0]; I = sp.simplify(j*sol); assert sp.simplify(I-j**2/(c*n_)) == 0
assert sp.simplify(I.subs(c, j**2/(n_*v))-v) == 0
print('N3: exchange j^2/(c n); every positive value v is reached by c = j^2/(n v)')
