"""Exact check of the photon mode norm 1/(2 omega) (see PREREGISTRATION.md).

Sympy rationals and symbols only; no floats, no quadrature, no measured value.
"""
import sympy as sp

w, al, pi_, t = sp.symbols("omega alpha pi t", positive=True)
I = sp.I

# P3 / P1 / P2 on truncated Fock matrices: a = sqrt(2w) * annihilator, Q = (a + a*)/(2w),
# P = (a - a*)/(2i). The vacuum entry of a product of two operators is exact once n >= 3.
def check(n):
    b = sp.zeros(n, n)
    for k in range(1, n):
        b[k - 1, k] = sp.sqrt(k)
    bd = b.T
    a = sp.sqrt(2 * w) * b
    ad = sp.sqrt(2 * w) * bd
    Q = (a + ad) / (2 * w)
    P = (a - ad) / (2 * I)
    comm = sp.simplify((Q * P - P * Q)[0, 0])
    ladder = sp.simplify((a * ad - ad * a)[0, 0])
    q2 = sp.simplify((Q * Q)[0, 0])
    p2 = sp.simplify((P * P)[0, 0])
    h2 = sp.simplify((P * P + w**2 * Q * Q)[0, 0])
    return comm, ladder, q2, p2, h2

out = []
for n in (3, 4, 6):
    comm, ladder, q2, p2, h2 = check(n)
    out.append(f"n={n}: [Q,P]_00={comm}  [a,a*]_00={ladder}  <Q^2>={q2}  <P^2>={p2}  <2H>={h2}")
    assert comm == I and ladder == 2 * w
    assert sp.simplify(4 * w**2 * q2 - 2 * w) == 0, "P1"
    assert sp.simplify(4 * p2 - 2 * w) == 0 and sp.simplify(h2 - w) == 0, "P2"

# P4: assembly of the Bethe prefactor.
T, N, rho = sp.Rational(2, 3), 1 / (2 * w), w**2 / (2 * pi_**2)
e2 = 4 * pi_ * al
G0 = sp.simplify(e2 * T * rho * N)
out.append(f"P4: G0 = {G0}  (target 2*alpha*omega/(3*pi))")
assert sp.simplify(G0 - 2 * al * w / (3 * pi_)) == 0
G0_noN = sp.simplify(e2 * T * rho)
out.append(f"P4: without N (N = 1), G0 = {G0_noN} = (4*alpha/(3*pi)) * omega^2: prefactor doubled")
assert sp.simplify(G0_noN / w**2 - 4 * al / (3 * pi_)) == 0

# P5: heat transform of the density, with the true pi.
rho_true = w**2 / (2 * sp.pi**2)
lap = sp.integrate(rho_true * sp.exp(-t * w**2), (w, 0, sp.oo))
out.append(f"P5: int rho e^(-t w^2) dw = {sp.simplify(lap)}")
assert sp.simplify(lap - (4 * sp.pi * t) ** sp.Rational(-3, 2)) == 0

print("\n".join(out))
print("P1 P2 P3 P4 P5: all hold")
