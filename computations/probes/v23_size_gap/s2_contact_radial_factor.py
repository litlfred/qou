"""S2 of the preregistered V(2)^3 size probe (#14487): exact 0p contact radial factor.

F = <(0p)^2 L=0 | delta(r1-r2) | (0p)^2 L=0> / <(0s)^2 L=0 | delta(r1-r2) | (0s)^2 L=0>
for harmonic-oscillator orbitals (any common length b; the ratio is b-free).

Two independent constructions, both exact (sympy, no floats):
  A. spherical: coupled amplitude via Clebsch-Gordan sum over m, radial integral of R^4 r^2;
  B. Talmi/Jacobi: Cartesian orbitals in centre-of-mass X and relative r coordinates,
     contact sets r = 0, integrate over X.
"""
import json
from sympy import (Rational, sqrt, pi, exp, oo, integrate, simplify, symbols,
                   sin, conjugate, Ynm, nsimplify)
from sympy.physics.quantum.cg import CG

r = symbols('r', positive=True)
th, ph = symbols('theta phi', real=True)

# --- A: spherical, CG sum ---
Rs2 = 4 / sqrt(pi) * exp(-r**2)                      # R_{0s}^2, b = 1
Rp2 = Rational(8, 3) / sqrt(pi) * r**2 * exp(-r**2)  # R_{0p}^2
assert simplify(integrate(Rs2 * r**2, (r, 0, oo)) - 1) == 0
assert simplify(integrate(Rp2 * r**2, (r, 0, oo)) - 1) == 0
amp = simplify(sum(CG(1, m, 1, -m, 0, 0).doit()
                   * Ynm(1, m, th, ph).expand(func=True)
                   * Ynm(1, -m, th, ph).expand(func=True) for m in (-1, 0, 1)))
ang_p = integrate(integrate(simplify(amp * conjugate(amp)) * sin(th), (th, 0, pi)), (ph, 0, 2 * pi))
ang_s = integrate(integrate((1 / (4 * pi))**2 * sin(th), (th, 0, pi)), (ph, 0, 2 * pi))
F_A = nsimplify(simplify(integrate(Rp2**2 * r**2, (r, 0, oo)) * ang_p
                         / (integrate(Rs2**2 * r**2, (r, 0, oo)) * ang_s)))

# --- B: Talmi / Jacobi coordinates, contact at r = 0 ---
X = symbols('X1:4', real=True)
g = lambda v: exp(-sum(c**2 for c in v) / 2)
phi_s = lambda v: g(v) / pi**Rational(3, 4)
phi_p = lambda v, i: sqrt(2) * v[i] * g(v) / pi**Rational(3, 4)
x1 = x2 = [Xi / sqrt(2) for Xi in X]                 # x_{1,2} = (X +- r)/sqrt2 at r = 0
Psi_p = sum(phi_p(x1, i) * phi_p(x2, i) for i in range(3)) / sqrt(3)   # (0p)^2 L=0
Psi_s = phi_s(x1) * phi_s(x2)
J = lambda f: integrate(f, (X[0], -oo, oo), (X[1], -oo, oo), (X[2], -oo, oo))
F_B = simplify(J(Psi_p**2) / J(Psi_s**2))

assert F_A == F_B == Rational(5, 4), (F_A, F_B)
out = {"F_A_spherical_CG": str(F_A), "F_B_talmi_jacobi": str(F_B), "F": "5/4",
       "angular_amplitude_0p2_L0": str(amp), "prediction_window": "[1/4, 4]", "inside_window": True}
json.dump(out, open('s2-contact-radial-factor.result.json', 'w'), indent=2)
print(json.dumps(out, indent=2))
