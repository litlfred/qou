"""beta-offset shared-origin probe (preregistered in PREREGISTRATION.md). Exact rationals throughout.

q is the 50-digit q_0 string (the value q_at(50) rendered), read as a Fraction, so every candidate
is an exact rational. The decoys are the same 200 draws as before (random.seed(1), t = 10^(2+u));
u is a binary float, read exactly as a Fraction. Whether 10^(2+u) lies inside a candidate's 5%
window is decided by comparing (2+u)*ln 10 with certified rational brackets of ln(v/1.05) and
ln(v/0.95) (atanh series with outward rounding to a 2^-256 grid and a bounded tail); an
undecidable comparison raises instead of guessing."""
import json, random
from fractions import Fraction
from math import floor, ceil



def sig(x, n):
    """Decimal string of the exact rational x to n significant digits (round half even)."""
    x = Fraction(x)
    if x == 0:
        return "0.0"
    s = "-" if x < 0 else ""
    x = abs(x)
    e = len(str(x.numerator)) - len(str(x.denominator))
    while Fraction(10) ** e > x:
        e -= 1
    while Fraction(10) ** (e + 1) <= x:
        e += 1
    m = x / Fraction(10) ** (e - n + 1)
    q, r = divmod(m.numerator, m.denominator)
    if 2 * r > m.denominator or (2 * r == m.denominator and q % 2 == 1):
        q += 1
    if q == 10 ** n:
        q //= 10
        e += 1
    d = str(q)
    if -5 <= e < n:
        out = d[: e + 1] + "." + d[e + 1:] if e >= 0 else "0." + "0" * (-e - 1) + d
        out = out.rstrip("0")
        return s + (out + "0" if out.endswith(".") else out)
    return s + d[0] + "." + (d[1:].rstrip("0") or "0") + "e" + str(e)


P = 256
G = Fraction(1, 2 ** P)
def fl(x): return Fraction(floor(x * 2 ** P), 2 ** P)
def ce(x): return Fraction(ceil(x * 2 ** P), 2 ** P)


def _atanh2(y_lo, y_hi):
    """Bracket of 2*atanh(y) for 0 <= y_lo <= y <= y_hi < 1/2 (outward rounded)."""
    y2_lo, y2_hi = fl(y_lo * y_lo), ce(y_hi * y_hi)
    p_lo, p_hi, s_lo, s_hi, j = y_lo, y_hi, Fraction(0), Fraction(0), 0
    while p_hi > G:
        s_lo += fl(p_lo / (2 * j + 1)); s_hi += ce(p_hi / (2 * j + 1))
        p_lo, p_hi, j = fl(p_lo * y2_lo), ce(p_hi * y2_hi), j + 1
    s_hi += ce(p_hi / (1 - y2_hi))          # tail: sum_{i>=j} y^(2i+1)/(2i+1) <= y^(2j+1)/(1-y^2)
    return 2 * s_lo, 2 * s_hi


LN2 = _atanh2(Fraction(1, 3), Fraction(1, 3))


def ln(x):
    """Certified bracket (lo, hi) of ln x for a positive rational x."""
    x = Fraction(x); k = x.numerator.bit_length() - x.denominator.bit_length()
    m = x / Fraction(2) ** k
    while m >= 2: m /= 2; k += 1
    while m < 1: m *= 2; k -= 1
    m_lo, m_hi = fl(m), ce(m)
    a_lo, a_hi = _atanh2(fl((m_lo - 1) / (m_lo + 1)), ce((m_hi - 1) / (m_hi + 1)))
    l_lo, l_hi = (k * LN2[0], k * LN2[1]) if k >= 0 else (k * LN2[1], k * LN2[0])
    return l_lo + a_lo, l_hi + a_hi


q = Fraction("1.1099785827513808075916690956107688798744991218736"); hb = 1 - 1 / q; t2 = q + 1 / q
g = Fraction("1.29333") - Fraction("1.276089436"); c = Fraction("13.79") - Fraction("7.73")
r = c / g; rlo = Fraction("5.5") / g; rhi = Fraction("9.7") / g
C = {}
for k in range(1, 5): C[f'hb^-{k}'] = hb ** -k
for m in range(-6, 13): C[f'[2]^{m}'] = t2 ** m
for m in range(-40, 41): C[f'q^{m}'] = q ** m
for k in range(1, 4):
    for m in range(-3, 4): C[f'hb^-{k}[2]^{m}'] = hb ** -k * t2 ** m
TOL = Fraction(1, 20)
def hits(t): return [n for n, v in C.items() if abs(v / t - 1) < TOL]
h = hits(r)

# |v/t - 1| < 1/20  <=>  v/(21/20) < t < v/(19/20); with t = 10^z: ln(20v/21) < z ln10 < ln(20v/19).
LN10 = ln(10)
WIN = {n: (ln(v * Fraction(20, 21)), ln(v * Fraction(20, 19))) for n, v in C.items()}
def less(bracket, z):
    """Decide bracket-value < z*ln10 (z > 0) exactly from the certified brackets."""
    if bracket[1] < z * LN10[0]: return True
    if z * LN10[1] < bracket[0]: return False
    raise ArithmeticError("window edge not resolved at 2^-%d" % P)
def decoy_hit(z): return any(less(a, z) and not less(b, z) for a, b in WIN.values())

random.seed(1)
n_dec = sum(1 for _ in range(200) if decoy_hit(2 + Fraction(random.random())))
out = dict(r=sig(r, 6), range=[sig(rlo, 5), sig(rhi, 5)], ncand=len(C), hits=h, decoy_rate=n_dec / 200)
json.dump(out, open('result.json', 'w'), indent=1); print(out)
