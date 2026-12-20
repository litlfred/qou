"""Tower amplitude readings (preregistered in PREREGISTRATION.md). Exact rationals throughout.

q is the 50-digit q_0 string (the value q_at(50) rendered), read as a Fraction. Each weight w(n)
and each power x^n is an exact rational rounded to the dyadic grid 2^-P (P = 640) before the
truncated sum (n < N = 200); the rounding error of a whole tower is below 2 N 2^-P (about 1e-190),
far under the 12 rendered digits and the 0.1% hit window. Hits are decided exactly."""
import json
from fractions import Fraction
from math import factorial, comb, floor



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


P = 640
def rd(x): return Fraction(floor(x * 2 ** P), 2 ** P)

q = Fraction("1.1099785827513808075916690956107688798744991218736")
x = (1 - 1 / q) ** 2
F_need = Fraction("1.013512316360028480706182511051948797779")  # audit 2026-12-08; comparison only
T_w = 1 / (1 - x)
T_need = T_w * F_need
N = 200
def qn(n): return (q ** n - q ** -n) / (q - 1 / q)
FAC = [Fraction(1)]
for k in range(1, N): FAC.append(rd(FAC[-1] * qn(k)))
W = {
 "1 (wired)": lambda n: Fraction(1), "n+1": lambda n: Fraction(n + 1), "[n+1]": lambda n: qn(n + 1),
 "[n+1]^2": lambda n: qn(n + 1) ** 2, "q^n": lambda n: q ** n, "q^-n": lambda n: q ** -n,
 "q^2n": lambda n: q ** (2 * n), "2^n": lambda n: Fraction(2) ** n, "1/[n]!": lambda n: 1 / FAC[n],
 "1/n!": lambda n: Fraction(1, factorial(n)), "[n]": lambda n: qn(n) if n else Fraction(1),
 "n (n>=1, 1 at 0)": lambda n: Fraction(max(n, 1)), "Catalan": lambda n: Fraction(comb(2 * n, n), n + 1),
}
WV = {name: [rd(w(n)) for n in range(N)] for name, w in W.items()}
def tower(name, xx, odd=False):
    p, s = Fraction(1), Fraction(0)
    for n in range(N):
        if not odd or n % 2 == 1 or n == 0: s += rd(WV[name][n] * p)
        p = rd(p * xx)
    return s
def off(T): return (T / T_need - 1) * 100
def row(name, xx, odd):
    T = tower(name, xx, odd)
    return dict(name=name + (" odd-only" if odd else ""), T=sig(T, 12), F=sig(T / T_w, 10),
                off_Tneed_pct=sig(off(T), 6)), T
rows, hits = [], []
for name in W:
    for odd in (False, True):
        d, T = row(name, x, odd); rows.append(d)
        if abs(off(T)) < Fraction(1, 10): hits.append(d["name"])
decoy = []
for c in ("0.5", "0.7", "1.3", "1.5", "2"):
    for name in W:
        for odd in (False, True):
            decoy.append(abs(off(tower(name, x * Fraction(c), odd))) < Fraction(1, 10))
out = dict(q0=sig(q, 20), x=sig(x, 12), T_wired=sig(T_w, 12), T_need=sig(T_need, 12), N=len(rows),
           hits=hits, decoy_hit_rate=sig(Fraction(sum(decoy), len(decoy)), 4), rows=rows)
json.dump(out, open("computations/probes/tower_amplitude/result.json", "w"), indent=1)
for r in rows: print(r["name"].ljust(28), r["F"].ljust(14), r["off_Tneed_pct"])
print("hits:", out["hits"], "decoy rate", out["decoy_hit_rate"], "N", len(rows))
