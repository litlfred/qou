"""Volume that each mass law requires, at the q of the fine-structure pin. Preregistration: PREREGISTRATION.md, part 1.
Exact rational arithmetic, standard library. Measured ratios are comparison data only.
"""
from fractions import Fraction as F

VOL = F("2.02988321281930725004240510854904057188337861506060")  # Vol(4_1)
QP = F("1.109978582751380807591669")
OFF, SIG = F("0.0035e-9"), F("0.0224e-9")  # fine-structure pin over proton pin, Form C (audit 2026-12-23)
R_P, S_P = F("1836.152673426"), F("0.000000032")  # CODATA 2022
R_MU, S_MU = F("206.7682827"), F("0.0000046")


def fbor(q):
    q3 = q * q + 1 + 1 / q**2
    return (1 - (q - 1 / q) ** 4 * q3 / (q + 1 / q) ** 2) * q3 * (q + 1 / q) / q**3


def v_mu(q, r=R_MU):
    return r * (1 - 1 / q) ** 2 / VOL - 1


def v_p(q, r=R_P):
    return (r / 2 + 6) / fbor(q) * (1 - 1 / q) ** 2 / VOL - 1


def err(f, r, s, q, dq):
    """Two independent errors, combined as the sum of squares."""
    return (f(q, r + s) - f(q, r)) ** 2 + (f(q * (1 + dq), r) - f(q, r)) ** 2


def main():
    q = QP * (1 + OFF)
    m, p = v_mu(q), v_p(q)
    em, ep = (float(x) ** 0.5 for x in (err(v_mu, R_MU, S_MU, q, SIG), err(v_p, R_P, S_P, q, SIG)))
    print("volume required by each law, relative to Vol(4_1), minus 1")
    print(f"  muon law   {float(m):+.3e} +- {em:.1e}")
    print(f"  proton law {float(p):+.3e} +- {ep:.1e}")
    print(f"  difference {float(p-m):.3e}, {float(p-m)/(em**2+ep**2)**0.5:.1f} sigma")
    print(f"share c of the muon correction that the proton can feel: {float(p/m):+.4f} +- {ep/abs(float(m)):.4f}")


if __name__ == "__main__":
    main()
