"""Check Humbert's formula for the Bianchi orbifold H^3/PSL(2, Z[omega]) and its volume ratios.

Classical identity check only (Riley 1975; Humbert). No measured value, no mass law.
"""
from mpmath import mp, mpf, pi, zeta, psi, clsin

mp.dps = 40
v3 = mpf(3) / 2 * clsin(2, 2 * pi / 3)                 # regular ideal tetrahedron
L = (psi(1, mpf(1) / 3) - psi(1, mpf(2) / 3)) / 9      # L(2, chi_{-3})
u = 3 ** mpf("1.5") * zeta(2) * L / (4 * pi ** 2)      # Vol(H^3/PSL(2, O_3))
print("Vol(O3)          =", u)
print("Vol(4_1)/Vol(O3) =", 2 * v3 / u)
print("v3/Vol(O3)       =", v3 / u)
print("Vol(M_V)/Vol(O3) =", 4 * v3 / u)
print("Vol(M_V^3)/Vol(O3) =", 12 * v3 / u)
