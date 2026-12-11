"""Exact loaders for the beta difference probes: every value is a Fraction of its recorded decimal string.

Same selection as composite_beta_error_split_probe.load / measured_set (A >= 2, AME beta- Q not estimated,
Q > 10 keV), but no mpmath and no working precision: the inputs are decimal strings, so Fractions are exact.
"""
import json, os
from fractions import Fraction

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))


def load_rows():
    w = json.load(open(os.path.join(ROOT, "computations/mass-table-comprehensive.witness.json")), parse_float=str)
    return {(r["A"], r["Z"]): r for r in w["data"]["rows"]
            if r.get("B_pred_MeV") is not None and r.get("B_AME_MeV") is not None}


def measured_set():
    ame = json.load(open(os.path.join(ROOT, "computations/data/ame2020.json")), parse_float=str)
    keep, bame = {}, {}
    for e in ame["entries"]:
        Z, A = int(e["Z"]), int(e["A"])
        if e.get("binding_energy_total_keV") is not None:
            bame[(A, Z)] = Fraction(str(e["binding_energy_total_keV"])) / 1000
        if A < 2 or e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None:
            continue
        q = Fraction(str(e["beta_decay_energy_keV"])) / 1000
        if q > Fraction(1, 100):
            keep[(A, Z)] = q
    return keep, bame


def F(x):
    return Fraction(str(x))


def median(xs):
    s = sorted(xs); n = len(s)
    return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2


def show(x, sig=5):
    """Decimal display of an exact rational to `sig` significant digits (integer arithmetic only, like mpmath.nstr)."""
    x = Fraction(x)
    if x == 0:
        return "0.0"
    sign = "-" if x < 0 else ""
    x = abs(x)
    e = 0
    while Fraction(10) ** e > x:
        e -= 1
    while Fraction(10) ** (e + 1) <= x:
        e += 1
    m = round(x / Fraction(10) ** (e - sig + 1))
    if m >= 10 ** sig:
        m //= 10
        e += 1
    d = str(m)
    if e < -4 or e >= sig:
        frac = d[1:].rstrip("0")
        return f"{sign}{d[0]}{'.' + frac if frac else ''}e{e:+d}".replace("e+", "e+").replace("e-0", "e-")
    if e >= 0:
        ip, fp = d[: e + 1], d[e + 1:]
    else:
        ip, fp = "0", "0" * (-e - 1) + d
    fp = fp.rstrip("0")
    return f"{sign}{ip}.{fp if fp else '0'}"


def signed_sqrt(x, digits=30):
    """sign(x) * sqrt(|x|) as a rational within 10^-digits (integer square root: a closed-form cut at display)."""
    from math import isqrt
    x = Fraction(x)
    s = -1 if x < 0 else 1
    x = abs(x)
    scale = 10 ** digits
    return s * Fraction(isqrt(x.numerator * scale * scale // x.denominator), scale)
