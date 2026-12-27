"""Forward evaluation for PREREGISTRATION.md. Measured values are comparison inputs only."""
import json
from fractions import Fraction
from math import isqrt
from pathlib import Path
from qou_substrate.constants import Q_50_DIGIT_STR  # (reference-literal ratchet)


def dec(x, n):
    """Exact fraction x rounded to n decimals."""
    k = round(x * 10**n)
    return f"{'-' if k < 0 else ''}{abs(k) // 10**n}.{abs(k) % 10**n:0{n}d}"


def root(x, n=30):
    """Square root of a fraction, rounded down to n decimals."""
    return Fraction(isqrt(x.numerator * 10 ** (2 * n) // x.denominator), 10**n)


Q0 = Fraction(Q_50_DIGIT_STR)                # proton pin, as in the 2026-12-12 audit (50 digits)
R_EXP = Fraction("-1.4598980")               # CODATA 2022 mu_p/mu_n
GA = {"lattice FLAG 2024": Fraction("1.263"), "physical PDG 2024": Fraction("1.2754")}
VUD, VUS = Fraction("0.97367"), Fraction("0.22431")   # PDG 2024 review, eqs. 67.4 and 67.18

q, qi = Q0, 1 / Q0
two, three, h = q + qi, q**2 + 1 + qi**2, q - qi
d = three / two**2
out = {"part_A": {}, "part_B": {}}
for name, w in (("q^2 = 1 form", Fraction(1)), ("q^2 form (conjecture)", q**2), ("q^-2 form", qi**2)):
    ratio = lambda G: (1 + 3 * G) / (1 - 3 * w * G)
    out["part_A"][name] = {
        "ratio at G=5/3": dec(ratio(Fraction(5) / 3), 7),
        "ratio at G=3-4/[3]": dec(ratio(3 - 4 / three), 7),
        "G needed by ratio": dec((R_EXP - 1) / (3 * (1 + w * R_EXP)), 7),
        "G needed by g_A": {k: dec(v / d, 7) for k, v in GA.items()},
        "S closing both": {k: dec(3 * (v / d) * (1 + w * R_EXP) / (R_EXP - 1), 7) for k, v in GA.items()},
    }
a = h / two
ud1, us1 = root(1 / (1 + 4 * a**2)), root(4 * a**2 / (1 + 4 * a**2))
ud2, us2 = (1 - a**2) / (1 + a**2), 2 * a / (1 + a**2)
assert ud2 == 2 / (q**2 + qi**2) and ud2**2 + us2**2 == 1
assert abs(ud1**2 + us1**2 - 1) < Fraction(1, 10**28)
for name, u, s in (("tan(theta) = 2a (conjecture)", ud1, us1), ("tan(theta/2) = a (full rotation)", ud2, us2)):
    out["part_B"][name] = {"V_ud": dec(u, 9), "V_us": dec(s, 9),
                           "V_ud rel %": dec(100 * (u / VUD - 1), 3), "V_us rel %": dec(100 * (s / VUS - 1), 3)}
Path(__file__).with_name("result.json").write_text(json.dumps(out, indent=1) + "\n")
print(json.dumps(out, indent=1))
