"""Rational network form of the hinge flip (weights printed by flip_energy_exact.py) and the harmonic interior
values used in Lean MathlibExt/Electrical/FacetSqrt3FlipEnergy.lean. Pure rational-function algebra in q."""
import sympy as sp
q, f0, f1, f2, f3, x4, x5 = sp.symbols('q phi0 phi1 phi2 phi3 x4 x5')
v = [f0, f1, f2, f3, x4, x5]
Wc = {(0,1): 1/q, (0,2): q, (1,2): 2, (1,3): q, (2,3): 1/q}
Wf = {(0,1): -1/q, (0,2): -q, (0,4): 2*(q**2+q+1)/q, (1,3): -q, (1,4): 2*(q+1)/q**2, (1,5): 2*q*(q+1),
      (2,3): -1/q, (2,4): 2*q*(q+1), (2,5): 2*(q+1)/q**2, (3,5): 2*(q**2+q+1)/q, (4,5): 2}
E = lambda W: sum(w*(v[i]-v[j])**2 for (i, j), w in W.items())
Ec, Ef = E(Wc), E(Wf)
sol = sp.solve([sp.diff(Ef, x4), sp.diff(Ef, x5)], [x4, x5])
xs4, xs5 = [sp.factor(sol[x]) for x in (x4, x5)]
print("x4* =", xs4); print("x5* =", xs5)
lam = 2*q**2/(q**4+2*q**3+q**2+2*q+1); ell = f1+f2-f0-f3
print("Ec - Ef(x*) - lam*ell^2 =", sp.simplify(Ec - Ef.subs({x4: xs4, x5: xs5}) - lam*ell**2))
