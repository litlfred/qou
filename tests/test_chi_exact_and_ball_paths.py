"""The χ transfer engines at an exact rational q and at an Arb-ball q (bean qou-sdx10).

Preregistered in docs/audits/2026-12-07-sdx10-interval-cut-design.md (addendum):
E1, the mpf path is unchanged; E2, the exact value agrees with the 50-digit pipeline.
These checks pin E2 and the ball containment on the production atom words at A ≤ 3,
for the window transfer (the interleaved Borromean word) and the reduced block kernel
(the grouped, monotone word):

1. at q = q₀ read as the rational it is (flint `fmpq`), every χ^λ is an exact rational
   that agrees with the 50-digit mpf engine to its own precision;
2. at q = the same rational as an Arb ball, every χ^λ ball contains that rational,
   with a radius far below the mpf engine's error.
"""

from __future__ import annotations

import sys
from fractions import Fraction
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "computations"))

flint = pytest.importorskip("flint")
import _path_bridge  # noqa: E402,F401
import mpmath as mp  # noqa: E402
from chi_general_word import chi_all_lambda_any  # noqa: E402
from mass_at_3A_proper import atom_braid_word_3A  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402

_QF = Fraction(Q_50_DIGIT_STR)
Q_EXACT = flint.fmpq(_QF.numerator, _QF.denominator)

CASES = [(1, 0, {}), (0, 1, {}), (1, 1, {}), (2, 1, {}),
         (1, 1, {"intra_order": "grouped"}), (2, 1, {"intra_order": "grouped"})]


def _to_mpf(x: "flint.fmpq") -> mp.mpf:
    return mp.mpf(int(x.p)) / int(x.q)


@pytest.mark.parametrize("Z,N,kw", CASES)
@pytest.mark.parametrize("inter", [True, False])
def test_exact_matches_mpf_engine(Z, N, kw, inter):
    word = atom_braid_word_3A(Z, N, include_inter=inter, **kw)
    n = 3 * (Z + N)
    with mp.workdps(50):
        num = chi_all_lambda_any(word, n)
    exact = chi_all_lambda_any(word, n, q=Q_EXACT)
    assert set(exact) == set(num)
    assert all(type(v).__name__ == "fmpq" for v in exact.values())
    with mp.workdps(80):
        for lam, v in num.items():
            assert abs(mp.mpf(v) - _to_mpf(exact[lam])) <= mp.mpf(10) ** -44 * max(1, abs(mp.mpf(v)))


@pytest.mark.parametrize("Z,N,kw", CASES)
def test_ball_contains_exact(Z, N, kw):
    word = atom_braid_word_3A(Z, N, include_inter=True, **kw)
    n = 3 * (Z + N)
    exact = chi_all_lambda_any(word, n, q=Q_EXACT)
    with flint.ctx.workprec(400):
        ball = chi_all_lambda_any(word, n, q=flint.arb(Q_EXACT))
    assert set(ball) == set(exact)
    with flint.ctx.workprec(8000):
        for lam, b in ball.items():
            assert b.contains(flint.arb(exact[lam]))
            assert b.rad() < flint.arb(10) ** -100


@pytest.mark.parametrize("nucleon", ["p", "n"])
def test_tau_M_nucleon_ball_contains_exact(nucleon):
    from closed_form_tau_M import compute_tau_M_nucleon_H3
    exact = compute_tau_M_nucleon_H3(nucleon, _QF)
    with flint.ctx.workprec(400):
        b = compute_tau_M_nucleon_H3(nucleon, flint.arb(Q_EXACT))
    with flint.ctx.workprec(8000):
        assert b.contains(flint.arb(flint.fmpq(exact.numerator, exact.denominator)))
    assert b.rad() < flint.arb(10) ** -100


@pytest.mark.parametrize("Z,N", [(1, 1), (2, 1)])
def test_tr_m_atom_ball_matches_mpf(Z, N):
    from tr_m_atom_via_transfer import tr_m_atom_zn
    with mp.workdps(50):
        a, f, _, _ = tr_m_atom_zn(Z, N)
    with flint.ctx.workprec(400):
        ba, bf, _, _ = tr_m_atom_zn(Z, N, q=flint.arb(Q_EXACT))
    assert ba.rad() < flint.arb(10) ** -100
    with mp.workdps(80):
        for m, b in ((a, ba), (f, bf)):
            mid = mp.mpf(b.mid().str(80, radius=False))
            assert abs(mp.mpf(m) - mid) <= mp.mpf(10) ** -46 * abs(mid)


@pytest.mark.parametrize("zs", ["-0.15", "0.15", "-0.9", "0.98"])
def test_li_2_q_ball_matches_series(zs):
    from _li_2_q_util import li_2_q, li_2_q_ball
    zf = Fraction(zs)
    with flint.ctx.workprec(400):
        b = li_2_q_ball(flint.arb(flint.fmpq(zf.numerator, zf.denominator)), flint.arb(Q_EXACT))
    assert b.rad() < flint.arb(10) ** -100
    with mp.workdps(90):
        m = li_2_q(mp.mpf(zs), mp.mpf(Q_50_DIGIT_STR))
        assert abs(m - mp.mpf(b.mid().str(90, radius=False))) < mp.mpf(10) ** -75


def test_deuteron_tower_ball_matches_mpf():
    from per_braid_tower import deuteron_tower, deuteron_tower_ball
    b = deuteron_tower_ball()["_ball"]
    with mp.workdps(60):
        m = deuteron_tower(50)["_mpf"]
        for k, v in m.items():
            mid = mp.mpf(b[k].mid().str(80, radius=False))
            assert abs(v - mid) <= mp.mpf(10) ** -46 * abs(mid)
            assert b[k].rad() < flint.arb(10) ** -100
