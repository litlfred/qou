"""Tests for qou_substrate.series_cuts (bean qou-sdx9).

The cuts are exact; mpmath is used only to CHECK that each cut contains the reference value.
"""

from fractions import Fraction

import mpmath
import pytest

from qou_substrate.series_cuts import (
    Cut, euler_qexp_cut, euler_qexp_cut_to, hasse_difference, hasse_eta_cut, hasse_eta_cut_to,
    hasse_zeta_cut, renewal_cut, slot_cut,
)

DPS = 250  # reference precision far below every cut width tested


def _mp(x: Fraction):
    return mpmath.mpf(x.numerator) / x.denominator


def _inside(cut: Cut, value) -> bool:
    # The reference itself carries a rounding error of about 10^-(DPS-10) relative; that slack
    # is far below the width of every cut tested except the deepest Euler ones.
    slack = mpmath.mpf(10) ** (10 - DPS) * max(1, abs(value))
    return _mp(cut.lo) - slack <= value <= _mp(cut.hi) + slack


@pytest.mark.parametrize("s", [1, 2, 3, 4, 7])
def test_hasse_differences_completely_monotone(s):
    D = [hasse_difference(s, n) for n in range(40)]
    assert D[0] == 1
    assert all(0 <= D[n + 1] <= D[n] for n in range(39))


@pytest.mark.parametrize("s", [1, 2, 3, 5])
@pytest.mark.parametrize("N", [0, 1, 5, 20, 45])
def test_hasse_eta_cut_contains_eta(s, N):
    with mpmath.workdps(DPS):
        assert _inside(hasse_eta_cut(s, N), mpmath.altzeta(s))


@pytest.mark.parametrize("s", [2, 3, 4])
def test_hasse_zeta_cut(s):
    with mpmath.workdps(DPS):
        assert _inside(hasse_zeta_cut(s, 30), mpmath.zeta(s))


def test_hasse_cut_to_width_and_geometric_rate():
    cut = hasse_eta_cut_to(2, Fraction(1, 10 ** 15))
    assert cut.width <= Fraction(1, 10 ** 15)
    with mpmath.workdps(DPS):
        assert _inside(cut, mpmath.pi ** 2 / 12)
    # geometric: the width at N = 50 is below 2^-50
    assert hasse_eta_cut(2, 50).width <= Fraction(1, 2 ** 50)


def test_renewal_cut_geometric_series():
    # c_r = 1 for all r: the law sums to exactly 1
    rho = Fraction(2, 3)
    for N in (0, 3, 10):
        cut = renewal_cut(rho, [1] * N, 1)
        assert 1 in cut
        assert cut.width == 2 * rho ** N


def test_renewal_cut_alternating():
    # c_r = (-1)^r: sum = (1 - rho)/(1 + rho)
    rho = Fraction(1, 3)
    cut = renewal_cut(rho, [(-1) ** r for r in range(12)], 1)
    assert (1 - rho) / (1 + rho) in cut


def test_renewal_cut_rejects_bad_bound():
    with pytest.raises(ValueError):
        renewal_cut(Fraction(1, 2), [2], 1)


def test_slot_cut_linear_summand():
    # F(y) = y: slot = h x qi / (1 - qi^2) exactly, and |F(y)| <= 1*|y|
    h, qi, x = Fraction(3, 2), Fraction(1, 2), Fraction(5, 7)
    exact = h * x * qi / (1 - qi ** 2)
    for N in (0, 2, 9):
        cut = slot_cut(h, qi, lambda y: y, x, N, 1)
        assert exact in cut


def test_slot_cut_q_dilog_summand_nests():
    # F(y) = y/(1 - y) on 0 <= y <= 1/2: |F(y)| <= 2|y|. Exact check: every deeper cut lies
    # inside the shallower one, so all of them contain the slot's value.
    h, qi, x = Fraction(1), Fraction(1, 3), Fraction(1, 2)
    cuts = [slot_cut(h, qi, lambda y: y / (1 - y), x, N, 2) for N in (0, 2, 6, 12)]
    for a, b in zip(cuts, cuts[1:]):
        assert a.lo <= b.lo and b.hi <= a.hi
    assert cuts[-1].width < Fraction(1, 10 ** 11)


@pytest.mark.parametrize("q,w", [(Fraction(1, 2), Fraction(1, 3)), (Fraction(1, 2), Fraction(-7)),
                                 (Fraction(9, 10), Fraction(5, 2)), (Fraction(1, 5), Fraction(40))])
@pytest.mark.parametrize("n", [0, 5, 30])
def test_euler_qexp_cut_contains_product(q, w, n):
    with mpmath.workdps(DPS):
        ref = mpmath.qp(_mp(w), _mp(q))  # (w; q)_inf
        assert _inside(euler_qexp_cut(q, w, n), ref)


def test_euler_qexp_cut_to():
    q, w = Fraction(1, 2), Fraction(3)
    cut = euler_qexp_cut_to(q, w, Fraction(1, 10 ** 20))
    assert cut.width <= Fraction(2, 10 ** 20)
    with mpmath.workdps(DPS):
        assert _inside(cut, mpmath.qp(_mp(w), _mp(q)))


@pytest.mark.parametrize("q,w", [("0.9", "0.37"), ("0.5", "-12.5"), ("0.97", "3")])
def test_euler_qexp_ball_mpf(q, w):
    from qou_substrate.series_cuts import euler_qexp_ball, euler_qexp_value
    with mpmath.workdps(80):
        qm, wm = mpmath.mpf(q), mpmath.mpf(w)
        ball = euler_qexp_ball(qm, wm, 50)
        ref = mpmath.qp(wm, qm)
        val = euler_qexp_value(qm, wm, 50)
    with mpmath.workdps(50):
        assert abs(val - ref) <= abs(ref) * mpmath.mpf(10) ** -48
    assert not ball.is_exact()


def test_euler_qexp_ball_small_value():
    # (q; q)_inf at q = 9/10 is about 1.3e-6: the stop must be relative to the value
    from qou_substrate.series_cuts import euler_qexp_value
    with mpmath.workdps(80):
        q = mpmath.mpf(9) / 10
        ref = mpmath.qp(q, q)
        val = euler_qexp_value(q, q, 60)
        assert abs(val - ref) <= abs(ref) * mpmath.mpf(10) ** -58
