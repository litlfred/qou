"""One rule for the electron, muon and tau words? Classes A to G of PREREGISTRATION.md.
Exact rational arithmetic, standard library. Powers are compared instead of logarithms. Measured masses are comparison data only.
"""
from fractions import Fraction as F
from math import isqrt

Q = F("1.109978582751380807591669")
H, HB = Q - 1 / Q, 1 - 1 / Q
VMU, VTAU = F("2.029883212819307"), F("2.989120282")
MU, TAU = F("206.7682827"), F("3477.23")


def trace_powers(z, q=Q):
    """Ocneanu trace of s^k, k = 0..6: tr 1 = 1, tr s = z, s^2 = h s + 1."""
    h, t = q - 1 / q, [F(1), z]
    while len(t) < 7:
        t.append(t[-2] + h * t[-1])
    return t


def quad_roots(f):
    """Roots of a quadratic given as a function, from its three coefficients."""
    c = f(F(0))
    a = (f(F(1)) + f(F(-1))) / 2 - c
    b = (f(F(1)) - f(F(-1))) / 2
    disc = b * b - 4 * a * c
    s = 10**40
    r = F(isqrt(disc.numerator * disc.denominator * s * s), disc.denominator * s)
    return [(-b + e * r) / (2 * a) for e in (1, -1)]


def power_between(x, y, lo, hi, d=1000):
    """Certify x^lo < y^d < x^hi, that is lo/d < log y / log x < hi/d."""
    return x**lo < y**d < x**hi


def show(name, tau, note=""):
    print(f"{name:58} tau/e {float(tau):12.2f}  tau/mu {float(tau / MU):9.4f}  {'covers' if abs(tau / TAU - 1) < F(1, 100) else 'fails'} {note}")


def main():
    print("measured: tau/e", float(TAU), " tau/mu", float(TAU / MU))
    print("A  electron value 0 for every k and n, since Vol = 0; 1 is needed")
    show("A  k fixed by the muon, any n", MU * VTAU / VMU)
    show("B  k fixed by the muon, any n", 1 + (MU - 1) * VTAU / VMU)
    show("B' upper bound, r(tau) <= 2 r(mu)", 1 + 2 * (MU - 1))
    print("B with k = 1, n = 2 on the muon:", float(1 + VMU / HB**2), "against", float(MU))
    for n in (2, 3, 4):
        show(f"C  n = {n} for the tau", VTAU / HB**n)
    need = [int(1000 * x) for x in (F("1.529"), F("1.530"))]
    print("D  needed log tau/log mu in (1.529, 1.530):", power_between(MU, TAU, *need))
    print("D  volume ratio", float(VTAU / VMU))
    # stretch factors: roots of x^2 - t x + 1, t = 3 and 5, bracketed
    lam = [quad_roots(lambda x, t=t: x * x - t * x + 1)[0] for t in (3, 5)]
    print("D  log stretch ratio in (1.627, 1.629):", power_between(lam[0], lam[1], 1627, 1629))
    print("D  log(tr/2) ratio in (2.259, 2.261):", power_between(F(3, 2), F(5, 2), 2259, 2261))
    print("E  muon connector has exponent sum 0, so F(mu) = 1")
    chi = (1, 1, 1 + H * H)
    print("F  characters of the muon connector over dimensions:", [float(c) for c in (chi[0], chi[1], chi[2] / 2)], "so F(mu) <= 1")
    word = lambda z: (z - H) * trace_powers(z)[4] - MU * z * trace_powers(z)[2]
    conn = lambda z: (z - H) * z - MU
    for label, f, num, den in (("word", word, 6, 2), ("connector", conn, 3, None)):
        for z in quad_roots(f):
            t = trace_powers(z)
            assert abs(f(z)) < F(1, 10**20)
            tau = (z - H) * t[num] / (z * t[2] if den else 1)
            lamb = (z - H) / z
            show(f"G  {label}, z = {float(z):.5f}", tau)
            show("G    with the framing factor", tau * lamb)
            show("G    with the inverse framing factor", tau / lamb)
    print("remainder F - Vol/hbar^2, in m_e, at the proton pin:",
          "electron 1; muon", float(MU - VMU / HB**2), "; tau", float(TAU - VTAU / HB**2), "against a leading term of", float(VTAU / HB**2))


if __name__ == "__main__":
    main()
