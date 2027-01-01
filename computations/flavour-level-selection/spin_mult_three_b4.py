"""Exact certificate for test T2 of SpinMultiplicityThreeBraidNoGo (Dec 26 2026).

The B4 action on the one-cup TL4 standard module M (basis (12), (23), (34)), Kauffman
sigma_i = A + A^-1 e_i, at the flavour level r = 7: A = z^2 with z a primitive 7th root of
unity, so delta = -A^2 - A^-2 = 2cos(pi/7) at z = e^{2 pi i/7}.

Prints the characteristic polynomial of sigma1 sigma2^-1 over Q(z) and its norm to Q.
A factor of the norm with a root off the unit circle shows the eigenvalues are not roots
of unity (Galois conjugates of a root of unity are roots of unity), so sigma1 sigma2^-1
has infinite order, also projectively (its third eigenvalue is 1).
Exact algebra only; no measured input.
"""
import sympy as sp

x, z = sp.symbols("x z")
Phi = sp.cyclotomic_poly(7, z)
A, Ai = z**2, z**5
d = -(A**2 + Ai**2)
e1 = sp.Matrix([[d, 1, 0], [0, 0, 0], [0, 0, 0]])
e2 = sp.Matrix([[0, 0, 0], [1, d, 1], [0, 0, 0]])
I = sp.eye(3)
g = (A * I + Ai * e1) * (Ai * I + A * e2)
g = g.applyfunc(lambda u: sp.rem(sp.expand(u), Phi, z))
cp = sp.Poly(sp.expand(g.charpoly(x).as_expr()), x)
cp = sp.Poly([sp.rem(sp.expand(c), Phi, z) for c in cp.all_coeffs()], x)
print("charpoly over Q(z7):", cp.as_expr())
N = sp.resultant(cp.as_expr(), Phi, z)
print("norm to Q:", sp.factor(N))
for f, _ in sp.factor_list(N)[1]:
    mods = sorted({round(abs(complex(r)), 6) for r in sp.Poly(f, x).nroots()})
    print("  factor", f, "| root moduli", mods)
