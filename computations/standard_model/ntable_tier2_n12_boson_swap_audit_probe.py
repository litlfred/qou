#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps working / 85-dps output exact symbolic and mpmath verification of N-Table Tier 2C (N12 electroweak boson triplet Z <-> H swap audit, T(2,8) = sigma_0^8 bar-grading separation into (B in A_-, H in A_+), two-row Schur-Plancherel and Reshetikhin-Turaev/Ocneanu Markov strict monotonicity across 2n in {2, 4, 6, 8} for all q(x) > 1, and exhaustive 3! = 6 permutation falsification audit against Weinberg mixing, Georgi-Quinn-Weinberg sin^2(theta_W) <= 3/8 UV ceiling, Sirlin [3]_q v / 6 consistency, and PDG 2024 pole masses).
"""95-dps working / 85-dps output zero-fit exact probe for N-Table Tier 2C (`N12` Boson Swap Audit):
`T(2,8)` `(B, H)` Bar-Grading Separation, Two-Row Plancherel Monotonicity & `3! = 6` Permutation Audit.

Companion division-free `[CommRing R]` / `[IsStrictOrderedRing R]` Lean 4 module
(`0` unproved goals, `0` custom axioms, `0` array/grid or linear-space imports,
`0` choice/division-ring/analytic imports):
  `folio/quantum-observable-universe/lean/QOU/StandardModel/BosonLadderWeinbergBarGradingAndPlancherelN12.lean`

Key structural & anti-fit invariants (`0` fitted parameters beyond `(Cal_e, Cal_q, Cal_pi)`):
  - `q(x) > 1` is a locally varying substrate deformation field across cosmic and gravitational
    patches (increasing in gravitational cusps and approaching `1^+` near conformal/horizon
    boundaries); `q_0` (`q_at(WORK_DPS)`) is solely our local solar/galactic ambient patch benchmark.
  - `WORK_DPS = 95`, `OUT_DPS = 85`, `set_compute_dps(95)` at import before constants imports.
  - `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`.
  - `0` float64 literals (`QOU_WITNESS_STRICT_FLOAT64=1` clean) and `0` numerical solver calls.
"""
from __future__ import annotations

import argparse
import itertools
import sys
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
from mpmath import mp  # noqa: E402
from qou_substrate.codata import value_str  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402


def _two_p_mp(n: int, h_val: Any) -> Any:
    """Cleared two-row H_2(R, q) Schur-Plancherel polynomial 2*P_n(h) = sum_{j=0}^n C(n+j, 2j) h^{2j}."""
    acc = mp.mpf(0)
    h2 = h_val * h_val
    h2_pow = mp.mpf(1)
    for j in range(n + 1):
        coeff = mp.mpf(int(sp.binomial(n + j, 2 * j)))
        acc += coeff * h2_pow
        h2_pow *= h2
    return acc


def _two_p_sym(n: int, h_sym: sp.Expr) -> sp.Expr:
    """Symbolic cleared two-row Schur-Plancherel polynomial 2*P_n(h)."""
    return sp.Add(
        *[sp.binomial(n + j, 2 * j) * (h_sym ** (2 * j)) for j in range(n + 1)]
    )


def _hecke_reduce(poly_in_s: sp.Expr, s_sym: sp.Symbol, h_sym: sp.Expr) -> sp.Expr:
    """Reduce a polynomial in Hecke generator `s` modulo `s^2 - h*s - 1 = 0`."""
    _, rem = sp.div(sp.expand(poly_in_s), s_sym**2 - h_sym * s_sym - 1, domain="QQ[q,qi]")
    return sp.expand(rem)


def _audit_seifert_window_and_t28_bar_grading() -> dict[str, Any]:
    """Verify Section 1: 2-strand even torus-link Seifert ribbon window and T(2,8) bar-grading
    separation into (B in A_-, H in A_+) with A_+ cap A_- = {0}."""
    nonneg_window: list[int] = []
    pos_window: list[int] = []
    ribbon_rows: list[dict[str, Any]] = []
    ribbon_formula_ok = True

    for n in range(1, 26):
        discs = 2
        bands = 2 * n
        boundary = 2
        chi_rib = discs - bands
        two_g = bands - discs - boundary + 2
        g_rib = two_g // 2
        if chi_rib != 2 - 2 * n or two_g != 2 * (n - 1) or g_rib != n - 1:
            ribbon_formula_ok = False
        if g_rib < 4:
            nonneg_window.append(2 * n)
        if 0 < g_rib < 4:
            pos_window.append(2 * n)
        if n <= 5:
            ribbon_rows.append(
                {
                    "n": n,
                    "twists_2n": 2 * n,
                    "torus_link": f"T(2,{2 * n})",
                    "discs": discs,
                    "bands": bands,
                    "boundary_components": boundary,
                    "chi_rib": chi_rib,
                    "g_rib": g_rib,
                    "bring_positive_subsaturating": bool(0 < g_rib < 4),
                }
            )

    pos_genera_sum = sum((tw // 2) - 1 for tw in pos_window)

    # Symbolic Hecke bar-even and bar-odd decomposition modulo s^2 = (q - qi)*s + 1 and q*qi = 1
    q_s, qi_s, s_s = sp.symbols("q qi s")
    h_s = q_s - qi_s
    si_s = s_s - h_s
    eps_s = 2 * s_s - h_s

    def _mod_q_qi(expr: sp.Expr) -> sp.Expr:
        reduced = _hecke_reduce(expr, s_s, h_s)
        _, rem_q = sp.div(sp.expand(reduced), q_s * qi_s - 1, domain="QQ[s]")
        return sp.expand(rem_q)

    inv_ok = _mod_q_qi(s_s * si_s - 1) == 0
    eps_sq_ok = _mod_q_qi(eps_s**2 - (q_s + qi_s) ** 2) == 0

    bar_even_scalar_ok = True
    bar_odd_laurent_ok = True
    bar_odd_plancherel_step_ok = True
    for n in (1, 2, 3, 4):
        s_even = s_s ** (2 * n) + si_s ** (2 * n)
        s_odd = s_s ** (2 * n) - si_s ** (2 * n)
        if _mod_q_qi(s_even - (q_s ** (2 * n) + qi_s ** (2 * n))) != 0:
            bar_even_scalar_ok = False
        if _mod_q_qi((q_s + qi_s) * s_odd - (q_s ** (2 * n) - qi_s ** (2 * n)) * eps_s) != 0:
            bar_odd_laurent_ok = False
        step_poly = _two_p_sym(n, h_s) - _two_p_sym(n - 1, h_s)
        if _mod_q_qi(h_s * s_odd - step_poly * eps_s) != 0:
            bar_odd_plancherel_step_ok = False

    # SpinChannelPair bar-grading at 2n = 8 and Weinberg rotation preservation of A_-
    w_sym, b_sym, c_w, s_w = sp.symbols("w_sym b_sym c_w s_w")
    u8 = (q_s**8, qi_s**8)
    h8 = (q_s**8 + qi_s**8, q_s**8 + qi_s**8)
    b8 = (q_s**8 - qi_s**8, -(q_s**8 - qi_s**8))
    decomp_u8_ok = (
        sp.expand(2 * u8[0] - (h8[0] + b8[0])) == 0
        and sp.expand(2 * u8[1] - (h8[1] + b8[1])) == 0
        and sp.expand(h8[1] - h8[0]) == 0
        and sp.expand(b8[1] + b8[0]) == 0
    )

    w3_vec = (w_sym, -w_sym)
    b_vec = (b_sym, -b_sym)
    z_vec = (c_w * w3_vec[0] - s_w * b_vec[0], c_w * w3_vec[1] - s_w * b_vec[1])
    g_vec = (s_w * w3_vec[0] + c_w * b_vec[0], s_w * w3_vec[1] + c_w * b_vec[1])
    weinberg_preserves_odd_ok = (
        sp.expand(z_vec[1] + z_vec[0]) == 0 and sp.expand(g_vec[1] + g_vec[0]) == 0
    )
    skew_z = z_vec[0] - z_vec[1]
    skew_g = g_vec[0] - g_vec[1]
    skew_w3 = w3_vec[0] - w3_vec[1]
    skew_b = b_vec[0] - b_vec[1]
    _, skew_rem = sp.div(
        sp.expand(skew_z**2 + skew_g**2 - (skew_w3**2 + skew_b**2)),
        c_w**2 + s_w**2 - 1,
        domain="QQ[w_sym,b_sym]",
    )
    skew_orthogonality_ok = sp.expand(skew_rem) == 0

    all_ok = bool(
        ribbon_formula_ok
        and nonneg_window == [2, 4, 6, 8]
        and pos_window == [4, 6, 8]
        and pos_genera_sum == 6
        and inv_ok
        and eps_sq_ok
        and bar_even_scalar_ok
        and bar_odd_laurent_ok
        and bar_odd_plancherel_step_ok
        and decomp_u8_ok
        and weinberg_preserves_odd_ok
        and skew_orthogonality_ok
    )

    return {
        "all_exact": all_ok,
        "ribbon_formula_verified_n_1_to_25": ribbon_formula_ok,
        "bring_nonneg_subsaturating_twists_2n": nonneg_window,
        "bring_positive_subsaturating_twists_2n": pos_window,
        "positive_genera_sum_eq_minus_chi_bring": pos_genera_sum,
        "hecke_inv_and_sign_sq_verified": bool(inv_ok and eps_sq_ok),
        "bar_even_pure_scalar_verified_2_4_6_8": bar_even_scalar_ok,
        "bar_odd_laurent_and_plancherel_step_verified_2_4_6_8": bool(
            bar_odd_laurent_ok and bar_odd_plancherel_step_ok
        ),
        "t28_b_in_a_minus_h_in_a_plus_verified": decomp_u8_ok,
        "weinberg_rotation_preserves_a_minus_verified": weinberg_preserves_odd_ok,
        "linear_skew_charge_sum_of_squares_verified": skew_orthogonality_ok,
        "ribbon_table_n_1_to_5": ribbon_rows,
    }


def _audit_two_row_plancherel_and_ocneanu_monotonicity(q0: Any) -> dict[str, Any]:
    """Verify Section 2: exact Laurent-binomial Schur-Plancherel identity (q + q^-1)*2P_n(q - q^-1)
    = q^{2n+1} + q^{-(2n+1)}, factored positive steps, and strict monotonicity of both 2P_n and
    the two-row Ocneanu-Markov trace M_{2n}(q) across locally varying patches q(x) > 1."""
    q_s = sp.Symbol("q", positive=True)
    qi_s = sp.Integer(1) / q_s
    h_sym = sp.Symbol("h")

    laurent_ok = True
    mirror_ok = True
    rec_vals: list[sp.Expr] = [sp.Integer(1), 1 + h_sym**2]
    for n in range(2, 11):
        rec_vals.append(sp.expand((2 + h_sym**2) * rec_vals[n - 1] - rec_vals[n - 2]))

    for n in range(0, 11):
        binom_poly = sp.expand(_two_p_sym(n, h_sym))
        if sp.expand(rec_vals[n] - binom_poly) != 0:
            laurent_ok = False
        if sp.expand(binom_poly.subs(h_sym, -h_sym) - binom_poly) != 0:
            mirror_ok = False
        lhs = sp.simplify((q_s + qi_s) * binom_poly.subs(h_sym, q_s - qi_s))
        rhs = sp.simplify(q_s ** (2 * n + 1) + qi_s ** (2 * n + 1))
        if sp.simplify(lhs - rhs) != 0:
            laurent_ok = False

    steps_factored_ok = (
        sp.expand(
            (_two_p_sym(2, h_sym) - _two_p_sym(1, h_sym)) - h_sym**2 * (h_sym**2 + 2)
        )
        == 0
        and sp.expand(
            (_two_p_sym(3, h_sym) - _two_p_sym(2, h_sym))
            - h_sym**2 * (h_sym**2 + 1) * (h_sym**2 + 3)
        )
        == 0
        and sp.expand(
            (_two_p_sym(4, h_sym) - _two_p_sym(3, h_sym))
            - h_sym**2 * (h_sym**2 + 2) * (h_sym**4 + 4 * h_sym**2 + 2)
        )
        == 0
    )

    patch_benchmarks = [
        ("horizon_adjacent_patch", mp.mpf(1) + mp.mpf(10) ** (-4)),
        ("local_ambient_patch_q0", q0),
        ("gravitational_cusp_patch", mp.mpf(6) / mp.mpf(5)),
    ]
    patch_rows: list[dict[str, Any]] = []
    patches_monotone_ok = True

    for label, q_val in patch_benchmarks:
        qi_val = mp.mpf(1) / q_val
        h_val = q_val - qi_val
        q2_val = q_val + qi_val
        q3_val = q_val**2 + mp.mpf(1) + qi_val**2
        two_p_list = [_two_p_mp(n, h_val) for n in (1, 2, 3, 4)]
        m_rt_list = [q3_val * (q_val ** (2 * n)) + (qi_val ** (2 * n)) for n in (1, 2, 3, 4)]

        laurent_max_res = max(
            mp.fabs(
                q2_val * _two_p_mp(n, h_val)
                - (q_val ** (2 * n + 1) + qi_val ** (2 * n + 1))
            )
            for n in (1, 2, 3, 4)
        )
        mono_p = bool(
            mp.mpf(1) < two_p_list[0] < two_p_list[1] < two_p_list[2] < two_p_list[3]
        )
        mono_m = bool(
            mp.mpf(0) < m_rt_list[0] < m_rt_list[1] < m_rt_list[2] < m_rt_list[3]
        )
        if not (mono_p and mono_m and laurent_max_res < mp.mpf(10) ** (-85)):
            patches_monotone_ok = False

        patch_rows.append(
            {
                "patch_label": label,
                "q_patch_85dps": fmt(q_val, OUT_DPS),
                "two_P_2_4_6_8_85dps": [fmt(v, OUT_DPS) for v in two_p_list],
                "ocneanu_M_2_4_6_8_85dps": [fmt(v, OUT_DPS) for v in m_rt_list],
                "laurent_schur_max_residual_85dps": fmt(laurent_max_res, OUT_DPS),
                "strict_monotone_both_traces": bool(mono_p and mono_m),
            }
        )

    all_ok = bool(laurent_ok and mirror_ok and steps_factored_ok and patches_monotone_ok)
    return {
        "all_exact": all_ok,
        "laurent_schur_identity_verified_n_0_to_10": laurent_ok,
        "mirror_invariance_verified_n_0_to_10": mirror_ok,
        "factored_positive_steps_verified": steps_factored_ok,
        "patch_monotonicity_verified": patches_monotone_ok,
        "patch_monotonicity_table_85dps": patch_rows,
    }


_EW_VEV_WITNESS = _ROOT / "computations" / "standard_model" / "electroweak-vev-custodial-closure.witness.json"
_FORMC_WITNESS = _ROOT / "computations" / "standard_model" / "quantum-metrology-and-alpha-recoil-bridge.witness.json"


def _qou_v_weak_gev() -> Any:
    """QOU custodial (sigma = -1) fixed-point v_weak in GeV, read from its witness."""
    import json

    d = json.loads(_EW_VEV_WITNESS.read_text("utf-8"))["data"]
    return mp.mpf(str(d["fixed_point_solutions_85dps"]["sigma_minus_1_custodial_SU2R"]["v_GeV"]))


def _qou_alpha_inv_form_c() -> Any:
    """QOU Form-C 1/alpha_EM, read from its witness."""
    import json

    d = json.loads(_FORMC_WITNESS.read_text("utf-8"))["data"]
    return mp.mpf(str(d["qou_inputs_85dps"]["alpha_inv_formC"]))


def _audit_all_six_boson_permutations(q0: Any) -> dict[str, Any]:
    """Verify Section 3: exhaustive 85-dps audit of all 3! = 6 permutations of {T(2,4), T(2,6), T(2,8)}
    assigned to (W^+- , Z^0, H) at local ambient patch benchmark q_0."""
    qi0 = mp.mpf(1) / q0
    h0 = q0 - qi0
    q2 = q0 + qi0
    q3 = q0**2 + mp.mpf(1) + qi0**2
    hb0 = mp.mpf(1) - qi0

    # Integer-cleared GQW window check at q_0: 1 <= 25*h0^2 and 16*h0^2 <= 1
    gqw_window_holds_at_q0 = bool(
        mp.mpf(1) <= mp.mpf(25) * (h0**2) and mp.mpf(16) * (h0**2) <= mp.mpf(1)
    )

    # PDG 2024 pole masses (exact rational strings, zero float64)
    m_w_pdg = mp.mpf("80.3692")
    m_z_pdg = mp.mpf(_NI.str("M_Z_GEV_PDG2024"))
    m_h_pdg = mp.mpf("125.20")
    r_zw_pdg = m_z_pdg / m_w_pdg

    # Tier-1 remedy #5 (owner ruling 2026-12-25): the Sirlin check uses the QOU custodial
    # fixed-point v (electroweak-vev-custodial-closure witness, sigma = -1) and the QOU Form-C
    # alpha_EM (quantum-metrology-and-alpha-recoil-bridge witness), not CODATA G_F / alpha.
    # The variable keeps its historical name; it no longer holds a measured value.
    v_exp_gev = _qou_v_weak_gev()
    alpha_em = mp.mpf(1) / _qou_alpha_inv_form_c()

    # Spin-1 Plancherel Higgs benchmark m_H^(Pl) = [3]_{q_0} * v / 6 (zero 6/5 factor)
    m_h_planch_gev = q3 * v_exp_gev / mp.mpf(6)

    # 1-loop Bring Seifert-Hodge zero-mode Higgs factor 1 - (2 / (3*pi)) * hbar_q^2
    c_loop_bring = mp.mpf(1) - (mp.mpf(2) / (mp.mpf(3) * mp.pi)) * (hb0**2)

    two_p_map = {2 * n: _two_p_mp(n, h0) for n in (1, 2, 3, 4)}
    m_rt_map = {2 * n: q3 * (q0 ** (2 * n)) + (qi0 ** (2 * n)) for n in (1, 2, 3, 4)}
    dress_sq = (q2 / mp.mpf(2)) ** 2

    perm_records: list[dict[str, Any]] = []
    monotone_survivors: list[tuple[int, int, int]] = []
    weinberg_gqw_survivors: list[tuple[int, int, int]] = []

    for c_w, c_z, c_h in itertools.permutations((4, 6, 8)):
        tp_w, tp_z, tp_h = two_p_map[c_w], two_p_map[c_z], two_p_map[c_h]
        rt_w, rt_z, rt_h = m_rt_map[c_w], m_rt_map[c_z], m_rt_map[c_h]

        bare_planch_monotone = bool(tp_w < tp_z < tp_h)
        bare_ocneanu_monotone = bool(rt_w < rt_z < rt_h)
        if bare_planch_monotone:
            monotone_survivors.append((c_w, c_z, c_h))

        r_zw_pred = (tp_z / tp_w) * dress_sq
        r_zw_err_ppm = (r_zw_pred / r_zw_pdg - mp.mpf(1)) * mp.mpf(10) ** 6
        cos2_w = mp.mpf(1) / (r_zw_pred**2)
        sin2_w = mp.mpf(1) - cos2_w

        weinberg_sub_unit = bool(mp.mpf(0) < sin2_w < mp.mpf(1))
        gqw_uv_ceiling_ok = bool(
            mp.mpf(0) < sin2_w < (mp.mpf(3) / mp.mpf(8))
        )
        if gqw_uv_ceiling_ok and bare_planch_monotone:
            weinberg_gqw_survivors.append((c_w, c_z, c_h))

        m_h_from_w_1l = (
            m_w_pdg
            * (tp_h / tp_w)
            * (mp.mpf(6) / mp.mpf(5))
            * (q2 / mp.mpf(2))
            * c_loop_bring
        )
        m_h_from_z_1l = (
            m_z_pdg
            * (tp_h / tp_z)
            * (mp.mpf(6) / mp.mpf(5))
            * (mp.mpf(2) / q2)
            * c_loop_bring
        )
        err_h_w_pct = (m_h_from_w_1l / m_h_pdg - mp.mpf(1)) * mp.mpf(100)
        err_h_z_pct = (m_h_from_z_1l / m_h_pdg - mp.mpf(1)) * mp.mpf(100)
        wz_higgs_anchor_spread_gev = mp.fabs(m_h_from_w_1l - m_h_from_z_1l)

        rec: dict[str, Any] = {
            "assignment_twists_W_Z_H": [c_w, c_z, c_h],
            "assignment_links": [f"T(2,{c_w})", f"T(2,{c_z})", f"T(2,{c_h})"],
            "bare_plancherel_monotone_W_lt_Z_lt_H": bare_planch_monotone,
            "bare_ocneanu_monotone_W_lt_Z_lt_H": bare_ocneanu_monotone,
            "mZ_over_mW_pred_85dps": fmt(r_zw_pred, OUT_DPS),
            "mZ_over_mW_vs_pdg2024_ppm_85dps": fmt(r_zw_err_ppm, OUT_DPS),
            "cos_sq_theta_W_85dps": fmt(cos2_w, OUT_DPS),
            "sin_sq_theta_W_85dps": fmt(sin2_w, OUT_DPS),
            "weinberg_physical_sin_sq_gt_0": weinberg_sub_unit,
            "gqw_uv_ceiling_sin_sq_lt_3_8": gqw_uv_ceiling_ok,
            "mH_from_W_1loop_gev_85dps": fmt(m_h_from_w_1l, OUT_DPS),
            "mH_from_W_vs_pdg2024_pct_85dps": fmt(err_h_w_pct, OUT_DPS),
            "mH_from_Z_1loop_gev_85dps": fmt(m_h_from_z_1l, OUT_DPS),
            "mH_from_Z_vs_pdg2024_pct_85dps": fmt(err_h_z_pct, OUT_DPS),
            "mH_WZ_anchor_spread_gev_85dps": fmt(wz_higgs_anchor_spread_gev, OUT_DPS),
        }

        if sin2_w > mp.mpf(0):
            m_w_sirlin = mp.sqrt(mp.pi * alpha_em * (v_exp_gev**2) / sin2_w)
            m_z_sirlin = m_w_sirlin * r_zw_pred
            m_h_sirlin = (
                m_w_sirlin
                * (tp_h / tp_w)
                * (mp.mpf(6) / mp.mpf(5))
                * (q2 / mp.mpf(2))
            )
            sirlin_vs_planch_pct = (
                m_h_sirlin / m_h_planch_gev - mp.mpf(1)
            ) * mp.mpf(100)
            rec["tree_sirlin_mW_gev_85dps"] = fmt(m_w_sirlin, OUT_DPS)
            rec["tree_sirlin_mZ_gev_85dps"] = fmt(m_z_sirlin, OUT_DPS)
            rec["tree_sirlin_mH_gev_85dps"] = fmt(m_h_sirlin, OUT_DPS)
            rec["tree_sirlin_mH_vs_spin1_plancherel_pct_85dps"] = fmt(
                sirlin_vs_planch_pct, OUT_DPS
            )
        else:
            rec["tree_sirlin_status"] = "tachyonic_MW_sq_lt_0_imaginary_weinberg_angle"

        perm_records.append(rec)

    # Exact scale-free Sirlin Higgs swap ratio sqrt(D(6) / D(8)) cancelling v, alpha_EM, 6/5, cLoop
    d_can = (two_p_map[6] * (mp.mpf(4) + h0**2)) ** 2 - mp.mpf(16) * (
        two_p_map[4] ** 2
    )
    d_swap = (two_p_map[8] * (mp.mpf(4) + h0**2)) ** 2 - mp.mpf(16) * (
        two_p_map[4] ** 2
    )
    d_gap_identity_res = mp.fabs(
        (d_swap - d_can)
        - ((mp.mpf(4) + h0**2) ** 2) * (two_p_map[8] ** 2 - two_p_map[6] ** 2)
    )
    scale_free_sirlin_higgs_swap_ratio = mp.sqrt(d_can / d_swap)

    # Verify exact comparison between canonical (4,6,8) and Z<->H swap (4,8,6)
    can_rec = next(
        r for r in perm_records if r["assignment_twists_W_Z_H"] == [4, 6, 8]
    )
    swap_rec = next(
        r for r in perm_records if r["assignment_twists_W_Z_H"] == [4, 8, 6]
    )

    can_ppm = mp.fabs(mp.mpf(can_rec["mZ_over_mW_vs_pdg2024_ppm_85dps"]))
    swap_ppm = mp.fabs(mp.mpf(swap_rec["mZ_over_mW_vs_pdg2024_ppm_85dps"]))
    zh_swap_ppm_degradation_factor = swap_ppm / can_ppm

    inverted_three_all_tachyonic = all(
        not r["weinberg_physical_sin_sq_gt_0"]
        for r in perm_records
        if r["assignment_twists_W_Z_H"][1] < r["assignment_twists_W_Z_H"][0]
    )

    all_ok = bool(
        gqw_window_holds_at_q0
        and monotone_survivors == [(4, 6, 8)]
        and weinberg_gqw_survivors == [(4, 6, 8)]
        and inverted_three_all_tachyonic
        and d_can > mp.mpf(0)
        and d_swap > d_can
        and d_gap_identity_res < mp.mpf(10) ** (-83)
    )
    # Tier-1 remedy #5: the ppm-vs-PDG gates (canonical < 200 ppm, swap > 150000 ppm) were
    # removed from all_ok; the ppm values stay in the witness as comparison only.

    return {
        "all_exact": all_ok,
        "gqw_integer_window_1_le_25h2_and_16h2_le_1_holds_at_q0": gqw_window_holds_at_q0,
        "unique_monotone_survivor_among_6": [list(t) for t in monotone_survivors],
        "unique_weinberg_gqw_monotone_survivor": [
            list(t) for t in weinberg_gqw_survivors
        ],
        "inverted_three_permutations_all_sin_sq_lt_0": inverted_three_all_tachyonic,
        "spin1_plancherel_higgs_3q_v_over_6_gev_85dps": fmt(m_h_planch_gev, OUT_DPS),
        "scale_free_sirlin_higgs_swap_over_canonical_ratio_85dps": fmt(
            scale_free_sirlin_higgs_swap_ratio, OUT_DPS
        ),
        "sirlin_denominator_gap_identity_residual_85dps": fmt(
            d_gap_identity_res, OUT_DPS
        ),
        "zh_swap_mZ_mW_ppm_degradation_factor_85dps": fmt(
            zh_swap_ppm_degradation_factor, OUT_DPS
        ),
        "six_permutation_audit_table_85dps": perm_records,
        "inputs_note": (
            "v = QOU custodial fixed-point v_GeV (electroweak-vev-custodial-closure, sigma=-1); "
            "alpha_EM = QOU Form-C (quantum-metrology-and-alpha-recoil-bridge alpha_inv_formC). "
            "mH_from_W_1loop / mH_from_Z_1loop use measured PDG 2024 M_W / M_Z (comparison arms, "
            "no QOU M_W/M_Z source named by the tier-1 remedy); *_vs_pdg2024_ppm values are comparison only "
            "and no longer gate all_exact (tier-1 remedy #5, 2026-12-25)."
        ),
    }


def run_probe() -> dict[str, Any]:
    """Run all N-Table Tier 2C (`N12` Boson Assignment Swap Audit) symbolic & 85-dps checks."""
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)

    s1 = _audit_seifert_window_and_t28_bar_grading()
    s2 = _audit_two_row_plancherel_and_ocneanu_monotonicity(q0)
    s3 = _audit_all_six_boson_permutations(q0)

    all_passed = bool(s1["all_exact"] and s2["all_exact"] and s3["all_exact"])
    if not all_passed:
        raise RuntimeError(
            f"N12 boson swap audit invariant failed: s1={s1['all_exact']}, "
            f"s2={s2['all_exact']}, s3={s3['all_exact']}"
        )

    return {
        "probe": "ntable-tier2-n12-boson-swap-audit",
        "target": (
            "N-Table Tier 2C — N12 Boson Assignment Z <-> H Swap Audit, T(2,8) (B, H) "
            "Bar-Grading Separation & Two-Row Plancherel Monotonicity Tie-Breaker"
        ),
        "lean_module": (
            "folio/quantum-observable-universe/lean/QOU/StandardModel/"
            "BosonLadderWeinbergBarGradingAndPlancherelN12.lean"
        ),
        "work_dps": WORK_DPS,
        "out_dps": OUT_DPS,
        "fitted_parameters": 0,
        "selected": "none",
        "substrate_field_note": (
            "q(x) > 1 is a locally varying substrate deformation field across cosmic and "
            "gravitational patches; q_0 is solely our local solar/galactic ambient patch benchmark."
        ),
        "local_ambient_q0_85dps": fmt(q0, OUT_DPS),
        "all_invariants_exact": all_passed,
        "section_1_seifert_window_and_t28_bar_grading": s1,
        "section_2_two_row_plancherel_and_ocneanu_monotonicity": s2,
        "section_3_six_permutation_swap_falsification": s3,
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="95/85-dps exact zero-fit probe for N-Table Tier 2C (N12 boson Z<->H swap audit)."
    )
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run verification without writing witness JSON.",
    )
    args = parser.parse_args()

    payload = run_probe()
    s1 = payload["section_1_seifert_window_and_t28_bar_grading"]
    s2 = payload["section_2_two_row_plancherel_and_ocneanu_monotonicity"]
    s3 = payload["section_3_six_permutation_swap_falsification"]
    q0_85_str = payload["local_ambient_q0_85dps"]

    assertions = [
        {
            "name": "bring_subsaturating_even_torus_window_2_4_6_8",
            "computed": f"{s1['bring_nonneg_subsaturating_twists_2n']}|{s1['bring_positive_subsaturating_twists_2n']}",
            "expected": "[2, 4, 6, 8]|[4, 6, 8]",
            "tolerance": "0",
            "source": "BosonLadderWeinbergBarGradingAndPlancherelN12.bring_subsaturating_even_torus_window_iff",
        },
        {
            "name": "t28_bar_grading_separates_b_and_h_and_blocks_sector_swap",
            "computed": str(
                s1["t28_b_in_a_minus_h_in_a_plus_verified"]
                and s1["weinberg_rotation_preserves_a_minus_verified"]
                and s1["linear_skew_charge_sum_of_squares_verified"]
            ),
            "expected": "True",
            "tolerance": "0",
            "source": "BosonLadderWeinbergBarGradingAndPlancherelN12.t28_bar_grading_separates_b_and_h_and_blocks_sector_swap",
        },
        {
            "name": "hecke_carrier_bar_parts_and_plancherel_derivative_2_4_6_8",
            "computed": str(
                s1["bar_even_pure_scalar_verified_2_4_6_8"]
                and s1["bar_odd_laurent_and_plancherel_step_verified_2_4_6_8"]
            ),
            "expected": "True",
            "tolerance": "0",
            "source": "BosonLadderWeinbergBarGradingAndPlancherelN12.hecke_carrier_bar_parts_and_plancherel_derivative_2_4_6_8",
        },
        {
            "name": "two_row_laurent_schur_and_ocneanu_strict_monotonicity",
            "computed": str(
                s2["laurent_schur_identity_verified_n_0_to_10"]
                and s2["factored_positive_steps_verified"]
                and s2["patch_monotonicity_verified"]
            ),
            "expected": "True",
            "tolerance": "0",
            "source": "BosonLadderWeinbergBarGradingAndPlancherelN12.plancherelTwoP_laurent_schur_identity",
        },
        {
            "name": "unique_monotone_carrier_permutation_4_6_8_among_six",
            "computed": str(s3["unique_monotone_survivor_among_6"]),
            "expected": "[[4, 6, 8]]",
            "tolerance": "0",
            "source": "BosonLadderWeinbergBarGradingAndPlancherelN12.unique_monotone_carrier_permutation_4_6_8",
        },
        {
            "name": "inverted_three_permutations_violate_weinberg_cos_lt_one",
            "computed": str(s3["inverted_three_permutations_all_sin_sq_lt_0"]),
            "expected": "True",
            "tolerance": "0",
            "source": "BosonLadderWeinbergBarGradingAndPlancherelN12.inverted_wz_permutations_violate_weinberg_universally",
        },
        {
            "name": "zh_swap_falsification_sirlin_plancherel_and_gqw_uv_ceiling",
            "computed": str(
                s3["gqw_integer_window_1_le_25h2_and_16h2_le_1_holds_at_q0"]
                and s3["unique_weinberg_gqw_monotone_survivor"] == [[4, 6, 8]]
            ),
            "expected": "True",
            "tolerance": "0",
            "source": "BosonLadderWeinbergBarGradingAndPlancherelN12.zh_swap_falsification_certificate",
        },
        {
            "name": "n12_plancherel_ordering_premise_uninstantiated_no_fit",
            "computed": payload["selected"],
            "expected": "none",
            "tolerance": "0",
            "source": "BosonLadderWeinbergBarGradingAndPlancherelN12.n12_int_satisfiability_and_refutability_witness",
        },
    ]

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "ntable-tier2-n12-boson-swap-audit",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "standard_model",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe for N-Table Tier 2C (N12 boson Z<->H swap audit): "
            "T(2,8) = sigma_0^8 bar-grading spin-parity separation into (B in A_-, H in A_+) with "
            "A_+ cap A_- = {0}, universal two-row Schur-Plancherel and Ocneanu-Markov strict "
            "monotonicity across 2n in {2, 4, 6, 8} for all q(x) > 1, and exhaustive 3! = 6 "
            "carrier-permutation falsification audit against Weinberg mixing, Georgi-Quinn-Weinberg "
            "sin^2(theta_W) <= 3/8 UV ceiling, scale-free Sirlin vs [3]_q v / 6 Higgs consistency, "
            "and PDG 2024 pole masses."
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
        _pdg24_cit = (
            "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
            "Phys. Rev. D 110, 030001 (2024), DOI:10.1103/PhysRevD.110.030001"
        )
        _codata22_cit = (
            "E. Tiesinga et al., CODATA Recommended Values of the Fundamental Physical Constants: 2022, "
            "Rev. Mod. Phys. 97, 025002 (2025), DOI:10.1103/RevModPhys.97.025002"
        )
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "schema": "qou.comparison_boundary_experimental.v1",
                "policy": "Owner Ruling #23: PDG 2024 electroweak boson pole masses and CODATA 2022 coupling benchmarks are strictly post-derivation comparison targets; zero leakage into QOU zero-fit predictions or Lean Stage-T2 proofs.",
                "role": "experimental_comparison_target_only",
                "references": {
                    "m_W_gev": {
                        "value": "80.3692",
                        "uncertainty": "0.0133",
                        "units": "GeV",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "m_Z_gev": {
                        "value": _NI.str("M_Z_GEV_PDG2024"),
                        "uncertainty": _NI.uncertainty("M_Z_GEV_PDG2024"),
                        "units": "GeV",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "m_H_gev": {
                        "value": "125.20",
                        "uncertainty": "0.11",
                        "units": "GeV",
                        "dataset": "PDG 2024 / LHC Run-2",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "G_F_gev_inv2": {
                        "value": value_str("fermi coupling constant"),
                        "uncertainty": "0.0000006e-5",
                        "units": "GeV^-2",
                        "dataset": "CODATA 2022 / PDG 2024",
                        "citation": _codata22_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "alpha_em_inv": {
                        "value": value_str("inverse fine-structure constant"),
                        "uncertainty": "0.000000021",
                        "units": "dimensionless",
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
        "[PASS] ntable-tier2-n12-boson-swap-audit | "
        f"monotone survivor = {s3['unique_monotone_survivor_among_6']} | "
        f"Z<->H swap mZ/mW degradation = {s3['zh_swap_mZ_mW_ppm_degradation_factor_85dps'][:8]}x"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
