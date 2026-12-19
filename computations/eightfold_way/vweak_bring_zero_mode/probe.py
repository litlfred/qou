"""Selection-hazard probe for the v_weak Bring zero-mode premise (qou-vewd). See PREREGISTRATION.md.

Exact arithmetic throughout (strangler qou-sdx0, owner card 2026-12-18 "Exact where possible"):
  * q0 and every q-number are exact rationals (fractions.Fraction);
  * pi enters only through a certified rational bracket PI_LO < pi < PI_HI from Machin's formula
    (alternating series, so consecutive partial sums bracket each arctan: a closed-form remainder);
  * each cubic root is a certified rational cut: an interval [a, b] with an exact sign change of the
    cubic, the root count on each piece proved below (Descartes + monotonicity), bisected over Q;
  * the measured value enters only the final comparison, from the labelled MEASURED table.
No floating point and no working precision anywhere; decimals are only printed.
"""
from decimal import Decimal, localcontext
from fractions import Fraction as Fr

# --- Inputs -------------------------------------------------------------------------------------
# Calibration anchor (CAL): the proton pin q0, an exact decimal rational.
CALIBRATION = {"q0": Fr("1.10997858275138080759")}
# Measured values, used ONLY at the final comparison step (never inside a root or a premise).
MEASURED = {
    "v_weak_GeV": Fr("246.21965"),     # Fermi-constant vev
    "m_p_GeV": Fr("0.938272088"),      # proton mass
    "sigma_rel": Fr(267, 10**9),       # 1 sigma relative uncertainty of v_weak / m_p
}

CUT_WIDTH = Fr(1, 10**40)  # width of every certified root interval


def arctan_inv_bracket(k: int, terms: int) -> tuple[Fr, Fr]:
    """arctan(1/k) lies between consecutive partial sums of its alternating series."""
    s, prev = Fr(0), Fr(0)
    for j in range(terms + 1):
        prev = s
        s += Fr((-1) ** j, (2 * j + 1) * k ** (2 * j + 1))
    return min(s, prev), max(s, prev)


def pi_bracket(terms: int = 80) -> tuple[Fr, Fr]:
    a5 = arctan_inv_bracket(5, terms)
    a239 = arctan_inv_bracket(239, terms)
    return 16 * a5[0] - 4 * a239[1], 16 * a5[1] - 4 * a239[0]


PI_LO, PI_HI = pi_bracket()
assert Fr(0) < PI_HI - PI_LO < Fr(1, 10**100)

q = CALIBRATION["q0"]


def qi(n: int) -> Fr:
    return (q**n - q**(-n)) / (q - 1 / q)


T = q * qi(4) * qi(6) * qi(8)
hb = 1 - 1 / q
meas = MEASURED["v_weak_GeV"] / MEASURED["m_p_GeV"]
SIG = MEASURED["sigma_rel"]


def sign_a_pi_b(A: Fr, B: Fr) -> int:
    """Certified sign of A*pi + B from the rational bracket of pi."""
    lo, hi = sorted((A * PI_LO + B, A * PI_HI + B))
    if lo > 0:
        return 1
    if hi < 0:
        return -1
    raise ArithmeticError("pi bracket too wide to certify a sign")


class Cubic:
    """f(x) = x^3 - C x^2 - s H x + s H hb^2 with C = TD + p/pi, H = h/pi (p, h, TD rational).
    pi*f(x) = A(x)*pi + B(x), A = x^3 - TD x^2, B = -p x^2 - s h x + s h hb^2."""

    def __init__(self, s: int, TD: Fr, p: Fr, h: Fr):
        self.s, self.TD, self.p, self.h = s, TD, p, h

    def sign(self, x: Fr) -> int:
        A = x**3 - self.TD * x**2
        B = -self.p * x**2 - self.s * self.h * x + self.s * self.h * hb**2
        return sign_a_pi_b(A, B)


def rational_cut(f: Cubic, a: Fr, b: Fr) -> tuple[Fr, Fr]:
    """Exact sign-change halving over Q: [a, b] keeps a certified sign change of f."""
    fa, fb = f.sign(a), f.sign(b)
    assert fa * fb < 0
    while b - a > CUT_WIDTH:
        m = (a + b) / 2
        fm = f.sign(m)
        if fm == 0:
            return m, m
        if fm == fa:
            a = m
        else:
            b = m
    return a, b


def positive_roots(s: int, TD: Fr, p: Fr, h: Fr) -> list[tuple[Fr, Fr]]:
    """Every positive root of x^3 - C x^2 - sH x + sH hb^2 = 0, each as a certified rational cut."""
    if h == 0:
        # f = x^2 (x - C): the only positive root is C = TD + p/pi itself.
        return [tuple(sorted((TD + p / PI_LO, TD + p / PI_HI)))]
    f = Cubic(s, TD, p, h)
    X = Fr(1000)
    # On [1, oo): f/x^2 = x - C - sH/x + sH hb^2/x^2 has derivative >= 1 - H(1 + 2hb^2) > 0,
    # so at most one root there; H(1 + 2hb^2) < 1 is checked exactly (H <= h/PI_LO).
    assert h / PI_LO * (1 + 2 * hb**2) < 1
    assert f.sign(Fr(1)) < 0 < f.sign(X)
    roots = [rational_cut(f, Fr(1), X)]
    if s == 1:
        # Descartes: signs (+,-,-,+) give at most 2 positive roots; f(0) = H hb^2 > 0 > f(1)
        # puts the second in (0, 1).
        assert f.sign(Fr(0)) > 0
        roots.insert(0, rational_cut(f, Fr(0), Fr(1)))
    else:
        # s = -1: on [0, 1], f <= -(C-1)x^2 + Hx - H hb^2 <= H^2/(4(C-1)) - H hb^2 < 0 iff
        # H < 4 (C-1) hb^2, i.e. h < 4 hb^2 ((TD-1) pi + p): no root in (0, 1].
        assert TD > 1 and h < 4 * hb**2 * ((TD - 1) * PI_LO + p)
    return roots


def nstr(x: Fr, n: int) -> str:
    """n significant digits, correctly rounded from an exact rational (mpmath nstr layout)."""
    with localcontext() as ctx:
        ctx.prec = n
        d = Decimal(x.numerator) / Decimal(x.denominator)
    if d == 0:
        return "0.0"
    e = d.adjusted()
    sign = "-" if d < 0 else ""
    digits = str(abs(d).scaleb(-e).quantize(Decimal(1).scaleb(1 - n))).replace(".", "")
    digits = digits.rstrip("0") or "0"
    if -5 < e < n:
        if e >= 0:
            ip, fp = digits[: e + 1].ljust(e + 1, "0"), digits[e + 1:]
        else:
            ip, fp = "0", "0" * (-e - 1) + digits
        return f"{sign}{ip}.{fp or '0'}"
    mant = digits[0] + ("." + digits[1:] if len(digits) > 1 else ".0")
    return f"{sign}{mant}e{'+' if e > 0 else ''}{e}"


def mid(cut: tuple[Fr, Fr]) -> Fr:
    return (cut[0] + cut[1]) / 2


def rel_dev(cut: tuple[Fr, Fr]) -> tuple[Fr, Fr]:
    return cut[0] / meas - 1, cut[1] / meas - 1


def within(cut: tuple[Fr, Fr], tol: Fr) -> bool:
    lo, hi = rel_dev(cut)
    inside_lo, inside_hi = abs(lo) < tol, abs(hi) < tol
    if inside_lo != inside_hi:
        raise ArithmeticError("root interval straddles a tolerance edge")
    return inside_lo


rows = []
D_CHOICES = (("1", Fr(1)), ("[2]/2", qi(2) / 2), ("[2]", qi(2)))
for s in (-1, 1):
    for n in (1, 2, 3, 4, 6):
        for g in (2, 3, 4, 5, 6):
            for dname, D in D_CHOICES:
                for hon in (0, 1):
                    p = Fr(n * g, 4 * (g - 1))          # P = p / pi = n g / (4 pi (g-1))
                    h = qi(2) / 8 if hon else Fr(0)     # H = h / pi = [2] / (8 pi)
                    pos = positive_roots(s, T * D, p, h)
                    # The zero-mode branch Nv ~ T D + P is the largest positive root (the others
                    # are O(H hb^2) ~ 1e-3); it is the one compared with the measurement.
                    best = pos[-1] if pos else None
                    rows.append((s, n, g, dname, hon, pos, best))

shipped = [r for r in rows if r[:5] == (-1, 3, 4, "[2]/2", 1)][0]
print("shipped positive roots:", [nstr(mid(r), 15) for r in shipped[5]])
print("shipped Nv", nstr(mid(shipped[6]), 15), "rel dev vs meas (final comparison only)",
      nstr(mid(rel_dev(shipped[6])), 5))
print("variants:", len(rows), " with positive root:", sum(1 for r in rows if r[5]))
for tol, name in ((SIG, "1 sigma 267 ppb"), (Fr(1, 10**6), "1e-6"), (Fr(1, 10**4), "1e-4"),
                  (Fr(1, 10**3), "1e-3")):
    hits = [r for r in rows if r[6] is not None and within(r[6], tol)]
    print(f"within {name}: {len(hits)}")
    if len(hits) <= 12:
        for r in hits:
            print("   s,n,g,D,H =", r[:5], nstr(mid(rel_dev(r[6])), 4))
