"""Wick-paired lifts of the 6 in m_p/m_e = 2(M F_Bor - 6): size test (scope a).

Audit: docs/audits/2026-12-11-mu-p-wick-paired-lift.md
Lean (sign only): QOU/BraidsAndKnots/MuPWickPairedLift.lean

q0 is the proton pin, used as given. The needed shift 6 -> 6 - 2.2388e-4 is the
measured diagnostic of docs/audits/2026-12-05-mu-p-positive-dressing-no-go.md;
it is used only for the comparison column, never to choose a candidate.
Closed forms only, mpmath 40 dps, no float64.
"""
from mpmath import mp, mpf, sqrt, sin, pi

mp.dps = 40
Q_PROTON_PIN = mpf("1.1099785827513808076")
NEEDED = mpf("2.2388e-4")  # 6 - S needed at the pin (diagnostic, 2026-12-05 audit)


def qint_sq(n, w):
    """[n]^2 as a function of w = q + 1/q - 2: prod_{k=1}^{n-1} (w + 4 sin^2(pi k/n))."""
    r = mpf(1)
    for k in range(1, n):
        r *= w + 4 * sin(pi * k / n) ** 2
    return r


def wick(fsq, w):
    """S with S^2 = f(w) f(-w), given f^2 as a function of w."""
    return sqrt(sqrt(fsq(w) * fsq(-w)))


def main():
    q = Q_PROTON_PIN
    w = q + 1 / q - 2
    print("w =", w, " w^2 =", w ** 2, " needed coeff =", NEEDED / w ** 2)
    rows = {
        "C  [2][3] (unpaired, 2026-12-05 lift C)": sqrt(qint_sq(2, w) * qint_sq(3, w)),
        "W1 Wick pair of [2][3]": wick(lambda x: qint_sq(2, x) * qint_sq(3, x), w),
        "W3 Wick pair of 2[3] (lift E, E_Z 6)": 2 * wick(lambda x: qint_sq(3, x), w),
        "W2 6 Conway(3_1) Conway(4_1) = 6(1-w^2)": 6 * (1 - w ** 2),
    }
    for name, s in rows.items():
        print(f"{name}: S = {mp.nstr(s, 20)}  S-6 = {mp.nstr(s - 6, 6)}  (6-S)/needed = {mp.nstr((6 - s) / NEEDED, 4)}")


if __name__ == "__main__":
    main()
