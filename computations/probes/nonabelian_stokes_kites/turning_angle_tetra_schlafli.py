"""Coordinator input (b): turning-angle CONSTRUCTION (q-triangle-visuals-2026-11-29).
H = (q - 1/q)^2. Regular compact hyperbolic tetrahedron with face angle alpha = pi - theta,
2cos(theta) = -(1+H): cosh(edge) = (1+H)/(1-H), cos(dihedral) = (1+H)/(3+H).
Volume by Schlafli: dV = -(1/2) sum_e l_e dbeta_e = -3 l dbeta, V(H=0) = 0 (flat).
Exact series in sqrt(H) (sympy) + one 50-dps mpmath quadrature to the ideal endpoint H=1.
Also: check that tr rho_(2,1)(L) = -(1+H), i.e. the same theta as the 2-dim Hecke block.
"""
import sympy as sp, mpmath as mp
q = sp.symbols('q', positive=True); s = sp.symbols('s', positive=True)  # s = sqrt(H)
H = s**2
print('tr rho(L) + (1+H) at H=(q-1/q)^2 :',
      sp.simplify(-(q**4 - q**2 + 1)/q**2 + 1 + (q - 1/q)**2))
ell = sp.acosh((1 + H)/(1 - H)); beta = sp.acos((1 + H)/(3 + H))
integrand = sp.series(-3*ell*sp.diff(beta, s), s, 0, 8).removeO()   # dV/ds
V = sp.integrate(sp.expand(integrand), (s, 0, s))
print('V(H) =', sp.simplify(sp.expand(V)), '+ O(H^4)   (s = sqrt(H))')
with mp.workdps(max(50, mp.mp.dps)):
    f = lambda x: -3*mp.acosh((1 + x)/(1 - x))*mp.diff(lambda y: mp.acos((1 + y)/(3 + y)), x)
    Vid = mp.quad(f, [0, mp.mpf('0.5'), mp.mpf('0.9'), mp.mpf('0.99'), 1])  # exact breakpoints, no float64
    print('V(H->1) by Schlafli quadrature =', mp.nstr(Vid, 30))
    print('Cl2(pi/3) (regular ideal)       =', mp.nstr(mp.clsin(2, mp.pi/3), 30))
