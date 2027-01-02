"""R1, Dirac-Coulomb part: the alpha^2 Z^3 coefficient of the core-valence Coulomb
interaction, computed exactly with hydrogenic Dirac orbitals (charge 1,
fine-structure parameter x = alpha Z). Configuration-average (centroid) energy of a
closed core plus one valence electron, Grant's average-level formula. Breit is not
included here.

Exact method (owner card 2026-12-19, "Make it exact first"). Each orbital is solved
from the Dirac recursion in closed form as a function of x, with gamma =
sqrt(kappa^2 - x^2) and lambda = 1/N', and expanded to second order in x. Every
quantity is carried as v0 + v1 x^2 with exact sympy values. The x^2 shift of the
exponent gamma is handled by differentiating the closed-form integrals in their
exponents: Gamma(N) gives a harmonic number minus Euler's constant, and the radial
integral

    int_0^inf r^{P-1} e^{-c r} int_0^r t^{S-1} e^{-d t} dt dr
        = Gamma(P+S) int_0^1 s^{S-1} (c + d s)^{-(P+S)} ds

gives integrals of s^a (c+ds)^{-M} times 1, ln s or ln(c+ds), done in closed form
(binomial substitution u = c + d s, and partial fractions in s for ln s). Euler's
constant cancels and the dilogarithm term vanishes; both are asserted. The result
is a rational combination of 1, ln 2, ln 3 and ln 5. No fixed-precision arithmetic.
"""
import json
from pathlib import Path
import sys
from functools import lru_cache

from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)
from qou_substrate.witness import atomic_write_json  # writes the witness itself (I14 scriptFile)
import sympy as sp
from sympy import Rational as Q, S
from sympy.physics.wigner import wigner_3j

x = sp.symbols("x", positive=True)
s = sp.symbols("s", positive=True)
EG = sp.EulerGamma


class D:
    """v0 + v1 * eps with eps = x^2, exact entries."""

    def __init__(self, a, b=0):
        self.a = S(a)
        self.b = sp.expand(b)

    def __add__(self, o):
        o = o if isinstance(o, D) else D(o)
        return D(self.a + o.a, self.b + o.b)

    __radd__ = __add__

    def __sub__(self, o):
        o = o if isinstance(o, D) else D(o)
        return D(self.a - o.a, self.b - o.b)

    def __mul__(self, o):
        o = o if isinstance(o, D) else D(o)
        return D(self.a * o.a, self.a * o.b + self.b * o.a)

    __rmul__ = __mul__

    def inv(self):
        return D(1 / self.a, -self.b / self.a ** 2)


def gamma_d(N):
    """Gamma(N0 + N1 eps) for a positive integer N0."""
    g = sp.factorial(N.a - 1)
    return D(g, g * (sp.harmonic(N.a - 1) - EG) * N.b)


def pow_neg(y, N):
    """y^(-N) for dual y and dual N."""
    v = y.a ** (-N.a)
    return D(v, v * (-N.b * sp.log(y.a) - N.a * y.b / y.a))


def to_dual(expr):
    """expr = c0 + c2 x^2 + O(x^3), with no x^1 term; return D(c0, c2)."""
    ser = sp.expand(sp.series(sp.simplify(expr), x, 0, 3).removeO())
    assert sp.simplify(ser.coeff(x, 1)) == 0
    return D(sp.nsimplify(sp.simplify(ser.coeff(x, 0))), sp.simplify(ser.coeff(x, 2)))


def lowest_power(e):
    ser = sp.expand(sp.series(e * x ** 3, x, 0, 9).removeO())
    for k in range(9):
        if sp.simplify(ser.coeff(x, k)) != 0:
            return k - 3
    return 99


def poly_x(expr, deg=10):
    return sp.expand(sp.series(expr, x, 0, deg).removeO())


def orbital(n, kappa):
    """Hydrogenic Dirac orbital (charge 1, c = 1/x) in the form
    P = e^{-lam r} sum a_i r^{gamma+i}, Q = e^{-lam r} sum b_i r^{gamma+i}, with
    dP/dr = -kappa P/r + (2c + (W - V)/c) Q and dQ/dr = kappa Q/r - ((W - V)/c) P,
    V = -1/r. Rescaled so that P is an even series in x, then normalised and
    expanded to order x^2."""
    nr = n - abs(kappa)
    G = poly_x(sp.sqrt(kappa ** 2 - x ** 2), 10)
    Np = poly_x(sp.sqrt(nr ** 2 + 2 * nr * G + kappa ** 2), 10)
    lam = poly_x(1 / Np, 10)
    c = 1 / x
    rt = poly_x(Np / (nr + G), 10)
    u = poly_x(x / (nr + G), 10)
    Wx = poly_x(-c * u ** 2 / (rt * (1 + rt)), 10)  # W * x
    two_c_plus_Wx = 2 * c + Wx
    a, b = [x], [sp.expand(G + kappa)]
    for i in range(1, nr + 1):
        rhs0 = poly_x(lam * a[i - 1] + two_c_plus_Wx * b[i - 1], 10)
        rhs1 = poly_x(lam * b[i - 1] - Wx * a[i - 1], 10)
        inv_det = poly_x(1 / (i * (2 * G + i)), 10)
        a.append(poly_x(inv_det * ((G + i - kappa) * rhs0 + x * rhs1), 10))
        b.append(poly_x(inv_det * (-x * rhs0 + (G + i + kappa) * rhs1), 10))
    # the recursion must close at i = nr + 1 (this is the energy condition)
    for t in (lam * a[nr] + two_c_plus_Wx * b[nr], lam * b[nr] - Wx * a[nr]):
        assert poly_x(t, 6) == 0
    p = min(lowest_power(t) for t in a)
    a = [poly_x(t * x ** (-p), 4) for t in a]
    b = [poly_x(t * x ** (-p), 4) for t in b]
    Gd, lamd = to_dual(G), to_dual(lam)
    norm = D(0)
    for m, v in raw_density(a, b, a, b).items():
        N = Gd * 2 + (m + 1)
        norm = norm + to_dual(v) * gamma_d(N) * pow_neg(lamd * 2, N)
    return {"a": a, "b": b, "G": Gd, "lam": lamd, "norm": norm}


def raw_density(a1, b1, a2, b2):
    out = {}
    for i in range(len(a1)):
        for j in range(len(a2)):
            out[i + j] = out.get(i + j, 0) + a1[i] * a2[j] + b1[i] * b2[j]
    return out


_DENS = {}


def density(o1, o2):
    """Unnormalised P1P2 + Q1Q2 = e^{-(l1+l2) r} sum_m c_m r^{g1+g2+m}."""
    key = (id(o1), id(o2))
    if key not in _DENS:
        cs = {m: to_dual(v) for m, v in raw_density(o1["a"], o1["b"], o2["a"], o2["b"]).items()}
        _DENS[key] = (o1["G"] + o2["G"], o1["lam"] + o2["lam"], cs)
    return _DENS[key]


def logx(v):
    return sp.expand_log(sp.log(v), force=True)


def upow(m, lo, hi, withlog):
    """int_lo^hi u^m [ln u] du."""
    if not withlog:
        return logx(hi) - logx(lo) if m == -1 else (hi ** (m + 1) - lo ** (m + 1)) / (m + 1)
    if m == -1:
        return (logx(hi) ** 2 - logx(lo) ** 2) / 2
    return sum(sg * u ** (m + 1) * (logx(u) / (m + 1) - S(1) / (m + 1) ** 2) for sg, u in ((1, hi), (-1, lo)))


def ju(a, M, c, d, withlog):
    """int_0^1 s^a (c + d s)^(-M) [ln(c + d s)] ds, by u = c + d s."""
    tot = sum(sp.binomial(a, j) * (-c) ** (a - j) * upow(j - M, c, c + d, withlog) for j in range(a + 1))
    return sp.expand(tot / d ** (a + 1))


@lru_cache(None)
def integrals(S0, N0, c0, d0):
    c0, d0 = S(c0), S(d0)
    I0 = ju(S0 - 1, N0, c0, d0, False)
    Ilnc = ju(S0 - 1, N0, c0, d0, True)
    Ic = ju(S0 - 1, N0 + 1, c0, d0, False)
    Ids = ju(S0, N0 + 1, c0, d0, False)
    Ilns = 0  # int_0^1 s^{S0-1} ln s (c + d s)^(-N0) ds by partial fractions in s
    for t in sp.Add.make_args(sp.apart(s ** (S0 - 1) * (c0 + d0 * s) ** (-N0), s)):
        if not sp.fraction(sp.together(t))[1].has(s):
            for (m,), cf in sp.Poly(t, s).terms():
                Ilns += -cf / S(m + 1) ** 2
            continue
        k = sp.degree(sp.fraction(sp.together(t))[1], s)
        cf = sp.simplify(t * (c0 + d0 * s) ** k)
        assert not cf.has(s)
        if k == 1:
            Ilns += cf * sp.polylog(2, -d0 / c0) / d0
        else:
            # Exact geometric-sum closed form for int_0^1 [((c0+d0*s)^(-m) - c0^(-m)) / (d0*(-m)*s)] ds
            m = k - 1
            Ilns += -cf * sum(c0 ** j * upow(-j, c0, c0 + d0, False) for j in range(1, m + 1)) / (m * d0 * c0 ** (m + 1))
    return I0, sp.expand(sp.expand_log(Ilns, force=True)), Ilnc, Ic, Ids


def aint(P, Sx, c, d):
    """int_0^inf r^{P-1} e^{-c r} int_0^r t^{S-1} e^{-d t} dt dr, to order x^2."""
    N = P + Sx
    I0, Ilns, Ilnc, Ic, Ids = integrals(int(Sx.a), int(N.a), c.a, d.a)
    return gamma_d(N) * D(I0, Sx.b * Ilns - N.b * Ilnc - N.a * (c.b * Ic + d.b * Ids))


def rk(k, rho1, rho2):
    g1, c1, cs1 = rho1
    g2, c2, cs2 = rho2
    tot = D(0)
    for m1, v1 in cs1.items():
        for m2, v2 in cs2.items():
            p1, p2 = g1 + m1, g2 + m2
            tot = tot + v1 * v2 * (aint(p1 - k, p2 + (k + 1), c1, c2) + aint(p2 - k, p1 + (k + 1), c2, c1))
    return tot


def lj(kappa):
    return (kappa if kappa > 0 else -kappa - 1), Q(2 * abs(kappa) - 1, 2)


CORES = {"1s2": [(1, -1)], "ne": [(1, -1), (2, -1), (2, 1), (2, -2)]}
_ORB = {}


def get(nk):
    if nk not in _ORB:
        _ORB[nk] = orbital(*nk)
    return _ORB[nk]


def interaction(v, core):
    """Centroid core-valence Coulomb interaction of valence subshell v; every term
    carries 1/(N_v N_b) for the two orbital norms."""
    lv, jv = lj(v[1])
    tot = D(0)
    for bb in core:
        lb, jb = lj(bb[1])
        nf = (get(v)["norm"] * get(bb)["norm"]).inv()
        tot = tot + (2 * jb + 1) * nf * rk(0, density(get(v), get(v)), density(get(bb), get(bb)))
        for k in range(int(jv + jb) + 1):
            if (lv + k + lb) % 2:
                continue
            w = wigner_3j(jv, k, jb, Q(1, 2), 0, Q(-1, 2)) ** 2
            if w:
                tot = tot - (2 * jb + 1) * w * nf * rk(k, density(get(v), get(bb)), density(get(v), get(bb)))
    return tot


def centroid(core, n, l):
    subs = [(n, k) for k in ([-1] if l == 0 else [l, -l - 1])]
    num, den = D(0), 0
    for sb in subs:
        w = 2 * lj(sb[1])[1] + 1
        num = num + w * interaction(sb, CORES[core])
        den += w
    return num.a / den, num.b / den


def split_log(v):
    """ln of a positive rational as a sum over its prime factors."""
    v = S(v)
    return sum(k * sp.log(q) for q, k in sp.factorint(v.p).items()) - sum(
        k * sp.log(q) for q, k in sp.factorint(v.q).items())


def canonical(e):
    e = sp.expand(e.replace(lambda t: isinstance(t, sp.log) and t.args[0].is_Rational,
                            lambda t: split_log(t.args[0])))
    assert not e.has(EG), "Euler's constant did not cancel"
    assert not e.has(sp.polylog), "dilogarithm did not cancel"
    return sp.collect(e, [sp.log(2), sp.log(3), sp.log(5)])


def run(core, levels):
    out = {}
    for (n, l) in levels:
        e1, r1 = centroid(core, n, l)
        r1 = canonical(r1)
        out["%d%s" % (n, "spdf"[l])] = {"e1_nonrel": str(sp.nsimplify(e1)), "R1_coulomb": str(r1),
                                        "R1_coulomb_display": str(sp.N(r1, 20))}
    return out


if __name__ == "__main__":
    res = {"description": __doc__.split("\n")[0], "alpha_in_model": "none (coefficients of alpha^2 only)",
           "arithmetic": "exact (sympy); R1_coulomb is a closed form in 1, ln 2, ln 3, ln 5; the display string is for reading only",
           "lithium_like": run("1s2", [(2, 0), (2, 1)]),
           "sodium_like": run("ne", [(3, 0), (3, 1), (3, 2)])}
    atomic_write_json(
        Path(__file__).resolve().parent / "r1_coulomb.witness.json",
        _WB.stamp_staleness_metadata(q0_stamped(
            res,
            "independent",
            reason="reads no value of q0: exact symbolic Dirac-Coulomb alpha^2 Z^3 centroid coefficients",
        ), script_path=__file__, engine="sympy", q0_anchor=False),
        indent=1,
    )
