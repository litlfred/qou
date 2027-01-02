#!/usr/bin/env python3
"""Is C1's third singular site x = q^-2 apparent?  (bean qou-qbe9x)

Preregistered: docs/audits/2026-12-22-c1-third-site-apparent-PREREGISTRATION.md (committed first).
C1: L1 = (q^2 x - 1) s^2 - (q-1) s - (q-1),  s: x -> q x.
Exact arithmetic in Q(sqrt D), D = (q-1)(q-5); every decision is an exact rational comparison.
"""
from decimal import Decimal, localcontext
from fractions import Fraction as F
import json, hashlib, pathlib, sys
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)


def _frac_str(x: F, sig: int = 16) -> str:
    """Format an exact Fraction to `sig` significant digits via Decimal (no float64)."""
    if x == 0:
        return "0"
    neg = x < 0
    with localcontext() as ctx:
        ctx.prec = sig + 10
        s = format(Decimal(abs(x.numerator)) / Decimal(x.denominator), f".{sig}g")
    return ("-" + s) if neg else s


class QD:
    """a + b*sqrt(D) with D < 0 fixed per instance."""
    __slots__ = ("a", "b", "D")
    def __init__(s, a, b, D): s.a, s.b, s.D = F(a), F(b), F(D)
    def _c(s, o): return o if isinstance(o, QD) else QD(o, 0, s.D)
    def __add__(s, o): o = s._c(o); return QD(s.a + o.a, s.b + o.b, s.D)
    __radd__ = __add__
    def __sub__(s, o): o = s._c(o); return QD(s.a - o.a, s.b - o.b, s.D)
    def __mul__(s, o): o = s._c(o); return QD(s.a*o.a + s.D*s.b*o.b, s.a*o.b + s.b*o.a, s.D)
    __rmul__ = __mul__
    def conj(s): return QD(s.a, -s.b, s.D)
    def norm(s): return s.a*s.a - s.D*s.b*s.b          # = |z|^2 when D < 0
    def inv(s): n = s.norm(); return QD(s.a/n, -s.b/n, s.D)
    def __truediv__(s, o): return s * s._c(o).inv()
    def iszero(s): return s.a == 0 and s.b == 0

def roots(q):
    D = (q-1)*(q-5)
    # t^2 + (q-1) t + (q-1) = 0  ->  t = (-(q-1) +- sqrt(D))/2
    return QD(-(q-1)/2, F(1, 2), D), QD(-(q-1)/2, F(-1, 2), D), D

def coeffs(q, t, N):
    P = lambda s: s*s + (q-1)*s + (q-1)
    a = [QD(1, 0, t.D)]
    for n in range(1, N+1):
        tq = t * (q**n)
        a.append(a[-1] * (t*t*(q**(2*n))) / P(tq))
    return a

def residual_ok(q, t, a):
    """Every coefficient identity of L1 y = 0 holds exactly up to N."""
    for n in range(1, len(a)):
        lhs = q*q * a[n-1] * t*t * q**(2*(n-1)) - a[n]*t*t*q**(2*n) - (q-1)*a[n]*t*q**n - (q-1)*a[n]
        if not lhs.iszero(): return False
    P0 = t*t + (q-1)*t + (q-1)
    return P0.iszero()

def sqrt_upper(x):
    """Rational upper bound for sqrt(x), x > 0 rational (Newton from above, 6 steps)."""
    s = F(max(1, int(x) + 1))
    for _ in range(6): s = (s + x/s)/2
    assert s*s >= x
    return s

def decide(q, N=60):
    t1, t2, D = roots(q)
    a = coeffs(q, t1, N)
    res = residual_ok(q, t1, a)
    tinv = t1.inv()
    S = sum((a[n] * (tinv * F(1, 1)/q**n + tinv*tinv / q**(2*n)) for n in range(N+1)), QD(0, 0, D))
    # tail bound
    t_abs2 = q - 1                                   # |t|^2 = t * conj t = product of roots
    assert (t1*t2 - (q-1)).iszero()
    s = sqrt_upper(q - 1)
    # exact geometric sum over k > N:  sum s q^-k + q^-2k
    eps_sum = s * (F(1)/q**(N+1)) / (1 - F(1)/q) + (F(1)/q**(2*(N+1))) / (1 - F(1)/q**2)
    # Pi r_k with r_k <= 1/(1-eps_k) <= 1 + 2 eps_k (eps_k <= 1/2):  Pi <= 1/(1 - 2 sum eps)
    assert all(s / q**k + F(1)/q**(2*k) <= F(1, 2) for k in range(N+1, N+5))
    assert 2*eps_sum < 1
    B = 1 / (1 - 2*eps_sum)
    aN2 = a[N].norm()
    # |a_n| <= |a_N| * B for n > N;  sum_{n>N} (|t|^-1 q^-n + |t|^-2 q^-2n)
    tinv_abs_up = 1 / sqrt_lower(t_abs2)
    geo1 = (F(1) / q**(N+1)) / (1 - F(1)/q)
    geo2 = (F(1) / q**(2*(N+1))) / (1 - F(1)/q**2)
    T_over_aN = B * (tinv_abs_up*geo1 + tinv_abs_up**2 * geo2)
    T2 = aN2 * T_over_aN**2                          # T^2 = |a_N|^2 * (...)^2
    S2 = S.norm()
    return dict(q=str(q), D=str(D), N=N, residual_exact=res,
                S_abs2_float=_frac_str(S2), T2_float=_frac_str(T2),
                ell_nonzero=bool(S2 > T2), decided=bool(S2 > T2))

def sqrt_lower(x):
    """Rational lower bound for sqrt(x)."""
    u = sqrt_upper(x)
    l = x / u
    assert l*l <= x
    return l

def h1(q, N=40):
    """0<q<1: both Fuchsian solutions are x^lambda times an entire series.
    |a_n/a_{n-1}| = |t|^2 q^{2n} / |P(t q^n)|, and |P(t q^n)| >= |q-1| - |q-1| |t| q^n - |t|^2 q^{2n},
    with |t| <= tmax := sqrt(D) (the roots are real, of opposite sign, since t1 t2 = q-1 < 0)."""
    D = (q-1)*(q-5)
    tmax = sqrt_upper(D)
    num = tmax*tmax * q**(2*N)
    den = abs(q-1) - abs(q-1)*tmax*q**N - tmax*tmax*q**(2*N)
    ok = den > 0
    return dict(q=str(q), n=N, ratio_upper=_frac_str(num/den) if ok else None,
                ratio_to_zero=bool(ok and num/den < F(1, 10**6)))

if __name__ == "__main__":
    out = {"probe": "c1_third_site_apparent", "prereg": "docs/audits/2026-12-22-c1-third-site-apparent-PREREGISTRATION.md",
           "H2": [decide(F(11, 10)), decide(F(3, 2)), decide(F(2)), decide(F(3))],
           "H1": [h1(F(1, 2)), h1(F(1, 3))]}
    out["allPassed"] = all(r["residual_exact"] and r["decided"] for r in out["H2"]) and all(r["ratio_to_zero"] for r in out["H1"])
    src = pathlib.Path(__file__).read_bytes()
    out["scriptHash"] = hashlib.sha256(src).hexdigest()[:12]
    stamped = _WB.stamp_staleness_metadata(q0_stamped(
        out,
        "independent",
        reason="reads no value of q0: exact Q(sqrt D) rational-arithmetic apparent-singularity checks at abstract rational q values",
    ), script_path=__file__, engine=None, q0_anchor=False)
    p = pathlib.Path(__file__).with_name("c1-third-site-apparent.witness.json")
    p.write_text(json.dumps(stamped, indent=2) + "\n")
    print(json.dumps(stamped, indent=2))
    sys.exit(0 if out["allPassed"] else 1)
