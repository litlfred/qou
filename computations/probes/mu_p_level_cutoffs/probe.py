"""What each level cutoff already in the theory does to the muon and proton laws. Preregistration: PREREGISTRATION.md.
Exact rational arithmetic, standard library. Decimal strings are external constants.
"""
from fractions import Fraction as F

Q = F("1.109978582751380807591669")
P = 1 / Q
HB = 1 - P
GAP = F("2.11e-7")  # comparison only, never an input
E_2PI = F("535.49165552476473650305")  # exp(2 pi)
E_2VOL = F("57.96077134760086851720")  # exp(2 Vol(4_1))
MP = F("1836.152673")  # proton pin
PLANCK = F("2.4e22")  # electron Compton length / SI Planck length, rem:spacetime-length-distance-layers


def log_floor(x):
    """Largest n with q^n <= x."""
    n = 0
    while Q ** (n + 1) <= x:
        n += 1
    return n


def degree_loss(n):
    return P**n * (1 + n * HB)


def square_loss(n):
    return 2 * P**n - P ** (2 * n)


def main():
    assert degree_loss(7) == 1 - HB**2 * sum((n + 1) * P**n for n in range(7))
    assert square_loss(7) == 1 - HB**2 * sum(P ** (a + b) for a in range(7) for b in range(7))
    s = log_floor(E_2VOL)
    r = log_floor(E_2PI)
    g = log_floor(PLANCK)
    k = int(1 / HB)
    rows = [("1 block energies of H_3", [3]), ("2 lepton ladder", [3]), ("3 genus ideal u^5", [5]), ("4 RT level 4", [5]),
            ("5 torus knots m+n<=9", [9]), ("6 RT level 9", [10]), ("7 steps per Planck time", [k, k + 1]),
            ("8 smallest term, 2Vol/log q", [s]), ("9 matched root, 2pi/log q", [r, r + 1]), ("10 Planck length", [g])]
    print(f"{'cutoff':30} {'N':>4} {'loss, degree':>13} {'/gap':>10} {'loss, square':>13} {'/gap':>10}")
    for name, ns in rows:
        for n in ns:
            d, sq = degree_loss(n), square_loss(n)
            print(f"{name:30} {n:4d} {float(d):13.3e} {float(d/GAP):10.2e} {float(sq):13.3e} {float(sq/GAP):10.2e}")
    # m_p = 2 (M F - 6): losing a share d of M loses d (1 + 12/m_p) of m_p.
    print(f"\nProton: same share times 1 + 12/m_p = {float(1 + 12/MP):.5f}")


if __name__ == "__main__":
    main()
