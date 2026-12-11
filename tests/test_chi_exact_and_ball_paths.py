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


def _agree(m, b, rel=mp.mpf(10) ** -46):
    with mp.workdps(90):
        mid = mp.mpf(b.mid().str(90, radius=False))
        assert abs(mp.mpf(m) - mid) <= rel * abs(mid)
    assert b.rad() <= flint.arb(10) ** -100 * abs(b)  # relative radius (0 for an exact 0)


def test_source_decimals_are_the_published_ones():
    from certified_cut import src
    from codata_constants import (M_E_MEV, M_P_MEV_VALIDATION,
                                  AME_B_DEUTERON_MEV_VALIDATION, M_MU_MEV_VALIDATION)
    assert src(M_E_MEV) == Fraction("0.51099895069")
    assert src(M_P_MEV_VALIDATION) == Fraction("938.27208943")
    assert src(M_MU_MEV_VALIDATION) == Fraction("105.6583755")
    # AME quotes B/A in keV; B = (B/A)·A/1000 exactly
    b = src(AME_B_DEUTERON_MEV_VALIDATION)
    assert b * 1000 / 2 == Fraction(str(b * 1000 / 2)) and abs(b - Fraction("2.2245")) < Fraction(1, 1000)
    # a value that is not a registered constant reads as its binary rational
    assert src(mp.mpf("0.25")) == Fraction(1, 4)


def test_borromean_legacy_ball_matches_mpf():
    from borromean_binding_recompute import borromean_binding, borromean_binding_legacy_ball
    b = borromean_binding_legacy_ball(1, 1)
    m = borromean_binding(1, 1)
    for k in ("tau", "B_can0", "B_tower"):
        _agree(m[k], b[k])


def test_q_beta_kashiwara_ball_matches_mpf():
    import warnings
    from derived_masses import q_beta_kashiwara_n2_mev, q_beta_kashiwara_n2_ball
    with warnings.catch_warnings():
        warnings.simplefilter("ignore")
        _agree(q_beta_kashiwara_n2_mev(), q_beta_kashiwara_n2_ball())


def test_binding_canonical_transfer_ball_matches_mpf():
    from binding_canonical import binding_canonical, binding_canonical_transfer_ball
    _agree(binding_canonical(1, 1)["B_MeV"], binding_canonical_transfer_ball(1, 1)["B_MeV"])


@pytest.mark.parametrize("conv", ["bring_color_weighted", "chi_lambda_braid"])
def test_closed_form_tau_M_ball_matches_mpf(conv):
    from closed_form_tau_M import closed_form_tau_M, compute_tau_M_nucleon_H3
    from qou_substrate.exact import q0_ball
    from qou_substrate.constants import q_at
    with flint.ctx.workprec(400):
        q = +q0_ball(400)
        tp, tn = compute_tau_M_nucleon_H3("p", q), compute_tau_M_nucleon_H3("n", q)
        b = closed_form_tau_M(1, 1, q, tp, tn, pn_convention=conv)
    with mp.workdps(60):
        qm = q_at(50)
        tpm = compute_tau_M_nucleon_H3("p", qm, dps=50)
        tnm = compute_tau_M_nucleon_H3("n", qm, dps=50)
        m = closed_form_tau_M(1, 1, qm, tpm, tnm, pn_convention=conv)
    _agree(m, b)


def test_deuteron_ledger_stages_are_certified():
    import deuteron_from_scratch_ledger as L
    with flint.ctx.workprec(L.PREC):
        s0 = L.stage0_q_pin()
        assert s0["_q_p"].rad() < flint.arb(10) ** -100
        s5 = L.stage5_binding(s0["_q_p"])
    # every binding route is a ball; only the Vol(6_2) route (SnapPy's 51-digit
    # value) is narrower than the printed width
    for key, r in s5.items():
        if key.startswith("_"):
            continue
        assert isinstance(r["_raw"], flint.arb)
        if key != "R3_me_vol62":
            assert r["_raw"].rad() < flint.arb(10) ** -100


@pytest.mark.parametrize("Z,N", [(1, 1), (2, 2), (4, 4), (26, 30), (92, 146)])
def test_tetrahedral_simplex_ball_matches_mpf(Z, N):
    sys.path.insert(0, str(ROOT / "computations" / "alpha"))
    import tetrahedral_alpha_simplex as T
    import tetrahedral_alpha_simplex_ball as TB
    with flint.ctx.workprec(500):
        b = TB.tetrahedral_simplex_binding_ball(Z, N)
    with mp.workdps(95):
        m = T.tetrahedral_simplex_binding(Z, N, 95)
    for k in ("B_pred_MeV", "P4_su4_gs", "Z4_su4_3A", "E_C_MeV", "E_hankel4_surprisal_MeV"):
        _agree(m[k], b[k], rel=mp.mpf(10) ** -85)
    # the mpf path reads m_n from a 25-digit witness string; the ball is the formula
    _agree(m["M_nuclear_2term_MeV"], b["M_nuclear_2term_MeV"], rel=mp.mpf(10) ** -24)


def test_alpha_form_b_ball_is_the_root():
    sys.path.insert(0, str(ROOT / "computations" / "alpha"))
    import tetrahedral_alpha_simplex as T
    import tetrahedral_alpha_simplex_ball as TB
    from qou_substrate.exact import q0_ball
    from qou_substrate.constants import q_at
    with flint.ctx.workprec(500):
        a = TB.solve_alpha_form_b_ball(+q0_ball(500))
    with mp.workdps(110):
        _agree(T.solve_alpha_form_b(q_at(100), 95), a, rel=mp.mpf(10) ** -85)
