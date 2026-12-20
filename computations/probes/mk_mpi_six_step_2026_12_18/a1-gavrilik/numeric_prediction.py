"""A1 numeric: preregistered prediction F1 (and the reported variants) for m_eta from Gavrilik q-GMO + [3][4] at real q0.

Exact form (bean qou-sdx0): every quantity is built in Q(q0)(sqrt(...)) with sympy, using the
q0 decimal and the measured masses as exact rationals from the input table below, and is
evaluated only at the end (`ev`, 40 digits). Every output is a forward evaluation at q0 (or at the
stated comparison q); nothing inverts a measured value.
"""
from sympy import Rational, sqrt, cos, pi, Abs

# --- empirical input table (exact decimals; PDG / FLAG) ---
Q0 = Rational("1.1099785827513808076")
M_PI_PM = Rational("139.57039")
M_PI_0 = Rational("134.9768")
M_K_PM = Rational("493.677")
M_ETA = Rational("547.862")
FK_OVER_FPI = Rational("1.1932")


def ev(x, n=40):
    return x.evalf(n)


def nstr(x, n):
    return str(x.evalf(n))


def qi(n, q):
    return (q**n - q**(-n)) / (q - 1 / q)


def eta_sq_ratio(x, R):  # Gavrilik eq.20 solved, x=[2]
    three = x * x - 1
    return (2 * x * R - (2 * x - three)) / three


two, three, four = qi(2, Q0), qi(3, Q0), qi(4, Q0)
R = three * four
print("[2],[3],[4] at q0:", ev(two), ev(three), ev(four))
print("R=[3][4] =", ev(R), " measured mK±²/mπ±² =", ev((M_K_PM / M_PI_PM) ** 2))


def report(tag, r2, mpi):
    m = sqrt(r2) * mpi
    dev = (m - M_ETA) / M_ETA * 100
    print(f"{tag:58s} m_eta^2/m_pi^2={nstr(r2,12):>16s}  m_eta={nstr(m,10):>12s} MeV  dev={nstr(dev,6):>9s} %")
    return dev


print("\n--- PRIMARY (preregistered) ---")
d1 = report("F1  q-GMO(q0) + [3][4], m_pi±", eta_sq_ratio(two, R), M_PI_PM)
print("\n--- reported variants (not decisive) ---")
report("F1' same, m_pi0 scale", eta_sq_ratio(two, R), M_PI_0)
r_lin = (2 * two * sqrt(R) - (2 * two - three)) / three
report("F2  linear-mass eq.(2) at q0", r_lin**2, M_PI_PM)
x5 = 2 * cos(pi / 5)
report("F3  eq.20 at q=e^{i pi/5} ([2]=phi), R=[3][4](q0)", eta_sq_ratio(x5, R), M_PI_PM)
d0 = report("F0  q=1 GMO, R=[3][4](q0)", eta_sq_ratio(Rational(2), R), M_PI_PM)
report("F1m q-GMO(q0), measured R (charged)", eta_sq_ratio(two, (M_K_PM / M_PI_PM) ** 2), M_PI_PM)
report("F0m q=1 GMO, measured R (charged)", eta_sq_ratio(Rational(2), (M_K_PM / M_PI_PM) ** 2), M_PI_PM)

# D1: eq.21 f_K/f_pi at q0, a forward evaluation compared with FLAG (no solve)
fk = sqrt(two / (2 * (2 * two - three)))
print("\n[D1] eq.21 f_K/f_pi at q0 =", ev(fk), " vs FLAG", nstr(FK_OVER_FPI, 5))
print("\nVERDICT F1:", "PASS" if ev(Abs(d1)) <= Rational("3.5") else "FAIL",
      "| informative (closer than q=1 GMO)?", bool(ev(Abs(d1)) < ev(Abs(d0))))
