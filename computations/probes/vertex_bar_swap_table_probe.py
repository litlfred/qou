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

# ---- other vertices (owner: "test the others like coulomb edge") ----
qq=q; h=q-1/q
# Coulomb cell: singular values of V=sigma_i sigma_{i+1}^-1: s^2+s^-2 = q^4+q^-4-h^2 (corpus, vertex_gram_trace)
G = q**4+q**-4-h**2
print("Coulomb cell: s^2+s^-2 is bar-even:", sp.simplify(bar(G)-G)==0)
print("  but the path length q^2 is not bar-even as a formula; the corpus norm rule uses max(q,1/q) (modulus side choice)")
# one-cell edge share z_D = q^3/(q^2+1) = q * p+
zD = q**3/(q**2+1)
print("z_D = q * p+ :", sp.simplify(zD-q*pp)==0, "; bar(z_D) = q^-1 p- :", sp.simplify(bar(zD)-pm/q)==0, "; z_D(q=1)=1/2:", zD.subs(q,1)==sp.Rational(1,2))
print("  bulk share 1/2 is bar-fixed (constant); lone-edge z_D is one-sided: ratio z_D/bar(z_D) = q^4:", sp.simplify(zD/bar(zD)-q**4)==0)
# n-p unit: proton sector pivot weight q^{+1}, neutron q^{-1} (flavour-c1 audit); Weyl reflection u<->d sends weight m -> -m
a,b = sp.symbols('a b')   # tr_{W_p}, tr_{W_n}
eps = q**-1*b - q*a
print("eps_n-eps_p with tr_Wp = tr_Wn = t:", sp.factor(eps.subs({a:sp.Symbol('t'),b:sp.Symbol('t')})), " -> -h*t, bar-odd")
print("bar swaps the two pivot weights q <-> q^-1:", sp.simplify(bar(q)-1/q)==0)
