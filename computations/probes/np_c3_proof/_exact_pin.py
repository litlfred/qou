"""Exact helpers for the np_c3_proof probes (no working-precision setting, no float arithmetic).

* VOL_LO, VOL_HI: a rational interval of width 2e-90 holding Vol(4_1) = 2 Cl2(pi/3)
  = 2 Im Li2(e^{i pi/3}); sympy's evalf carries a rigorous error bound at 100 digits.
* pin_q(F): the CAL-1 pin, i.e. the q in a rational bracket with
      2((Vol/hbar^2)|F(q)|[2][3] q^-3 - 6) = m_p/m_e   (measured-inverse by nature: the
  target is CODATA m_p/m_e, the one fitted input the paper admits). The root is located by
  halving an exact rational bracket whose end values have opposite signs, evaluated in Q
  at both ends of the Vol interval, until the bracket is narrower than 1e-60. That is a
  closed-form cut, not an iterated float.
"""
import sympy as sp
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)

q = sp.symbols("q", positive=True)
_vol = sp.N(2*sp.im(sp.polylog(2, sp.exp(sp.I*sp.pi/3))), 100)
VOL_MID = sp.Rational(str(_vol))
VOL_LO, VOL_HI = VOL_MID - sp.Rational(1, 10**90), VOL_MID + sp.Rational(1, 10**90)
MP_ME = sp.Rational(_codata_value("proton-electron mass ratio"))   # CAL-1 pin (CODATA 2022)
ME = sp.Rational("0.51099895069")       # MeV, comparison only


def show(e, n):
    return str(sp.N(e, n))


def pin_q(F, lo=sp.Rational(110, 100), hi=sp.Rational(112, 100), width=sp.Rational(1, 10**60)):
    two_three = (q + 1/q)*(q**2 + 1 + q**-2)

    def g(x, vol):
        return 2*((vol/(1 - 1/x)**2)*abs(F.xreplace({q: x}))*two_three.xreplace({q: x})/x**3 - 6) - MP_ME

    def sign(x):
        a, b = g(x, VOL_LO), g(x, VOL_HI)
        assert (a > 0) == (b > 0), "Vol interval too wide to decide the sign"
        return a > 0

    s_lo = sign(lo)
    assert s_lo != sign(hi), "no sign change on the starting bracket"
    while hi - lo > width:
        mid = (lo + hi)/2
        if sign(mid) == s_lo:
            lo = mid
        else:
            hi = mid
    return (lo + hi)/2
