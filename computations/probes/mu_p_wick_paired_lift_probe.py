"""Wick-paired lifts of the 6 in m_p/m_e = 2(M F_Bor - 6): size test (scope a).

Audit: docs/audits/2026-12-11-mu-p-wick-paired-lift.md
Lean (sign only): QOU/BraidsAndKnots/MuPWickPairedLift.lean

Exact arithmetic only (fractions.Fraction and integer square roots).
q0 is the proton pin, used as given (decimal string read as an exact rational).
The needed shift 6 -> 6 - 2.2388e-4 is the diagnostic of
docs/audits/2026-12-05-mu-p-positive-dressing-no-go.md; it is used only for the
comparison column, never to choose a candidate.

Closed forms in w = q + 1/q - 2 (squares of symmetric quantum integers factor over w):
  [2]^2 = 4 + w,   [3]^2 = (3 + w)^2.
  C : [2][3]               S^2 = (4 + w)(3 + w)^2                     (unpaired)
  W1: Wick pair of [2][3]  S^4 = (16 - w^2)(9 - w^2)^2
  W3: Wick pair of 2[3]    (S/2)^2 = 9 - w^2
  W2: 6 Conway(3_1) Conway(4_1) = 6(1 - w^2)
Roots are enclosed exactly: for rational x > 0, floor and ceil of sqrt(x) at
denominator 10^DIG are computed with math.isqrt, so every printed digit is a
rigorous bound, not a floating-point value.
"""
from fractions import Fraction as F
from math import isqrt

Q_PROTON_PIN = F("1.1099785827513808076")
NEEDED = F("2.2388e-4")  # 6 - S needed at the pin (diagnostic, 2026-12-05 audit)
DIG = 30
SCALE = 10 ** DIG


def sqrt_enclosure(x):
    """Exact rational bounds lo <= sqrt(x) <= hi with hi - lo <= 10^-DIG."""
    n = x.numerator * SCALE * SCALE
    d = x.denominator
    lo = isqrt(n // d)
    hi = lo if lo * lo * d == n else lo + 1
    return F(lo, SCALE), F(hi, SCALE)


def root4_enclosure(x):
    lo2, hi2 = sqrt_enclosure(x)
    return sqrt_enclosure(lo2)[0], sqrt_enclosure(hi2)[1]


def show(name, lo, hi):
    mid = (lo + hi) / 2
    print(f"{name}: S - 6 in [{float(lo - 6):.6e}, {float(hi - 6):.6e}]"
          f"  (6 - S)/needed ~ {float((6 - mid) / NEEDED):.4f}")


def main():
    q = Q_PROTON_PIN
    w = q + 1 / q - 2
    w2 = w * w
    print(f"w ~ {float(w):.12e}  w^2 ~ {float(w2):.12e}  needed coeff ~ {float(NEEDED / w2):.6f}")
    lo, hi = sqrt_enclosure((4 + w) * (3 + w) ** 2)
    show("C  [2][3] (unpaired, 2026-12-05 lift C)", lo, hi)
    lo, hi = root4_enclosure((16 - w2) * (9 - w2) ** 2)
    show("W1 Wick pair of [2][3]", lo, hi)
    lo, hi = sqrt_enclosure(9 - w2)
    show("W3 Wick pair of 2[3] (lift E, E_Z 6)", 2 * lo, 2 * hi)
    s = 6 * (1 - w2)
    show("W2 6 Conway(3_1) Conway(4_1) = 6(1-w^2)", s, s)


if __name__ == "__main__":
    main()
