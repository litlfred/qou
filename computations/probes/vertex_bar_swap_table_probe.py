"""Exact bar-swap table for handed vertex factors. Scope (a). q0 enters only as an illustration point
(rational from the proton pin string); every identity is symbolic in q."""
import sympy as sp
q = sp.symbols('q', positive=True); k = sp.symbols('k', positive=True)
o = (q**2-1)/(q**2+1); bar = lambda f: f.subs(q, 1/q)
norm = sp.simplify(1-o**2)
W = (1+o)**-1                       # handed factor per doublet line
print("bar(1+o) = 1-o:", sp.simplify(bar(1+o)-(1-o))==0)
print("W * bar(W) = norm^-1:", sp.simplify(W*bar(W)-1/norm)==0)
print("W / bar(W) = q^-2:", sp.simplify(W/bar(W)-q**-2)==0)
print("norm = 4q^2/(q^2+1)^2 and 1-norm = ((q^2-1)/(q^2+1))^2:", sp.simplify(norm-4*q**2/(q**2+1)**2)==0, sp.simplify((1-norm)-o**2)==0)
# EM tree prefactor q and Gibbs weights p+- = q^{+-1}/[2]
x = q+1/q
pp, pm = q/x, (1/q)/x
print("bar(p+) = p-:", sp.simplify(bar(pp)-pm)==0, "; p+ + p- = 1:", sp.simplify(pp+pm-1)==0, "; p+/p- = q^2:", sp.simplify(pp/pm-q**2)==0)
print("p+ = (1+o)/2:", sp.simplify(pp-(1+o)/2)==0)
# direction test: bar-even content of the weak factor is norm^-k >= 1 for q != 1 (norm<1), so it cannot lower Q
q0 = sp.Rational('1.1099785827513808')
ov = sp.N(o.subs(q,q0),12); nv = sp.N(norm.subs(q,q0),12)
print("illustration at q0: o =",ov," norm =",nv," (1+o)^-2 =",sp.N((1+o).subs(q,q0)**-2,12)," bar-even norm^-1 =",sp.N(1/norm.subs(q,q0),12)," bar-even norm^-1/2 =",sp.N(norm.subs(q,q0)**sp.Rational(-1,2),12))
