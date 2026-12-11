"""Exact substrate core (qou_substrate.exact): certified q₀ cut and Q(q) evaluation.

Milestone qou-sdx0 (owner, 2026-12-04: "strangle on non-exact ... all compute").
The q₀ definition is unchanged; these tests pin that the exact arithmetic
reproduces it, and that each cut is a proof (ball contains an independent
high-precision solve).
"""

from fractions import Fraction

import mpmath as mp
import pytest
from flint import arb, ctx

from qou_substrate import constants as C
from qou_substrate import exact as E


def _mp_q0(dps):
    """Independent reference: mpmath secant solve of the same identity at dps+40."""
    with mp.workdps(dps + 40):
        vol = 2 * mp.clsin(2, mp.pi / 3)
        r = mp.mpf(C.MASS_RATIO_P_E_STR)

        def f(q):
            h = q - 1 / q
            trM = (4 + h**2 - 3 * h**4 - h**6) / (h**2 + 4)
            qf3 = (q**2 + 1 + q**-2) * (q + 1 / q)
            return 2 * vol / (1 - 1 / q) ** 2 * trM * qf3 / q**3 - 12 - r

        return mp.findroot(f, (mp.mpf("1.10"), mp.mpf("1.12")), solver="secant")


@pytest.mark.parametrize("dps", [50, 70, 120])
def test_q0_ball_contains_reference(dps):
    b = E.q0_ball(E._bits(dps))
    ref = _mp_q0(dps)
    with ctx.workprec(E._bits(dps) + 200):
        assert b.contains(arb(mp.nstr(ref, dps + 30)).mid()) or \
            abs(b - arb(mp.nstr(ref, dps + 30))) < arb(10) ** (-(dps + 20))
    assert b.rad() < arb(10) ** (-(dps + 5))


@pytest.mark.parametrize("dps", [50, 70])
def test_q_at_digits_unchanged(dps):
    ref = _mp_q0(dps)
    got = C.q_at(dps)
    with mp.workdps(dps + 40):
        assert abs(got - ref) / ref < mp.mpf(10) ** (-dps)


def test_q50_string_is_the_pin():
    assert C.Q_50_DIGIT_STR.startswith("1.10997858275138080759166909561076887987449912187")


def test_pin_self_consistency():
    out = C.check_proton_pin_self_consistency(50)
    assert abs(out["one_term_residual"]) < mp.mpf(10) ** -50


def test_rational_function_exact_at_rational_point():
    q = E.q_poly()
    f = (q**3 - q**-3) / (q - q**-1)  # [3]_q = q² + 1 + q⁻²
    assert f.at_fraction(Fraction(5, 4)) == Fraction(25, 16) + 1 + Fraction(16, 25)


def test_q_int_at_exact_and_removable_point():
    assert C.q_int_at(5, q=1) == 5
    with mp.workdps(60):
        v = C.q_int_at(3, q=mp.mpf("1.25"), dps=60)
        assert v == mp.mpf(25) / 16 + 1 + mp.mpf(16) / 25


def test_float_refused():
    with pytest.raises(TypeError):
        E.to_fraction(1.25)


def test_absolute_value_certified_on_bracket():
    # |tr_M| = tr_M on the isolating interval: no zero of S there, S > 0.
    S = E.PROTON_RESIDUAL.S
    assert not E._has_real_root_in(S.num, *E._BRACKET)
    assert S.at_fraction(E._BRACKET[0]) > 0
