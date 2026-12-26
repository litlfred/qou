"""Preregistered (2026-12-26, before any hyperon mass): hyperon candidates are the proton word V^3
followed by one generation-1->2 connector, a conjugate g V g^-1 of the photon vertex V = s0 s1^-1
(N5 row, thm:lepton-seifert-cutoff-and-boson-bar-plancherel-order). Criterion: block-character
confinement chi_(2,1)(w) >= 0 on the whole interval 1 < q <= 23/20 (prop:gamma-gamma-endpoint-selection).
Placement of the connector does not matter: chi is a trace, so tr(V^a c V^b) = tr(V^3 c).
Exact: sympy rational functions; sign decided by real-root isolation, no floating point."""
import itertools
import sympy as sp

q = sp.symbols('q', positive=True)
qi = 1 / q
T1 = sp.Matrix([[q, 1], [0, -qi]])
T2 = sp.Matrix([[-qi, 0], [1, q]])
assert sp.simplify(T1 * T2 * T1 - T2 * T1 * T2) == sp.zeros(2)
assert sp.simplify((T1 - q * sp.eye(2)) * (T1 + qi * sp.eye(2))) == sp.zeros(2)
gen = {'a': T1, 'A': T1.inv(), 'b': T2, 'B': T2.inv()}
inv = {'a': 'A', 'A': 'a', 'b': 'B', 'B': 'b'}
LO, HI = sp.Integer(1), sp.Rational(23, 20)


def mat(w):
    r = sp.eye(2)
    for c in w:
        r = r * gen[c]
    return r


def nonneg_on_interval(expr):
    num, den = sp.fraction(sp.together(expr))
    p = sp.Poly(sp.expand(num * den), q)  # same sign as num/den where den != 0
    roots = [r for r in p.real_roots() if LO < r <= HI]
    pts = sorted(set([LO] + roots + [HI]))
    for x, y in zip(pts, pts[1:]):
        mid = (x + y) / 2
        if p.eval(mid) < 0:
            return False
    return p.eval(HI) >= 0


V = 'aB'
words = [''] + [''.join(t) for n in range(1, 5) for t in itertools.product('aAbB', repeat=n)]
words = [w for w in words if not any(w[i] == inv[w[i + 1]] for i in range(len(w) - 1))]
seen = {}
for g in words:
    w = V * 3 + g + V + ''.join(inv[c] for c in reversed(g))
    chi = sp.factor(sp.cancel(mat(w).trace()))
    if chi in seen:
        continue
    seen[chi] = g
    print(f"g={g or '1'}: chi_(2,1) = {chi}; confined on (1, 23/20]: {nonneg_on_interval(chi)}")
chi_p = sp.factor(sp.cancel(mat(V * 3).trace()))
print(f"control V^3: chi_(2,1) = {chi_p}; confined: {nonneg_on_interval(chi_p)}")
print(f"distinct classes: {len(seen)}")
