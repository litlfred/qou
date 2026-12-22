"""Coordinator lead: G = rho(mu e^-1) on the (2,1) block is elliptic near h=0
(q = e^h, h = ln q), cos(theta) = 1/2 - cosh(2h). Orbit tetrahedron
(fixed point, p, Gp, G^2 p) has shape z = 1 + e^{i theta}, dihedral angles
(theta/2, pi - theta, theta/2); volume V(theta) = 2 Lambda(theta/2) - Lambda(theta).
Exact symbolic series (sympy); one 80-dps mpmath cross-check. No q0.
"""
import sympy as sp
import mpmath as mp
h, th = sp.symbols('h theta', real=True)
theta = sp.acos(sp.Rational(1, 2) - sp.cosh(2*h))
ser = sp.series(theta, h, 0, 7).removeO()
print('theta(h) =', sp.nsimplify(sp.simplify(ser)))
# Lobachevsky: Lambda'(x) = -log|2 sin x|
dV = -sp.log(2*sp.sin(th/2)) + sp.log(2*sp.sin(th))
print("V'(2pi/3) =", sp.simplify(dV.subs(th, 2*sp.pi/3)))
d2V = sp.simplify(sp.diff(dV, th).subs(th, 2*sp.pi/3))
d3V = sp.simplify(sp.diff(dV, th, 2).subs(th, 2*sp.pi/3))
print("V''(2pi/3) =", d2V, "  V'''(2pi/3) =", d3V)
dth = sp.expand(ser - 2*sp.pi/3)
Vser = sp.series(d2V/2*dth**2 + d3V/6*dth**3, h, 0, 7).removeO()
print('V(theta(h)) - Cl2(pi/3) =', sp.simplify(Vser), '+ O(h^8)')
# shape at h=0 and PSL-lift sensitivity of the naive eigenvalue reading
z0 = sp.simplify(1 + sp.exp(sp.I*2*sp.pi/3))
print('orbit shape at h=0:', z0, ' z0^2 - z0 + 1 =', sp.simplify(z0**2 - z0 + 1))
with mp.workdps(max(80, mp.mp.dps)):
    D = lambda x: mp.im(mp.polylog(2, x)) + mp.arg(1 - x)*mp.log(abs(x))
    lam = mp.exp(2j*mp.pi/3)
    print('D(-lambda) =', mp.nstr(D(-lam), 30), ' D(lambda) =', mp.nstr(D(lam), 30),
          ' ratio D(lambda)/Cl2(pi/3) =', mp.nstr(D(lam)/mp.clsin(2, mp.pi/3), 30))
    # elliptic window for real h: cosh 2h <= 3/2
    print('elliptic iff |h| <= acosh(3/2)/2 =', mp.nstr(mp.acosh(1.5)/2, 20))
