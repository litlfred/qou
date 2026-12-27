"""Exact production cuts (milestone qou-sdx0, PR 11486 tranche 2).

Each production quantity below is a certified Arb ball; these tests pin that the
balls are tight, that they agree with the historical mpmath values where those
were exact, and that the q-Hankel identities used to remove truncations hold.
"""
import sys
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import _path_bridge  # noqa: E402,F401

import mpmath as mp  # noqa: E402
from flint import arb, ctx  # noqa: E402

import qhankel_shape_exact as H  # noqa: E402
import tetrahedral_3d_simplicial_binding as T  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.exact import _bits, to_fraction  # noqa: E402


def test_qhankel_shape_factor_cut():
    q0 = to_fraction(q_at(80))
    b = H.qhankel_shape_factor_ball(Fraction(1, 2), q0, _bits(60))
    assert b.rad() < arb(10) ** -60
    # the pre-registered probe witness value, right to 49 digits
    with ctx.workprec(400):
        ref = arb("0.5200105629948508624658401072266169236776728998317")
        assert abs(b - ref) < arb(10) ** -48


def test_qhankel_moments_are_identities():
    # Σ p^{2k} J² = 1 and Σ p^{4k} J² = 1 + p^{2ν}, checked on a rational lattice
    with mp.workdps(40):
        qs, nu = "1.25", mp.mpf(1) / 2
        p = 1 / mp.mpf(qs)
        J = {k: T.hahn_exton_on_lattice(nu, k, qs) for k in range(-40, 500)}
        m0 = mp.fsum(p ** (2 * k) * J[k] ** 2 for k in J)
        m2 = mp.fsum(p ** (4 * k) * J[k] ** 2 for k in J)
        assert abs(m0 - 1) < mp.mpf(10) ** -35
        assert abs(m2 - (1 + p)) < mp.mpf(10) ** -35


def test_form_b_alpha_certified():
    with mp.workdps(60):
        a = T.solve_form_b_alpha(q_at(70))
        assert abs(1 / a - mp.mpf("137.035999126950912")) < mp.mpf(10) ** -14


def test_form_c_alpha_certified_matches_shared_solver():
    """Production alpha is Form C (owner tap 2026-12-27); the certified cut and the shared
    mpmath solver (computations/alpha_em_form_c.py) agree."""
    from alpha_em_form_c import alpha_inv_form_c
    with mp.workdps(60):
        a = T.solve_form_c_alpha(q_at(70))
        assert abs(1 / a - mp.mpf("137.035999173695761")) < mp.mpf(10) ** -14
        assert abs(1 / a - alpha_inv_form_c(q_at(70))) < mp.mpf(10) ** -50


def test_radical_sum_exact_counts():
    with mp.workdps(50):
        r2 = T.radical_id(2, 2, 1)       # √2
        r8 = T.radical_id(2, 8, 1)       # √8 = 2√2
        v = T.radical_sum({r2: 2, r8: -1})
        assert abs(v) < mp.mpf(10) ** -49
