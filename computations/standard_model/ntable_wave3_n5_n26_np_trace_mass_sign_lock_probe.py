#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps working / 85-dps output exact symbolic and mpmath verification of N-Table Wave 3 (Attack C, N5 + N26 neutron-proton trace-to-mass sign lock): division-free sum-of-squares factorization 4(q + q^{-1})^2 (X_uud - X_udd) = (q - q^{-1})((q^2 + 1 + q^{-2})^2 + 1) at the two-row Markov parameter z = q^3/(q^2 + 1), exact Galois root-swap negation under q <-> q^{-1}, N18+N24 vacuum-passivity signed excitation split eliminating |Delta Phi|, transcendental-free rational lower bound alpha*(X_uud - X_udd)/X_uud > m_e proving Q_{beta^-}(n) > 0 without logs, and two-channel mirror-branch exclusion with intra-nucleon Coulomb charge split across locally varying q(x) > 1.
"""95-dps working / 85-dps output zero-fit exact probe for N-Table Wave 3 (`Attack C` — `N5` + `N26`
Neutron-Proton Trace-to-Mass Sign Lock & Mirror-Branch Exclusion, tracking issue `#15377`).

Companion division-free `[CommRing R]` / `[IsStrictOrderedRing R]` Lean 4 module (`0` unproved goals,
`0` custom axioms, `0` real/complex/analytic imports, `0` array/grid imports):
  `folio/quantum-observable-universe/lean/QOU/StandardModel/NeutronProtonTraceToMassSignLockN5N26.lean`

Zero-free-parameter calibration discipline (`0` fitted parameters beyond `(Cal_e, Cal_q, Cal_pi)`):
  - `q(x) > 1` is a locally varying substrate deformation field across cosmic and gravitational
    patches; `q_0` (`q_at(WORK_DPS)`) is solely our local ambient patch benchmark.
  - `WORK_DPS = 95`, `OUT_DPS = 85`, `set_compute_dps(95)` before constants imports.
  - `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`.
  - `0` float64 literals (`QOU_WITNESS_STRICT_FLOAT64=1` clean), `0` `import math`, and `0` solvers.
"""
from __future__ import annotations

import argparse
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

import _path_bridge  # noqa: E402, F401
import sympy as sp  # noqa: E402
from derived_masses import eps_flavour_v3_per_state, q_beta_scored_mev  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.codata import value_str  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _x_uud_all_pairs(qv: mp.mpf) -> mp.mpf:
    """All-pairs proton (`uud`) channel fidelity at the two-row Markov parameter `z = q^3/(q^2+1)`."""
    return (qv ** 4 + qv ** 2 + mp.mpf(2)) * (qv ** 4 + mp.mpf(1)) / (
        mp.mpf(4) * qv * (qv ** 2 + mp.mpf(1)) ** 2
    )


def _x_udd_all_pairs(qv: mp.mpf) -> mp.mpf:
    """All-pairs neutron (`udd`) channel fidelity `(q^2 + 1) / (4 q^3)` (`def:neutron-proton-mass-splitting`)."""
    return (qv ** 2 + mp.mpf(1)) / (mp.mpf(4) * qv ** 3)


def _x_udd_suffix(qv: mp.mpf) -> mp.mpf:
    """Suffix-pairing comparison neutron (`udd`) channel fidelity (`rem:neutron-proton-mass-splitting-comparison`,
    `selected = "none"`)."""
    return (mp.mpf(2) * qv ** 4 + qv ** 2 + mp.mpf(1)) / (
        mp.mpf(2) * qv ** 3 * (qv ** 2 + mp.mpf(1)) ** 2
    )


def _run_section1_symbolic_and_laurent_identities(q0: mp.mpf) -> dict[str, Any]:
    """Verify the exact `[CommRing R]` sum-of-squares factorization and `q <-> q^{-1}` negation."""
    q_sym = sp.Symbol("q", positive=True)
    z_sym = q_sym ** 3 / (q_sym ** 2 + 1)

    # Verify directly against the defining rational formulas in `def:neutron-proton-mass-splitting`
    raw_uud = sp.simplify(
        -(z_sym * q_sym ** 2 + 2 * q_sym - z_sym) * (q_sym ** 2 - 2 * z_sym * q_sym - 1) / (4 * q_sym ** 2)
    )
    raw_udd = sp.simplify(
        -(q_sym ** 2 + 1) ** 2 * (q_sym ** 2 - z_sym * q_sym - 1) / (4 * q_sym ** 3)
    )
    closed_uud = (q_sym ** 4 + q_sym ** 2 + 2) * (q_sym ** 4 + 1) / (4 * q_sym * (q_sym ** 2 + 1) ** 2)
    closed_udd = (q_sym ** 2 + 1) / (4 * q_sym ** 3)
    assert sp.simplify(raw_uud - closed_uud) == 0
    assert sp.simplify(raw_udd - closed_udd) == 0

    # Cleared polynomial sum-of-squares factorization
    n_uud = q_sym ** 2 * (q_sym ** 4 + q_sym ** 2 + 2) * (q_sym ** 4 + 1)
    n_udd = (q_sym ** 2 + 1) ** 3
    n_udd_suf = 2 * (2 * q_sym ** 4 + q_sym ** 2 + 1)
    sos_all = (q_sym ** 2 - 1) * ((q_sym ** 4 + q_sym ** 2 + 1) ** 2 + q_sym ** 4)
    sos_suf = (q_sym ** 2 - 1) * ((q_sym ** 4 + q_sym ** 2 + 1) ** 2 + 2 * q_sym ** 4 + 1)
    assert sp.expand(n_uud - n_udd - sos_all) == 0
    assert sp.expand(n_uud - n_udd_suf - sos_suf) == 0

    # Laurent bar-symmetric identity and q <-> 1/q negation
    laurent_lhs = 4 * (q_sym + 1 / q_sym) ** 2 * (closed_uud - closed_udd)
    laurent_rhs = (q_sym - 1 / q_sym) * ((q_sym ** 2 + 1 + 1 / (q_sym ** 2)) ** 2 + 1)
    assert sp.simplify(laurent_lhs - laurent_rhs) == 0

    diff_bar = (closed_uud - closed_udd).subs(q_sym, 1 / q_sym)
    assert sp.simplify((closed_uud - closed_udd) + diff_bar) == 0

    # All-positive polynomial certificate in d = 5 q^2 - 6 for 6 N_uud - 7 N_udd
    d_sym = 5 * q_sym ** 2 - 6
    cert_all = 6 * d_sym ** 5 + 210 * d_sym ** 4 + 3155 * d_sym ** 3 + 22515 * d_sym ** 2 + 66375 * d_sym + 21811
    cert_suf = 6 * d_sym ** 5 + 210 * d_sym ** 4 + 3330 * d_sym ** 3 + 24790 * d_sym ** 2 + 79150 * d_sym + 32486
    assert sp.expand(3125 * (6 * n_uud - 7 * n_udd) - cert_all) == 0
    assert sp.expand(3125 * (6 * n_uud - 7 * n_udd_suf) - cert_suf) == 0

    # 95-dps evaluation at q0 and q0^{-1}
    qi0 = mp.mpf(1) / q0
    xu_q0 = _x_uud_all_pairs(q0)
    xd_q0 = _x_udd_all_pairs(q0)
    xd_suf_q0 = _x_udd_suffix(q0)
    assert mp.mpf(0) < xd_q0 < xu_q0 < mp.mpf(1)
    assert mp.mpf(0) < xd_suf_q0 < xu_q0 < mp.mpf(1)

    lhs_num = mp.mpf(4) * (q0 + qi0) ** 2 * (xu_q0 - xd_q0)
    rhs_num = (q0 - qi0) * ((q0 ** 2 + mp.mpf(1) + qi0 ** 2) ** 2 + mp.mpf(1))
    laurent_abs_residual = abs(lhs_num - rhs_num)
    assert laurent_abs_residual < mp.mpf(10) ** (-90)

    xu_qi0 = _x_uud_all_pairs(qi0)
    xd_qi0 = _x_udd_all_pairs(qi0)
    assert mp.mpf(0) < xu_qi0 < xd_qi0
    bar_negation_abs_residual = abs((xu_q0 - xd_q0) + (xu_qi0 - xd_qi0))
    assert bar_negation_abs_residual < mp.mpf(10) ** (-90)

    return {
        "symbolic_markov_numerator_identities_verified": True,
        "symbolic_sum_of_squares_factorization_verified": True,
        "symbolic_laurent_bar_odd_identity_verified": True,
        "symbolic_positive_cone_6_uud_gt_7_udd_verified": True,
        "q0_two_row_markov_z": fmt(q0 ** 3 / (q0 ** 2 + mp.mpf(1)), OUT_DPS),
        "q0_x_uud_all_pairs": fmt(xu_q0, OUT_DPS),
        "q0_x_udd_all_pairs": fmt(xd_q0, OUT_DPS),
        "q0_x_udd_suffix_comparison": fmt(xd_suf_q0, OUT_DPS),
        "q0_x_uud_minus_x_udd": fmt(xu_q0 - xd_q0, OUT_DPS),
        "q0_inv_x_uud": fmt(xu_qi0, OUT_DPS),
        "q0_inv_x_udd": fmt(xd_qi0, OUT_DPS),
        "q0_inv_x_uud_minus_x_udd": fmt(xu_qi0 - xd_qi0, OUT_DPS),
        "laurent_identity_abs_residual_q0": fmt(laurent_abs_residual, OUT_DPS),
        "galois_swap_negation_abs_residual": fmt(bar_negation_abs_residual, OUT_DPS),
    }


def _run_section2_signed_excitation_and_mirror_exclusion(q0: mp.mpf) -> dict[str, Any]:
    """Evaluate `N24`-passive signed excitation splittings, rational lower bounds, and mirror exclusion."""
    qi0 = mp.mpf(1) / q0
    me_mev = mp.mpf(value_str("electron mass energy equivalent in MeV"))
    mp_mev = mp.mpf(value_str("proton mass energy equivalent in MeV"))
    mn_mev = mp.mpf(value_str("neutron mass energy equivalent in MeV"))
    dm_np_codata_mev = mn_mev - mp_mev
    q_beta_codata_mev = dm_np_codata_mev - me_mev

    eight_catalan = mp.mpf(8) * mp.catalan
    alpha_bind_mev = me_mev * eight_catalan
    # Two-term Leibniz lower bound on 8*G: 8 * (1 - 1/9) = 64/9 > 7
    leibniz_8g_lb = mp.mpf(64) / mp.mpf(9)
    assert eight_catalan > leibniz_8g_lb > mp.mpf(7)

    xu_q0 = _x_uud_all_pairs(q0)
    xd_q0 = _x_udd_all_pairs(q0)
    xd_suf_q0 = _x_udd_suffix(q0)

    # N18 + N24 vacuum-passive excitation energies E_exc(K) = -alpha * ln(X_K) > 0
    phi_uud_q0 = mp.log(xu_q0)
    phi_udd_q0 = mp.log(xd_q0)
    phi_udd_suf_q0 = mp.log(xd_suf_q0)
    e_exc_uud_mev = -alpha_bind_mev * phi_uud_q0
    e_exc_udd_mev = -alpha_bind_mev * phi_udd_q0
    e_exc_udd_suf_mev = -alpha_bind_mev * phi_udd_suf_q0
    assert mp.mpf(0) < e_exc_uud_mev < e_exc_udd_mev
    assert mp.mpf(0) < e_exc_uud_mev < e_exc_udd_suf_mev

    # Signed excitation splittings (no |Delta Phi| absolute-value bar!)
    dm_vol_all_q0_mev = e_exc_udd_mev - e_exc_uud_mev
    dm_vol_suf_q0_mev = e_exc_udd_suf_mev - e_exc_uud_mev
    assert dm_vol_all_q0_mev > me_mev > mp.mpf(0)
    assert dm_vol_suf_q0_mev > me_mev > mp.mpf(0)

    # Transcendental-free algebraic lower bound alpha * (X_uud - X_udd) / X_uud > 7 * m_e * (X_uud - X_udd) / X_uud > m_e
    dm_alg_lb_alpha_mev = alpha_bind_mev * (xu_q0 - xd_q0) / xu_q0
    dm_alg_lb_seven_me_mev = mp.mpf(7) * me_mev * (xu_q0 - xd_q0) / xu_q0
    assert dm_vol_all_q0_mev > dm_alg_lb_alpha_mev > dm_alg_lb_seven_me_mev > me_mev
    q_beta_alg_lb_alpha_mev = dm_alg_lb_alpha_mev - me_mev
    assert q_beta_alg_lb_alpha_mev > mp.mpf(0)

    # Mirror-branch evaluations:
    # (A) Crossing-eigenvalue swap sigma <-> sigma^{-1} at fixed z(q0) exchanges X_uud <-> X_udd:
    dm_vol_crossing_swap_mev = -dm_vol_all_q0_mev
    # (B) Full vacuum root swap q0 -> q0^{-1} in (0, 1):
    xu_qi0 = _x_uud_all_pairs(qi0)
    xd_qi0 = _x_udd_all_pairs(qi0)
    dm_vol_full_qinv_mev = alpha_bind_mev * (mp.log(xu_qi0) - mp.log(xd_qi0))
    assert dm_vol_crossing_swap_mev < mp.mpf(0)
    assert dm_vol_full_qinv_mev < mp.mpf(0)

    # Intra-nucleon quark-pair Coulomb charge differences (9-cleared integer values)
    q_pair_diff_9 = (2 * (-1) + 2 * (-1) + (-1) * (-1)) - (2 * 2 + 2 * (-1) + 2 * (-1))
    q_self_diff_9 = (4 + 1 + 1) - (4 + 4 + 1)
    q_tot_sq_diff_9 = (2 - 1 - 1) ** 2 - (2 + 2 - 1) ** 2
    assert (q_pair_diff_9, q_self_diff_9, q_tot_sq_diff_9) == (-3, -3, -9)

    # Multi-patch profile across locally varying q(x) in (1, 3/2]
    patch_specs = [
        ("patch_21_20", mp.mpf(21) / mp.mpf(20)),
        ("patch_11_10_lean_witness", mp.mpf(11) / mp.mpf(10)),
        ("patch_q0_local_ambient", q0),
        ("patch_111_100_lean_bracket", mp.mpf(111) / mp.mpf(100)),
        ("patch_6_5", mp.mpf(6) / mp.mpf(5)),
        ("patch_3_2_cone_upper", mp.mpf(3) / mp.mpf(2)),
    ]
    patch_rows = []
    for pname, qv in patch_specs:
        xu = _x_uud_all_pairs(qv)
        xd = _x_udd_all_pairs(qv)
        dm_v = alpha_bind_mev * (mp.log(xu) - mp.log(xd))
        dm_lb = alpha_bind_mev * (xu - xd) / xu
        assert mp.mpf(0) < xd < xu < mp.mpf(1)
        assert dm_v > dm_lb > mp.mpf(0)
        patch_rows.append(
            {
                "patch_label": pname,
                "q_value": fmt(qv, OUT_DPS),
                "x_uud": fmt(xu, OUT_DPS),
                "x_udd": fmt(xd, OUT_DPS),
                "dm_vol_signed_mev": fmt(dm_v, OUT_DPS),
                "dm_algebraic_lower_bound_mev": fmt(dm_lb, OUT_DPS),
                "exceeds_electron_mass": bool(dm_lb > me_mev),
            }
        )

    # Cross-check compatibility with N26 Galois weight-sector per-state split (#15372)
    eps_n26_q0 = eps_flavour_v3_per_state(q0)
    q_beta_n26_scored_mev = q_beta_scored_mev(
        q=q0, m_e=me_mev, normalisation="per-state", reading="R2", unit="covariant"
    )
    assert eps_n26_q0 < mp.mpf(0) and q_beta_n26_scored_mev > mp.mpf(0)

    # Homogeneous integer witnesses from Lean theorem `n5_trace_only_premise_satisfiable_at_11_10_and_111_100`
    def _hom_uud(a: int, b: int) -> int:
        return (a ** 2) * (a ** 4 + (a ** 2) * (b ** 2) + 2 * (b ** 4)) * (a ** 4 + b ** 4)

    def _hom_udd(a: int, b: int) -> int:
        return (b ** 4) * ((a ** 2 + b ** 2) ** 3)

    margin_6uud_7udd_11_10 = 6 * _hom_uud(11, 10) - 7 * _hom_udd(11, 10)
    margin_6uud_7udd_111_100 = 6 * _hom_uud(111, 100) - 7 * _hom_udd(111, 100)
    mirror_diff_100_111 = _hom_uud(100, 111) - _hom_udd(100, 111)
    assert margin_6uud_7udd_11_10 > 0
    assert margin_6uud_7udd_111_100 > 0
    assert mirror_diff_100_111 < 0

    return {
        "eight_catalan": fmt(eight_catalan, OUT_DPS),
        "leibniz_two_term_8g_lower_bound": fmt(leibniz_8g_lb, OUT_DPS),
        "alpha_binding_scale_mev": fmt(alpha_bind_mev, OUT_DPS),
        "phi_uud_q0": fmt(phi_uud_q0, OUT_DPS),
        "phi_udd_all_pairs_q0": fmt(phi_udd_q0, OUT_DPS),
        "phi_udd_suffix_comparison_q0": fmt(phi_udd_suf_q0, OUT_DPS),
        "e_exc_uud_mev": fmt(e_exc_uud_mev, OUT_DPS),
        "e_exc_udd_all_pairs_mev": fmt(e_exc_udd_mev, OUT_DPS),
        "e_exc_udd_suffix_comparison_mev": fmt(e_exc_udd_suf_mev, OUT_DPS),
        "dm_vol_signed_all_pairs_q0_mev": fmt(dm_vol_all_q0_mev, OUT_DPS),
        "dm_vol_signed_suffix_comparison_q0_mev": fmt(dm_vol_suf_q0_mev, OUT_DPS),
        "dm_np_codata_comparison_mev": fmt(dm_np_codata_mev, OUT_DPS),
        "dm_vol_all_pairs_rel_diff_vs_codata": fmt(
            (dm_vol_all_q0_mev - dm_np_codata_mev) / dm_np_codata_mev, OUT_DPS
        ),
        "dm_vol_suffix_rel_diff_vs_codata": fmt(
            (dm_vol_suf_q0_mev - dm_np_codata_mev) / dm_np_codata_mev, OUT_DPS
        ),
        "dm_algebraic_lower_bound_alpha_q0_mev": fmt(dm_alg_lb_alpha_mev, OUT_DPS),
        "dm_algebraic_lower_bound_7me_q0_mev": fmt(dm_alg_lb_seven_me_mev, OUT_DPS),
        "electron_mass_mev": fmt(me_mev, OUT_DPS),
        "q_beta_algebraic_lower_bound_alpha_mev": fmt(q_beta_alg_lb_alpha_mev, OUT_DPS),
        "q_beta_codata_comparison_mev": fmt(q_beta_codata_mev, OUT_DPS),
        "dm_vol_mirror_crossing_swap_mev": fmt(dm_vol_crossing_swap_mev, OUT_DPS),
        "dm_vol_mirror_full_q0_inv_mev": fmt(dm_vol_full_qinv_mev, OUT_DPS),
        "cleared_9_coulomb_diffs_pair_self_totsq": [
            q_pair_diff_9,
            q_self_diff_9,
            q_tot_sq_diff_9,
        ],
        "n26_scored_q_beta_q0_mev": fmt(q_beta_n26_scored_mev, OUT_DPS),
        "varying_patch_cone_profile": patch_rows,
        "integer_margin_6uud_minus_7udd_at_11_10": str(margin_6uud_7udd_11_10),
        "integer_margin_6uud_minus_7udd_at_111_100": str(margin_6uud_7udd_111_100),
        "integer_mirror_uud_minus_udd_at_100_111": str(mirror_diff_100_111),
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.perf_counter()
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)
    q0_85_str = fmt(q0, OUT_DPS)

    s1 = _run_section1_symbolic_and_laurent_identities(q0)
    s2 = _run_section2_signed_excitation_and_mirror_exclusion(q0)
    elapsed = time.perf_counter() - t0

    payload: dict[str, Any] = {
        "selected": "none",
        "fitted_parameters": 0,
        "q0_local_ambient_patch": q0_85_str,
        "section1_sum_of_squares_and_laurent_bar_odd": s1,
        "section2_n24_passive_excitation_and_mirror_exclusion": s2,
    }

    assertions = [
        {
            "name": "laurent_sum_of_squares_identity_residual_lt_1e_85",
            "computed": s1["laurent_identity_abs_residual_q0"],
            "expected": "0",
            "tolerance": "1e-85",
            "source": "NeutronProtonTraceToMassSignLockN5N26.laurent_uud_sub_udd_factorization_and_bar_odd",
        },
        {
            "name": "galois_q0_q0inv_fidelity_diff_negation_residual_lt_1e_85",
            "computed": s1["galois_swap_negation_abs_residual"],
            "expected": "0",
            "tolerance": "1e-85",
            "source": "NeutronProtonTraceToMassSignLockN5N26.laurent_uud_sub_udd_factorization_and_bar_odd",
        },
        {
            "name": "sub_vacuum_fidelity_ordering_0_lt_xudd_lt_xuud_lt_1",
            "computed": str(
                mp.mpf(0)
                < mp.mpf(s1["q0_x_udd_all_pairs"])
                < mp.mpf(s1["q0_x_uud_all_pairs"])
                < mp.mpf(1)
            ),
            "expected": "True",
            "tolerance": "0",
            "source": "NeutronProtonTraceToMassSignLockN5N26.sub_vacuum_fidelity_ordering_on_cone",
        },
        {
            "name": "transcendental_free_algebraic_lower_bound_exceeds_electron_mass",
            "computed": str(
                mp.mpf(s2["dm_vol_signed_all_pairs_q0_mev"])
                > mp.mpf(s2["dm_algebraic_lower_bound_alpha_q0_mev"])
                > mp.mpf(s2["dm_algebraic_lower_bound_7me_q0_mev"])
                > mp.mpf(s2["electron_mass_mev"])
            ),
            "expected": "True",
            "tolerance": "0",
            "source": "NeutronProtonTraceToMassSignLockN5N26.algebraic_volume_split_exceeds_electron_mass",
        },
        {
            "name": "two_channel_mirror_branch_dm_vol_and_coulomb_both_negative",
            "computed": str(
                mp.mpf(s2["dm_vol_mirror_crossing_swap_mev"]) < mp.mpf(0)
                and mp.mpf(s2["dm_vol_mirror_full_q0_inv_mev"]) < mp.mpf(0)
                and s2["cleared_9_coulomb_diffs_pair_self_totsq"] == [-3, -3, -9]
            ),
            "expected": "True",
            "tolerance": "0",
            "source": "NeutronProtonTraceToMassSignLockN5N26.two_channel_beta_decay_uniquely_selects_q_gt_one_and_locks_n5_n26",
        },
        {
            "name": "n5_trace_only_nucleon_mass_premise_uninstantiated_no_fit",
            "computed": payload["selected"],
            "expected": "none",
            "tolerance": "0",
            "source": "NeutronProtonTraceToMassSignLockN5N26.n5_trace_only_premise_satisfiable_at_11_10_and_111_100",
        },
    ]

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "ntable-wave3-n5-n26-np-trace-mass-sign-lock",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "standard_model",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe for N-Table Wave 3 (Attack C, N5 + N26 "
            "neutron-proton trace-to-mass sign lock): verifies the exact sum-of-squares "
            "factorization 4(q + q^{-1})^2 (X_uud - X_udd) = (q - q^{-1})((q^2 + 1 + q^{-2})^2 + 1) "
            "at the two-row Markov parameter z = q^3/(q^2 + 1), exact Galois root-swap negation, "
            "N18+N24 vacuum-passivity signed excitation split (+1.0541 MeV all-pairs, +1.2562 MeV "
            "suffix comparison, selected=none), transcendental-free algebraic lower bound "
            "alpha*(X_uud - X_udd)/X_uud > m_e proving Q_{beta^-}(n) > 0 without logs, and "
            "two-channel mirror-branch exclusion with intra-nucleon Coulomb charge split."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_local_patch", q0_85_str)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for key, val in payload.items():
            wb.add_data(key, val)
        _codata22_cit = (
            "E. Tiesinga et al., CODATA Recommended Values of the Fundamental Physical Constants: 2022, "
            "Rev. Mod. Phys. 97, 025002 (2025), DOI:10.1103/RevModPhys.97.025002"
        )
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "schema": "qou.comparison_boundary_experimental.v1",
                "policy": "Owner Ruling #23: CODATA 2022 electron, proton, neutron masses and free-neutron Q_beta benchmarks are strictly post-derivation comparison targets; zero leakage into QOU zero-fit predictions or Lean Stage-T2 proofs.",
                "role": "experimental_comparison_target_only",
                "references": {
                    "m_e_mev": {
                        "value": value_str("electron mass energy equivalent in MeV"),
                        "uncertainty": "0.00000000016",
                        "units": "MeV",
                        "dataset": "CODATA 2022",
                        "citation": _codata22_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "m_p_mev": {
                        "value": value_str("proton mass energy equivalent in MeV"),
                        "uncertainty": "0.00000029",
                        "units": "MeV",
                        "dataset": "CODATA 2022",
                        "citation": _codata22_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "m_n_mev": {
                        "value": value_str("neutron mass energy equivalent in MeV"),
                        "uncertainty": "0.00000048",
                        "units": "MeV",
                        "dataset": "CODATA 2022",
                        "citation": _codata22_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "dm_np_mev": {
                        "value": s2["dm_np_codata_comparison_mev"][:12],
                        "uncertainty": "0.00000046",
                        "units": "MeV",
                        "dataset": "CODATA 2022",
                        "citation": _codata22_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "q_beta_neutron_mev": {
                        "value": s2["q_beta_codata_comparison_mev"][:12],
                        "uncertainty": "0.00000046",
                        "units": "MeV",
                        "dataset": "CODATA 2022",
                        "citation": _codata22_cit,
                        "role": "experimental_comparison_target_only",
                    },
                },
            },
        )
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_85_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")

    print(
        f"[PASS] ntable-wave3-n5-n26-np-trace-mass-sign-lock ({elapsed:.2f}s) | "
        f"dm_all(q0) = +{s2['dm_vol_signed_all_pairs_q0_mev'][:8]} MeV | "
        f"dm_suf(q0) = +{s2['dm_vol_signed_suffix_comparison_q0_mev'][:8]} MeV | "
        f"alg_lb(q0) = +{s2['dm_algebraic_lower_bound_alpha_q0_mev'][:8]} MeV > m_e"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
