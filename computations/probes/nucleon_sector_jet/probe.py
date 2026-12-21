"""Nucleon-sector jet readings (preregistered in PREREGISTRATION.md). Exact rationals throughout:
the witness strings and q are read as Fractions; decimals are only rendered at the end."""
import json
from fractions import Fraction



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


W = json.load(open("computations/mtower-colour-fidelity.witness.json"))["data"]["pieces"]
Mp = [Fraction(s) for s in W["p"]["M_by_K"]]; Mn = [Fraction(s) for s in W["n"]["M_by_K"]]
q = Fraction("1.1099785827513808075916690956107688798744991218736"); x = (1 - 1/q)**2
inc = lambda M: [M[0]] + [M[i] - M[i-1] for i in range(1, len(M))]
ip, in_ = inc(Mp), inc(Mn); eps = [a - b for a, b in zip(in_, ip)]
T_w = 1/(1 - x); out = {"K": len(eps), "eps": [sig(e, 12) for e in eps[:8]]}
for name, idx in (("k=n+1 (Reading J)", lambda n: n), ("k=n+2 (shift backup)", lambda n: n+1), ("k=2n+1 (doubled backup)", lambda n: min(2*n, len(eps)-1))):
    base = eps[idx(0)]
    w = [eps[min(idx(n), len(eps)-1)] / base for n in range(len(eps))]
    T = sum(w[n] * x**n for n in range(len(eps)))
    out[name] = {"w1": sig(w[1], 8), "w2": sig(w[2], 8), "T": sig(T, 12), "T/T_wired": sig(T/T_w, 10)}
    print(name, out[name])
out["T_wired"] = sig(T_w, 12)
json.dump(out, open("computations/probes/nucleon_sector_jet/result.json", "w"), indent=1)
print(out["eps"])
