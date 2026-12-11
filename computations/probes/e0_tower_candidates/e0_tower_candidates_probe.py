"""e0_tower_candidates_probe — the tower factor each candidate definition of E0^(n) gives.

Bean qou-y3bm. Companion to QOU/Nuclear/E0TowerCandidateDefinitions.lean.
Exact: identities in sympy over Q(q); values as exact rationals at the proton pin
(the one square root, row L2, by integer square roots), printed as truncated decimals.
No candidate is selected; every row is reported. No measured value is used except
CAL-2 (q0) for the evaluation column.
"""
import sympy as sp
from fractions import Fraction
from math import isqrt

Q0 = Fraction("1.1099785827513808075916690956107688798744991218736")  # proton pin (2026-11-28 audit)


def dec(x: Fraction, digits: int = 20) -> str:
    """Exact decimal expansion of a rational, truncated to `digits` significant digits."""
    sign = "-" if x < 0 else ""
    x = abs(x)
    if x == 0:
        return "0"
    e = 0
    while x >= 10:
        x /= 10
        e += 1
    while x < 1:
        x *= 10
        e -= 1
    m = (x.numerator * 10 ** (digits - 1)) // x.denominator
    s = str(m)
    return f"{sign}{s[0]}.{s[1:]}e{e:+d}"


def inv_sqrt_dec(r: Fraction, digits: int = 20) -> str:
    """Exact truncated decimal of 1/sqrt(r) for a positive rational r (integer square roots)."""
    k = digits + 2
    root = isqrt((r.denominator * 10 ** (2 * k)) // r.numerator)
    return dec(Fraction(root, 10 ** k), digits)


q, t = sp.symbols("q t", positive=True)
hb = 1 - 1 / q
E0 = 1 / (q * (q - 1))
ruled = 1 / (1 - hb**2)
chi = 1 / (2 * q - 1)

checks = {
    "E0 = sum_{k>=2} t^k (t=1/q)": sp.simplify(E0 - (t**2 / (1 - t)).subs(t, 1 / q)),
    "ruled = q^2 chi_q": sp.simplify(ruled - q**2 * chi),
    "two-label total = E0*ruled": sp.simplify(sp.Rational(1, 2) / q / ((1 - 1 / (2 * q)) * (1 - 1 / q)) - E0 * ruled),
    "two-label ratio = chi_q": sp.simplify((1 / (2 * q)) / (1 - 1 / (2 * q)) - chi),
    "chi_q - hbar^2 numerator": sp.factor(sp.together(chi - hb**2)),
}
for k, v in checks.items():
    print(f"[identity] {k}: {v}")
for n in range(1, 6):
    poly = sp.expand(t**2 * (1 - t) ** (2 * n - 1))
    print(f"[level n={n}] t^3 coeff = {poly.coeff(t, 3)}")

h = Q0 - 1 / Q0
hbv = 1 - 1 / Q0
rows = [
    ("D1 constant amplitude / L_q=sqrt(hbar) / fibre (P) / Sym rank 1", 1 / (1 - hbv**2)),
    ("D2 archimedean L_q=1 (Kelvin)", 1 / (1 - hbv**2 * hbv)),
    ("D2 archimedean L_q=hbar", 1 / (1 - hbv**2 / hbv)),
    ("D2 archimedean L_q=h", 1 / (1 - hbv**2 * hbv / h**2)),
    ("D3 reported hbar^2 decay of Delta^(n): 1/(1-hbar^4)", 1 / (1 - hbv**4)),
    ("D4 Sym rank 3 (O(SU(2)))", 1 / (1 - hbv**2) ** 3),
    ("D4 Sym rank 0 (H2 etale) = order zero", Fraction(1)),
    ("L1 Legendre E/(-L) at beta=hbar (per proper tick)", 1 / (1 - (Q0**-1 * (Q0 - 1))**2)),
    ("D5 two-label grading total / E0", (1 / (2 * Q0)) / ((1 - 1 / (2 * Q0)) * (1 - 1 / Q0)) * Q0 * (Q0 - 1)),
]
print(f"\nq0 = {dec(Q0, 30)}   hbar_q^2 = {dec(hbv**2)}   chi_q = {dec(1/(2*Q0-1))}")
print(f"two-label bottom level / E0^(0) = {dec((2*Q0/(2*Q0-1)**2) * Q0 * (Q0-1))}")
base = 1 / (1 - hbv**2)
for name, f in rows:
    print(f"{name:66s} factor = {dec(f)}   vs ruled {dec((f/base - 1) * 100, 8)} %")
# L2 is 1/sqrt(1 - hbar^2), an algebraic number of degree 2: exact square root of the rational.
l2 = 1 - hbv**2
# f/base = l2/sqrt(l2) = sqrt(l2); sqrt(l2) = floor(sqrt(n * d * 10^(2k))) / (d * 10^k), exact truncation.
k = 24
sq = Fraction(isqrt(l2.numerator * l2.denominator * 10 ** (2 * k)), l2.denominator * 10 ** k)
print(f"{'L2 Legendre E(v)/E(0) at beta=hbar (per coordinate tick)':66s} factor = {inv_sqrt_dec(l2)}   vs ruled {dec((sq - 1) * 100, 8)} %")
