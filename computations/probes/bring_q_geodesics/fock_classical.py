"""Classical shear-coordinate traces on a one-holed torus cut into two ideal triangles with
edges a, b, c (exponentiated shears x = e^a, y = e^b, z = e^c, square roots u, v, w).
A curve crossing edges e, f once each has trace  u_e v_f + 1/(u_e v_f) + v_f/u_e
(Fock; Chekhov-Fock; the q = 1 case of Bonahon-Wong's quantum trace).
Checks the Fricke identity and the boundary trace. Exact (sympy, Laurent polynomials)."""
import sympy as sp
u, v, w = sp.symbols('u v w', positive=True)      # u^2 = e^a etc.
T = lambda p, r: p*r + 1/(p*r) + r/p
x, y, z = T(u, v), T(v, w), T(w, u)
F = sp.factor(sp.simplify(x**2 + y**2 + z**2 - x*y*z - 2))
print('Fricke x^2+y^2+z^2-xyz-2 =', F)
m = u*v*w
print('equals -(m^2 + m^-2) ?', sp.simplify(F + m**2 + 1/m**2) == 0)
