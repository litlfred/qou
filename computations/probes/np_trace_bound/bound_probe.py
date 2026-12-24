"""Evaluate the upper bound c/(1 - x) on the n-p cell (see PREREGISTRATION.md). Comparison only."""
import json
from fractions import Fraction as F
from pathlib import Path

# Decimal inputs of the scored row (ACCURACY.md section 1; CODATA 2022), held as exact rationals.
q = F("1.109978582751380808")
m_e = F("0.51099895069")
measured = F("1.29333251")

h, x = q - 1 / q, (1 - 1 / q) ** 2
c = q**2 * (q + 1 / q)
wired = c / (1 - x) * (1 - h**4 * (h**2 + 3) / 3) * m_e
bound = c / (1 - x) * m_e


def dec(r, n=9):
    s = round(r * 10**n)
    return f"{'-' if s < 0 else ''}{abs(s) // 10**n}.{abs(s) % 10**n:0{n}d}"


out = {
    "wired_MeV": dec(wired),
    "upper_bound_MeV": dec(bound),
    "measured_MeV": dec(measured),
    "wired_percent": dec(100 * (wired / measured - 1), 4),
    "upper_bound_percent": dec(100 * (bound / measured - 1), 4),
    "bound_below_measured": bound < measured,
}
Path(__file__).with_name("result.json").write_text(json.dumps(out, indent=2) + "\n")
print(json.dumps(out, indent=2))
