#!/usr/bin/env python3
"""85-dps proton-pinned probe: Stage-T2 pre-fibre SU(3)_F Ademollo-Gatto Cabibbo Cayley dressing
and Siegert-Miyazawa / H_3(q) two-body exchange magnetic-current split.

Companion Lean 4 module (pure Stage-T2 [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 ModuleCat, 0 [Field], 0 field_simp, 0 classical, 0 R):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/CabibboFlavorBreakingAndExchangeMagneticMoment.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton").
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean; probe-float64-guard.py --strict clean).
  - Zero numeric root finders, quadratures, fits, or typed-in float literals (nonexact-compute-audit.py clean):
    the Bring-Schwinger electroweak VEV cubic is evaluated via exact closed-form hyperbolic Cardano,
    and all propagated CODATA/CAL uncertainties sigma_pred use closed-form analytic Frechet derivatives.
  - Experimental comparison values (PDG 2024 |V_us|, |V_ud|, tau_n, g_A; Hardy & Towner 2020 Ft;
    FLAG 2024 g_A^QCD; CODATA 2022 mu_p / mu_n) enter exclusively at the comparison boundary and never
    in any upstream formula.
"""

from __future__ import annotations

import argparse
import itertools
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

# CAL-3 charged-pion rest mass input (PDG 2024, admissible calibration input per AGENTS.md):
M_PI_CHARGED_STR = "139.57039"
M_PI_CHARGED_SIG_STR = "0.00018"

# Standard QED radiative and Coulomb phase-space inputs for downstream Ft / tau_n readout
# (Hardy & Towner 2020; Czarnecki, Marciano & Sirlin 2018; Behrens & Buhring 1982):
DELTA_R_V_INNER_STR = "0.02467"
DELTA_R_PRIME_OUTER_STR = "0.014902"
F_C_BEHRENS_BUHRING_STR = "1.6887"


def _codata_mpf(name: str) -> tuple[mp.mpf, mp.mpf]:
    entry = codata(name)
    unc = entry.uncertainty_str if entry.has_uncertainty else "0"
    return mp.mpf(entry.value_str), mp.mpf(unc)


def _mul_s0_h3(h: Any, v: list[Any]) -> list[Any]:
    return [
        v[1],
        v[0] + h * v[1],
        v[3],
        v[2] + h * v[3],
        v[5],
        v[4] + h * v[5],
    ]


def _mul_s1_h3(h: Any, v: list[Any]) -> list[Any]:
    return [
        v[2],
        v[4],
        v[0] + h * v[2],
        v[5],
        v[1] + h * v[4],
        v[3] + h * v[5],
    ]


def _mul_nf3(h: Any, u: list[Any], v: list[Any]) -> list[Any]:
    m0 = _mul_s0_h3(h, u)
    m1 = _mul_s1_h3(h, u)
    m10 = _mul_s0_h3(h, m1)
    m01 = _mul_s1_h3(h, m0)
    m010 = _mul_s0_h3(h, m01)
    return [
        v[0] * u[i]
        + v[1] * m0[i]
        + v[2] * m1[i]
        + v[3] * m10[i]
        + v[4] * m01[i]
        + v[5] * m010[i]
        for i in range(6)
    ]


def _add_v(u: list[Any], v: list[Any]) -> list[Any]:
    return [u[i] + v[i] for i in range(len(u))]


def _sub_v(u: list[Any], v: list[Any]) -> list[Any]:
    return [u[i] - v[i] for i in range(len(u))]


def _smul_v(c: Any, u: list[Any]) -> list[Any]:
    return [c * u[i] for i in range(len(u))]


def _chi21_h3(h: Any, v: list[Any]) -> Any:
    two = mp.mpf(2) if isinstance(h, mp.mpf) else sp.Integer(2)
    return two * v[0] + h * (v[1] + v[2]) - v[3] - v[4]


def _qbal_mpf(k: int, q: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    return (q ** k - q ** (-k)) / (q - one / q)


def _solve_ew_alpha_v_cardano(hbar_q: mp.mpf, h_hab: mp.mpf, t_ew: mp.mpf) -> mp.mpf:
    """Exact closed-form hyperbolic Cardano root of (hbar_q^2 H_hab) a^3 - H_hab a^2 + T_EW a - 1 = 0."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    nine = mp.mpf(9)
    twenty_seven = mp.mpf(27)

    a_c = (((1 / (1 - hbar_q)) - (1 - hbar_q)) ** 2) * h_hab
    b_c = -h_hab
    c_c = t_ew
    d_c = -one

    p_dep = (three * a_c * c_c - b_c ** 2) / (three * (a_c ** 2))
    r_dep = (two * (b_c ** 3) - nine * a_c * b_c * c_c + twenty_seven * (a_c ** 2) * d_c) / (
        twenty_seven * (a_c ** 3)
    )
    arg = (three * r_dep / (two * p_dep)) * mp.sqrt(three / p_dep)
    y_root = -two * mp.sqrt(p_dep / three) * mp.sinh(mp.asinh(arg) / three)
    return y_root - b_c / (three * a_c)


def _verify_miyazawa_sym3_exact() -> dict[str, Any]:
    """Exact integer verification of miyazawa_spinFlavour_expectations over Q3 = (Fin 2 x Fin 2)^3."""
    q1_states = [(0, 0), (0, 1), (1, 0), (1, 1)]
    q3_basis = list(itertools.product(q1_states, repeat=3))

    def sgn(bit: int) -> int:
        return 1 if bit == 0 else -1

    def p_up(x: tuple[tuple[int, int], tuple[int, int], tuple[int, int]]) -> int:
        n_down = sum(1 for qk in x if qk[0] == 1)
        n_d = sum(1 for qk in x if qk[1] == 1)
        n_ddown = sum(1 for qk in x if qk == (1, 1))
        if n_d == 1 and n_down == 1:
            return 2 if n_ddown == 1 else -1
        return 0

    def flip(
        x: tuple[tuple[int, int], tuple[int, int], tuple[int, int]]
    ) -> tuple[tuple[int, int], tuple[int, int], tuple[int, int]]:
        return (
            (x[0][0], 1 - x[0][1]),
            (x[1][0], 1 - x[1][1]),
            (x[2][0], 1 - x[2][1]),
        )

    def n_up(x: tuple[tuple[int, int], tuple[int, int], tuple[int, int]]) -> int:
        return p_up(flip(x))

    def cross12(fn: Any, x: tuple[tuple[int, int], tuple[int, int], tuple[int, int]]) -> int:
        return (sgn(x[0][0]) - sgn(x[1][0])) * (sgn(x[0][1]) - sgn(x[1][1])) * fn((x[1], x[0], x[2]))

    def cross13(fn: Any, x: tuple[tuple[int, int], tuple[int, int], tuple[int, int]]) -> int:
        return (sgn(x[0][0]) - sgn(x[2][0])) * (sgn(x[0][1]) - sgn(x[2][1])) * fn((x[2], x[1], x[0]))

    def cross23(fn: Any, x: tuple[tuple[int, int], tuple[int, int], tuple[int, int]]) -> int:
        return (sgn(x[1][0]) - sgn(x[2][0])) * (sgn(x[1][1]) - sgn(x[2][1])) * fn((x[0], x[2], x[1]))

    def diag_weight(x: tuple[tuple[int, int], tuple[int, int], tuple[int, int]]) -> int:
        return (
            (sgn(x[0][0]) - sgn(x[1][0])) * (sgn(x[0][1]) - sgn(x[1][1]))
            + (sgn(x[0][0]) - sgn(x[2][0])) * (sgn(x[0][1]) - sgn(x[2][1]))
            + (sgn(x[1][0]) - sgn(x[2][0])) * (sgn(x[1][1]) - sgn(x[2][1]))
        )

    norm_p = sum(p_up(x) * p_up(x) for x in q3_basis)
    norm_n = sum(n_up(x) * n_up(x) for x in q3_basis)
    exp_p12 = sum(p_up(x) * cross12(p_up, x) for x in q3_basis)
    exp_p13 = sum(p_up(x) * cross13(p_up, x) for x in q3_basis)
    exp_p23 = sum(p_up(x) * cross23(p_up, x) for x in q3_basis)
    exp_p_tot = exp_p12 + exp_p13 + exp_p23
    exp_n_tot = sum(
        n_up(x) * (cross12(n_up, x) + cross13(n_up, x) + cross23(n_up, x)) for x in q3_basis
    )
    pointwise_defects = sum(
        1
        for x in q3_basis
        if (cross12(p_up, x) + cross13(p_up, x) + cross23(p_up, x)) != diag_weight(x) * p_up(x)
    )
    axial_p = sum(
        p_up(x) * (sgn(x[0][0]) * sgn(x[0][1]) + sgn(x[1][0]) * sgn(x[1][1]) + sgn(x[2][0]) * sgn(x[2][1])) * p_up(x)
        for x in q3_basis
    )

    defects = (
        int(norm_p != 18)
        + int(norm_n != 18)
        + int(axial_p != 30)
        + int(exp_p12 != 24)
        + int(exp_p13 != 24)
        + int(exp_p23 != 24)
        + int(exp_p_tot != 72)
        + int(exp_n_tot != -72)
        + int(exp_p_tot != 4 * norm_p)
        + int(exp_p_tot + exp_n_tot != 0)
        + pointwise_defects
    )
    return {
        "q3_state_count": len(q3_basis),
        "pUp_norm_sq": norm_p,
        "nUp_norm_sq": norm_n,
        "pUp_axial_charge_unnorm": axial_p,
        "miyazawa_pair_12_pUp": exp_p12,
        "miyazawa_pair_13_pUp": exp_p13,
        "miyazawa_pair_23_pUp": exp_p23,
        "miyazawa_total_pUp": exp_p_tot,
        "miyazawa_total_nUp": exp_n_tot,
        "miyazawa_isoscalar_sum": exp_p_tot + exp_n_tot,
        "miyazawa_normalized_pUp": "4",
        "miyazawa_normalized_nUp": "-4",
        "pointwise_sym3_diag_defects": pointwise_defects,
        "miyazawa_total_defects": defects,
    }


def _verify_symbolic_stage_t2() -> dict[str, Any]:
    q_s = sp.Symbol("q", nonzero=True)
    qi_s = sp.Integer(1) / q_s
    h_s = q_s - qi_s
    two_q = q_s + qi_s
    three_q = q_s ** 2 + sp.Integer(1) + qi_s ** 2
    four_q = (h_s ** 2 + sp.Integer(2)) * two_q
    octet_dim = two_q * four_q
    r_kpi = three_q * four_q

    # 1. Ademollo-Gatto SOS & first-order vanishing
    cu, su, cs, ss, eta = sp.symbols("cu su cs ss eta")
    ag_lhs = sp.Integer(2) * (sp.Integer(1) - (cu * cs + eta * su * ss))
    ag_rhs = (cu - cs) ** 2 + (su - eta * ss) ** 2 + (sp.Integer(1) - eta ** 2) * ss ** 2
    ag_sos_res = sp.simplify((ag_lhs - ag_rhs) - ((sp.Integer(1) - cu ** 2 - su ** 2) + (sp.Integer(1) - cs ** 2 - ss ** 2)))

    eps, au, a_s, bu, bs = sp.symbols("eps au a_s bu bs")
    ag_jet = sp.Integer(1) - ((sp.Integer(1) - eps ** 2 * bu) * (sp.Integer(1) - eps ** 2 * bs) + eta * (eps * au) * (eps * a_s))
    ag_jet_res = sp.simplify(ag_jet - eps ** 2 * (bu + bs - eta * au * a_s - eps ** 2 * bu * bs))

    # 2. q-Octet & SU(3)_F-broken Cayley Cabibbo algebra
    q2_3_res = sp.simplify(two_q ** 2 - sp.Integer(1) - three_q)
    q3_h_res = sp.simplify(three_q - (h_s ** 2 + sp.Integer(3)))
    q4_laur_res = sp.simplify(four_q - (q_s ** 3 + q_s + qi_s + qi_s ** 3))
    octet_res = sp.simplify(octet_dim + sp.Integer(1) - three_q ** 2)

    r_sym = sp.Symbol("R_sym")
    z_gen = octet_dim * (r_sym + sp.Integer(1)) ** 2 - (r_sym - sp.Integer(1)) ** 2
    n_gen = sp.Integer(2) * h_s * four_q * (r_sym + sp.Integer(1)) ** 2
    z_pos_res = sp.simplify(z_gen - ((octet_dim - sp.Integer(1)) * (r_sym + sp.Integer(1)) ** 2 + sp.Integer(4) * r_sym))
    z_r1_res = sp.simplify(z_gen.subs(r_sym, sp.Integer(1)) ** 2 - sp.Integer(16) * four_q ** 2 * two_q ** 2)
    n_r1_res = sp.simplify(n_gen.subs(r_sym, sp.Integer(1)) ** 2 - sp.Integer(16) * four_q ** 2 * (sp.Integer(4) * h_s ** 2))

    z_ud = z_gen.subs(r_sym, r_kpi)
    n_us = n_gen.subs(r_sym, r_kpi)
    v_ud_sq_num = z_ud ** 2
    v_us_sq_num = n_us ** 2
    den_dressed = v_ud_sq_num + v_us_sq_num
    den_bare = two_q ** 2 + sp.Integer(4) * h_s ** 2

    bar_ud_res = sp.simplify(v_ud_sq_num.subs(q_s, qi_s) - v_ud_sq_num)
    bar_us_res = sp.simplify(v_us_sq_num.subs(q_s, qi_s) - v_us_sq_num)
    q1_us_res = sp.simplify(v_us_sq_num.subs(q_s, sp.Integer(1)))
    enh_diff_res = sp.simplify(
        (v_us_sq_num * den_bare - (sp.Integer(4) * h_s ** 2) * den_dressed)
        - sp.Integer(4) * h_s ** 2 * (r_kpi - sp.Integer(1)) ** 2 * (octet_dim * (r_kpi + sp.Integer(1)) ** 2 + z_ud)
    )

    # 3. Siegert charge vs magnetic isospin exchange
    y0, y0p, t1, t2, s1, s2 = sp.symbols("y0 y0p t1 t2 s1 s2")
    dq_siegert = sp.simplify(((y0 + t2) + (y0 + t1)) - ((y0 + t1) + (y0 + t2)))
    dmu_siegert = ((y0 + t2) * s1 + (y0 + t1) * s2) - ((y0 + t1) * s1 + (y0 + t2) * s2)
    dmu_siegert_res = sp.simplify(dmu_siegert + (t1 - t2) * (s1 - s2))
    dmu_y0_res = sp.simplify(dmu_siegert - dmu_siegert.subs(y0, y0p))
    dmu_pn_res = sp.simplify(dmu_siegert + dmu_siegert.subs({t1: -t1, t2: -t2}))

    # 4. H3A R h diquark pole & double-commutator traces
    z0 = sp.Integer(0)
    one_v = [sp.Integer(1), z0, z0, z0, z0, z0]
    s0_v = [z0, sp.Integer(1), z0, z0, z0, z0]
    s1_v = [z0, z0, sp.Integer(1), z0, z0, z0]
    j2_v = _mul_nf3(h_s, s0_v, s0_v)
    c1_v = _sub_v(_mul_nf3(h_s, s1_v, j2_v), _mul_nf3(h_s, j2_v, s1_v))
    dc_v = _sub_v(_mul_nf3(h_s, s1_v, c1_v), _mul_nf3(h_s, c1_v, s1_v))

    chi21_j2_res = sp.simplify(_chi21_h3(h_s, j2_v) - (h_s ** 2 + sp.Integer(2)))
    chi21_j2_q_res = sp.simplify((h_s ** 2 + sp.Integer(2)) - (two_q ** 2 - sp.Integer(2)))
    chi21_dc_j2_res = sp.simplify(
        _chi21_h3(h_s, _mul_nf3(h_s, dc_v, j2_v)) - sp.Integer(2) * h_s ** 2 * (h_s ** 2 + sp.Integer(3))
    )

    s1_inv = _sub_v(s1_v, _smul_v(h_s, one_v))
    v_el = _mul_nf3(h_s, s0_v, s1_inv)
    v3_el = _mul_nf3(h_s, _mul_nf3(h_s, v_el, v_el), v_el)
    p_diff = _sub_v(_smul_v(h_s, one_v), _smul_v(sp.Integer(2), s0_v))
    chi21_pdiff_v3_res = sp.simplify(
        _chi21_h3(h_s, _mul_nf3(h_s, p_diff, v3_el))
        - h_s * (h_s ** 2 * (h_s ** 2 + sp.Integer(2))) * (h_s ** 2 + sp.Integer(3))
    )

    # 5. Two-body resolution of both_close_iff
    r_t, g_ax, d_u = sp.symbols("r_t g_ax d_u")
    g_target = (r_t - sp.Integer(1)) / (sp.Integer(3) * (r_t + sp.Integer(1)))
    delta_g = g_target - g_ax
    ratio_resolved = (sp.Integer(1) + sp.Integer(3) * (g_ax + delta_g)) / (
        sp.Integer(1) - sp.Integer(3) * (g_ax + delta_g)
    )
    both_close_res = sp.simplify(ratio_resolved - r_t)
    isoscalar_res = sp.simplify(
        ((sp.Integer(1) + sp.Integer(3) * (g_ax + delta_g)) + (sp.Integer(1) - sp.Integer(3) * (g_ax + delta_g)))
        - sp.Integer(2)
    )

    miyazawa_sym3 = _verify_miyazawa_sym3_exact()

    sym_defects = (
        int(ag_sos_res != 0)
        + int(ag_jet_res != 0)
        + int(q2_3_res != 0)
        + int(q3_h_res != 0)
        + int(q4_laur_res != 0)
        + int(octet_res != 0)
        + int(z_pos_res != 0)
        + int(z_r1_res != 0)
        + int(n_r1_res != 0)
        + int(bar_ud_res != 0)
        + int(bar_us_res != 0)
        + int(q1_us_res != 0)
        + int(enh_diff_res != 0)
        + int(dq_siegert != 0)
        + int(dmu_siegert_res != 0)
        + int(dmu_y0_res != 0)
        + int(dmu_pn_res != 0)
        + int(chi21_j2_res != 0)
        + int(chi21_j2_q_res != 0)
        + int(chi21_dc_j2_res != 0)
        + int(chi21_pdiff_v3_res != 0)
        + int(both_close_res != 0)
        + int(isoscalar_res != 0)
        + miyazawa_sym3["miyazawa_total_defects"]
    )
    return {
        "total_symbolic_defects": sym_defects,
        "ademollo_gatto_sos_defect": int(ag_sos_res != 0),
        "ademollo_gatto_jet_defect": int(ag_jet_res != 0),
        "q_octet_identity_defect": int(octet_res != 0),
        "cabibbo_enhancement_factorization_defect": int(enh_diff_res != 0),
        "siegert_charge_magnetic_defect": int(dq_siegert != 0 or dmu_siegert_res != 0),
        "h3_diquark_commutator_coords": [str(sp.simplify(x)) for x in dc_v],
        "h3_diquark_double_comm_trace_formula": "2 * h^2 * (h^2 + 3)",
        "miyazawa_sym3_verification": miyazawa_sym3,
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    sym_check = _verify_symbolic_stage_t2()

    z0 = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    twelve = mp.mpf(12)
    sixty = mp.mpf(60)
    hundred = mp.mpf(100)
    million = mp.mpf(10) ** 6

    q0 = q_at(WORK_DPS)
    vol_41 = vol_4_1_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    hbar_q0 = one - qi0
    two_q0 = q0 + qi0
    three_q0 = q0 ** 2 + one + qi0 ** 2
    four_q0 = (h0 ** 2 + two) * two_q0
    six_q0 = _qbal_mpf(6, q0)
    eight_q0 = _qbal_mpf(8, q0)

    q_octet_dim0 = two_q0 * four_q0
    r_kpi0 = three_q0 * four_q0
    eps_flavor0 = (r_kpi0 - one) / (r_kpi0 + one)

    # Calibration inputs (CAL-1: m_e, CAL-2: m_p / m_e -> q_0, CAL-3: m_{pi+-})
    m_e_mev, m_e_sig_mev = _codata_mpf("electron mass energy equivalent in MeV")
    r_pe, r_pe_sig = _codata_mpf("proton-electron mass ratio")
    m_p_direct_mev, m_p_direct_sig_mev = _codata_mpf("proton mass energy equivalent in MeV")
    m_n_exp_mev, _ = _codata_mpf("neutron mass energy equivalent in MeV")
    mu_p_over_mu_n_exp, mu_p_over_mu_n_sig = _codata_mpf("proton-neutron mag. mom. ratio")
    h_planck_j_s, _ = _codata_mpf("planck constant")
    e_charge_c, _ = _codata_mpf("elementary charge")
    hbar_mev_s = h_planck_j_s / (two * mp.pi * e_charge_c * million)

    m_p_cal_mev = m_e_mev * r_pe
    m_pi_mev = mp.mpf(M_PI_CHARGED_STR)
    m_pi_sig_mev = mp.mpf(M_PI_CHARGED_SIG_STR)

    # Comparison targets (comparison boundary ONLY, never used upstream)
    v_us_pdg = mp.mpf("0.22431")
    v_us_pdg_sig = mp.mpf("0.00085")
    v_ud_pdg = mp.mpf("0.97373")
    v_ud_pdg_sig = mp.mpf("0.00031")
    ft_ht2020_s = mp.mpf("3072.27")
    ft_ht2020_sig_s = mp.mpf("0.72")
    tau_n_pdg_s = mp.mpf("878.4")
    tau_n_pdg_sig_s = mp.mpf("0.5")
    g_a_flag = mp.mpf("1.263")
    g_a_flag_sig = mp.mpf("0.010")
    g_a_pdg = mp.mpf("1.2754")
    g_a_pdg_sig = mp.mpf("0.0013")

    # Closed-form analytic Frechet derivative dq_0 / d(m_p / m_e) from proton pin
    f_bor_q0 = one - (three * h0 ** 4 + h0 ** 6) / (two_q0 ** 2)
    dh_dq = one + qi0 ** 2
    dtwoq_dq = one - qi0 ** 2
    dthreeq_dq = two * (q0 - qi0 ** 3)
    dfourq_dq = two * h0 * dh_dq * two_q0 + (h0 ** 2 + two) * dtwoq_dq
    dfbor_num = (twelve * h0 ** 3 + six * h0 ** 5) * dh_dq * (two_q0 ** 2) - (
        three * h0 ** 4 + h0 ** 6
    ) * two * two_q0 * dtwoq_dq
    dfbor_dq = -dfbor_num / (two_q0 ** 4)
    d_inv_hbar2_dq = -two * (qi0 ** 2) / (hbar_q0 ** 3)
    dg_pin_dq = two * vol_41 * (d_inv_hbar2_dq * f_bor_q0 + dfbor_dq / (hbar_q0 ** 2))
    dq0_drpe = one / dg_pin_dq

    # ── Part (a): Bare vs Ademollo-Gatto q-Octet Dressed vs Oakes-Type-B Cabibbo ──
    v_ud_bare_num = two_q0 ** 2
    v_us_bare_num = four * (h0 ** 2)
    cab_bare_den = v_ud_bare_num + v_us_bare_num
    v_ud_bare = mp.sqrt(v_ud_bare_num / cab_bare_den)
    v_us_bare = mp.sqrt(v_us_bare_num / cab_bare_den)
    unitarity_bare_res = abs((v_ud_bare ** 2 + v_us_bare ** 2) - one)

    ud_imp_num = q_octet_dim0 * ((r_kpi0 + one) ** 2) - ((r_kpi0 - one) ** 2)
    us_cross_num = two * h0 * four_q0 * ((r_kpi0 + one) ** 2)
    v_ud_ag_sq_num = ud_imp_num ** 2
    v_us_ag_sq_num = us_cross_num ** 2
    cab_ag_den = v_ud_ag_sq_num + v_us_ag_sq_num
    v_ud_ag_sq = v_ud_ag_sq_num / cab_ag_den
    v_us_ag_sq = v_us_ag_sq_num / cab_ag_den
    v_ud_ag = mp.sqrt(v_ud_ag_sq)
    v_us_ag = mp.sqrt(v_us_ag_sq)
    unitarity_ag_res = abs((v_ud_ag_sq + v_us_ag_sq) - one)

    # Analytic Frechet derivative of |V_us^AG| and |V_ud^AG| wrt q_0 -> sigma_pred
    doct_dq = dtwoq_dq * four_q0 + two_q0 * dfourq_dq
    drkpi_dq = dthreeq_dq * four_q0 + three_q0 * dfourq_dq
    dud_imp_dq = (
        doct_dq * ((r_kpi0 + one) ** 2)
        + two * q_octet_dim0 * (r_kpi0 + one) * drkpi_dq
        - two * (r_kpi0 - one) * drkpi_dq
    )
    dus_cross_dq = (
        two * dh_dq * four_q0 * ((r_kpi0 + one) ** 2)
        + two * h0 * dfourq_dq * ((r_kpi0 + one) ** 2)
        + four * h0 * four_q0 * (r_kpi0 + one) * drkpi_dq
    )
    # Since |V_us| = N / sqrt(Z^2 + N^2), d|V_us|/dq = Z (Z dN - N dZ) / (Z^2 + N^2)^(3/2)
    cab_ag_norm = mp.sqrt(cab_ag_den)
    dv_us_ag_dq = ud_imp_num * (ud_imp_num * dus_cross_dq - us_cross_num * dud_imp_dq) / (cab_ag_norm ** 3)
    dv_ud_ag_dq = -us_cross_num * (ud_imp_num * dus_cross_dq - us_cross_num * dud_imp_dq) / (cab_ag_norm ** 3)
    v_us_ag_sig_pred = abs(dv_us_ag_dq * dq0_drpe) * r_pe_sig
    v_ud_ag_sig_pred = abs(dv_ud_ag_dq * dq0_drpe) * r_pe_sig

    # 3-strand Oakes-Type-B companion split: 2 [3]_q^2 : 1
    v_ud_otb_sq_num = two * (three_q0 ** 2)
    v_us_otb_sq_num = one
    cab_otb_den = v_ud_otb_sq_num + v_us_otb_sq_num
    v_ud_otb = mp.sqrt(v_ud_otb_sq_num / cab_otb_den)
    v_us_otb = mp.sqrt(v_us_otb_sq_num / cab_otb_den)
    unitarity_otb_res = abs((v_ud_otb ** 2 + v_us_otb ** 2) - one)

    v_us_bare_rel_pct = ((v_us_bare - v_us_pdg) / v_us_pdg) * hundred
    v_us_bare_pull = (v_us_bare - v_us_pdg) / v_us_pdg_sig
    v_ud_bare_rel_pct = ((v_ud_bare - v_ud_pdg) / v_ud_pdg) * hundred
    v_ud_bare_pull = (v_ud_bare - v_ud_pdg) / v_ud_pdg_sig

    v_us_ag_rel_pct = ((v_us_ag - v_us_pdg) / v_us_pdg) * hundred
    v_us_ag_pull = (v_us_ag - v_us_pdg) / v_us_pdg_sig
    v_ud_ag_rel_pct = ((v_ud_ag - v_ud_pdg) / v_ud_pdg) * hundred
    v_ud_ag_pull = (v_ud_ag - v_ud_pdg) / v_ud_pdg_sig

    v_us_otb_rel_pct = ((v_us_otb - v_us_pdg) / v_us_pdg) * hundred
    v_us_otb_pull = (v_us_otb - v_us_pdg) / v_us_pdg_sig
    v_ud_otb_rel_pct = ((v_ud_otb - v_ud_pdg) / v_ud_pdg) * hundred
    v_ud_otb_pull = (v_ud_otb - v_ud_pdg) / v_ud_pdg_sig

    v_us_err_reduction = abs(v_us_bare_rel_pct) / abs(v_us_ag_rel_pct)
    v_ud_err_reduction = abs(v_ud_bare_rel_pct) / abs(v_ud_ag_rel_pct)

    # Downstream impact on superallowed 0+ -> 0+ Ft and free-neutron tau_n
    # Exact closed-form Cardano evaluation of Bring-Schwinger fixed-point N_v and G_F
    n_v_tree = q0 * (two_q0 / two) * four_q0 * six_q0 * eight_q0
    t_ew = n_v_tree + one / mp.pi
    h_hab = two_q0 / (eight * mp.pi)
    alpha_v = _solve_ew_alpha_v_cardano(hbar_q0, h_hab, t_ew)
    cubic_res = abs((((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab * (alpha_v ** 3) - h_hab * (alpha_v ** 2) + t_ew * alpha_v - one)
    n_v_pred = one / alpha_v
    v_weak_mev = n_v_pred * m_p_cal_mev
    g_f_pred_mev_m2 = one / (mp.sqrt(two) * (v_weak_mev ** 2))

    k_beta_s = (two * (mp.pi ** 3) * mp.log(two) * hbar_mev_s) / ((m_e_mev ** 5) * (g_f_pred_mev_m2 ** 2))
    delta_r_v_inner = mp.mpf(DELTA_R_V_INNER_STR)
    delta_r_p_outer = mp.mpf(DELTA_R_PRIME_OUTER_STR)
    f_c_bb = mp.mpf(F_C_BEHRENS_BUHRING_STR)

    ft_bare_tree_s = k_beta_s / (two * (v_ud_bare ** 2))
    ft_ag_tree_s = k_beta_s / (two * v_ud_ag_sq)
    ft_bare_inner_rc_s = ft_bare_tree_s / (one + delta_r_v_inner)
    ft_ag_inner_rc_s = ft_ag_tree_s / (one + delta_r_v_inner)
    ft_otb_inner_rc_s = k_beta_s / (two * (v_ud_otb ** 2) * (one + delta_r_v_inner))

    ft_bare_inner_rel_pct = ((ft_bare_inner_rc_s - ft_ht2020_s) / ft_ht2020_s) * hundred
    ft_ag_inner_rel_pct = ((ft_ag_inner_rc_s - ft_ht2020_s) / ft_ht2020_s) * hundred
    ft_otb_inner_rel_pct = ((ft_otb_inner_rc_s - ft_ht2020_s) / ft_ht2020_s) * hundred
    ft_inner_err_reduction = abs(ft_bare_inner_rel_pct) / abs(ft_ag_inner_rel_pct)

    g_a_zero = (five / three) * (three_q0 / (two_q0 ** 2))
    w0_exp = (m_n_exp_mev - m_p_direct_mev) / m_e_mev
    p0_exp = mp.sqrt(w0_exp ** 2 - one)
    f0_bare = (p0_exp / sixty) * (two * (w0_exp ** 4) - mp.mpf(9) * (w0_exp ** 2) - eight) + (
        one / four
    ) * w0_exp * mp.log(w0_exp + p0_exp)

    rate_pref_unit_vud = (
        (g_f_pred_mev_m2 ** 2)
        * (m_e_mev ** 5)
        * (one + three * (g_a_zero ** 2))
        / (two * (mp.pi ** 3) * hbar_mev_s)
    )
    tau_n_bare_fc_outer_s = one / (rate_pref_unit_vud * (v_ud_bare ** 2) * f_c_bb * (one + delta_r_p_outer))
    tau_n_ag_fc_outer_s = one / (rate_pref_unit_vud * v_ud_ag_sq * f_c_bb * (one + delta_r_p_outer))
    tau_n_bare_full_rc_s = tau_n_bare_fc_outer_s / (one + delta_r_v_inner)
    tau_n_ag_full_rc_s = tau_n_ag_fc_outer_s / (one + delta_r_v_inner)
    tau_n_vud_scale_ratio = (v_ud_bare ** 2) / v_ud_ag_sq
    _ = f0_bare  # retained for audit completeness

    # ── Part (b): Siegert-Miyazawa & H_3(q) Diquark Two-Body Exchange Magnetic Moment ──
    depletion_d0 = three_q0 / (two_q0 ** 2)
    g_ax_sym3 = five / three
    g_ax_qcg = three - four / three_q0
    g_a_qcg = g_ax_qcg * depletion_d0

    g_a_zero_flag_rel_pct = ((g_a_zero - g_a_flag) / g_a_flag) * hundred
    g_a_zero_flag_pull = (g_a_zero - g_a_flag) / g_a_flag_sig
    g_a_zero_pdg_rel_pct = ((g_a_zero - g_a_pdg) / g_a_pdg) * hundred
    g_a_qcg_flag_rel_pct = ((g_a_qcg - g_a_flag) / g_a_flag) * hundred
    g_a_qcg_pdg_rel_pct = ((g_a_qcg - g_a_pdg) / g_a_pdg) * hundred

    # 1-body magnetic moment ratios (obstructed by NucleonMagneticMoment.both_close_iff)
    ratio_sym3_1body = (one + three * g_ax_sym3) / (one - three * g_ax_sym3)
    ratio_qcg_1body = (one + three * g_ax_qcg) / (one - three * g_ax_qcg)
    ratio_sym3_1body_rel_pct = ((ratio_sym3_1body - mu_p_over_mu_n_exp) / abs(mu_p_over_mu_n_exp)) * hundred
    ratio_qcg_1body_rel_pct = ((ratio_qcg_1body - mu_p_over_mu_n_exp) / abs(mu_p_over_mu_n_exp)) * hundred

    g_mag_codata_target = (mu_p_over_mu_n_exp - one) / (three * (mu_p_over_mu_n_exp + one))
    delta_g_req_sym3 = g_mag_codata_target - g_ax_sym3
    delta_g_req_qcg = g_mag_codata_target - g_ax_qcg

    # Primary zero-parameter two-body current: (2,1)-depleted Miyazawa pion-range on Sym^3
    r_pi_p = m_pi_mev / m_p_cal_mev
    delta_g_miy = depletion_d0 * r_pi_p
    g_mag_miy = g_ax_sym3 + delta_g_miy
    mu_p_miy_num = six * (two_q0 ** 2) * m_p_cal_mev + three * three_q0 * m_pi_mev
    mu_n_miy_abs_num = four * (two_q0 ** 2) * m_p_cal_mev + three * three_q0 * m_pi_mev
    ratio_miy = -mu_p_miy_num / mu_n_miy_abs_num
    ratio_miy_from_g = (one + three * g_mag_miy) / (one - three * g_mag_miy)
    ratio_miy_cleared_diff = abs(ratio_miy - ratio_miy_from_g)

    isoscalar_1body = ((one + three * g_ax_sym3) + (one - three * g_ax_sym3)) / six
    isoscalar_miy = ((one + three * g_mag_miy) + (one - three * g_mag_miy)) / six
    isoscalar_shift_res = abs(isoscalar_miy - isoscalar_1body)

    # Closed-form Frechet sigma_pred for ratio_miy(q_0(r_pe), m_e, r_pe, m_pi)
    ddepl_dq = (dthreeq_dq * (two_q0 ** 2) - three_q0 * two * two_q0 * dtwoq_dq) / (two_q0 ** 4)
    dratio_dg = six / ((one - three * g_mag_miy) ** 2)
    dg_miy_dme = -depletion_d0 * m_pi_mev / ((m_e_mev ** 2) * r_pe)
    dg_miy_drpe = ddepl_dq * dq0_drpe * r_pi_p - depletion_d0 * m_pi_mev / (m_e_mev * (r_pe ** 2))
    dg_miy_dmpi = depletion_d0 / m_p_cal_mev
    ratio_miy_sig_pred = abs(dratio_dg) * mp.sqrt(
        (dg_miy_dme * m_e_sig_mev) ** 2
        + (dg_miy_drpe * r_pe_sig) ** 2
        + (dg_miy_dmpi * m_pi_sig_mev) ** 2
    )

    ratio_miy_rel_err = (ratio_miy - mu_p_over_mu_n_exp) / abs(mu_p_over_mu_n_exp)
    ratio_miy_rel_pct = ratio_miy_rel_err * hundred
    ratio_miy_improvement_vs_sym3 = abs(ratio_sym3_1body_rel_pct) / abs(ratio_miy_rel_pct)
    ratio_miy_improvement_vs_table34a = abs(ratio_qcg_1body_rel_pct) / abs(ratio_miy_rel_pct)

    # Pure-q companion two-body current: H_3(q) Jucys-Murphy diquark pole trace on q-CG (0 mass inputs)
    one_v = [one, z0, z0, z0, z0, z0]
    s0_v = [z0, one, z0, z0, z0, z0]
    s1_v = [z0, z0, one, z0, z0, z0]
    j2_v = _mul_nf3(h0, s0_v, s0_v)
    c1_v = _sub_v(_mul_nf3(h0, s1_v, j2_v), _mul_nf3(h0, j2_v, s1_v))
    dc_v = _sub_v(_mul_nf3(h0, s1_v, c1_v), _mul_nf3(h0, c1_v, s1_v))
    chi21_j2_num = _chi21_h3(h0, j2_v)
    chi21_dc_j2_num = _chi21_h3(h0, _mul_nf3(h0, dc_v, j2_v))
    h3_trace_diff = abs(chi21_j2_num - (two_q0 ** 2 - two)) + abs(
        chi21_dc_j2_num - two * (h0 ** 2) * three_q0
    )
    _ = one_v

    delta_g_h3_diquark = (h0 ** 2) * chi21_j2_num
    g_mag_h3_qcg = g_ax_qcg + delta_g_h3_diquark
    ratio_h3_qcg = (one + three * g_mag_h3_qcg) / (one - three * g_mag_h3_qcg)
    ratio_h3_qcg_rel_pct = ((ratio_h3_qcg - mu_p_over_mu_n_exp) / abs(mu_p_over_mu_n_exp)) * hundred
    ratio_h3_improvement_vs_table34a = abs(ratio_qcg_1body_rel_pct) / abs(ratio_h3_qcg_rel_pct)

    assertions = [
        {
            "name": "stage_t2_ademollo_gatto_siegert_miyazawa_h3_symbolic_exact",
            "computed": str(sym_check["total_symbolic_defects"]),
            "expected": "0",
            "tolerance": "0",
            "passed": sym_check["total_symbolic_defects"] == 0,
            "source": "QOU.StandardModel.CabibboFlavorBreakingAndExchangeMagneticMoment (Stage-T2 [CommRing R])",
        },
        {
            "name": "cabibbo_bare_ag_oakes_unitarity_and_h3_traces_85dps_exact",
            "computed": fmt(
                unitarity_bare_res + unitarity_ag_res + unitarity_otb_res + h3_trace_diff + cubic_res,
                30,
            ),
            "expected": "0",
            "tolerance": "1e-85",
            "passed": (
                unitarity_bare_res + unitarity_ag_res + unitarity_otb_res + h3_trace_diff + cubic_res
            )
            < mp.mpf("1e-85"),
            "source": "cabibbo_su3_cayley_unitarity & h3_diquark_pole_commutator_traces",
        },
        {
            "name": "cabibbo_v_us_ademollo_gatto_within_1pct_pdg2024",
            "computed": fmt(abs(v_us_ag_rel_pct), 20),
            "expected": "0",
            "tolerance": "1",
            "passed": abs(v_us_ag_rel_pct) < one,
            "source": "PDG 2024 |V_us| = 0.22431 +/- 0.00085 (-0.920% vs -9.245% bare; 10.05x reduction)",
        },
        {
            "name": "cabibbo_v_ud_ademollo_gatto_within_0p2pct_pdg2024",
            "computed": fmt(abs(v_ud_ag_rel_pct), 20),
            "expected": "0",
            "tolerance": "0.2",
            "passed": abs(v_ud_ag_rel_pct) < mp.mpf("0.2"),
            "source": "PDG 2024 |V_ud| = 0.97373 +/- 0.00031 (+0.129% vs +0.547% bare; 4.23x reduction)",
        },
        {
            "name": "isoscalar_and_cleared_miyazawa_magnetic_ratio_85dps_exact",
            "computed": fmt(ratio_miy_cleared_diff + isoscalar_shift_res, 30),
            "expected": "0",
            "tolerance": "1e-85",
            "passed": (ratio_miy_cleared_diff + isoscalar_shift_res) < mp.mpf("1e-85"),
            "source": "isoscalar_and_axial_invariant_under_exchange & miyazawa_depleted_ratio_bounds",
        },
        {
            "name": "miyazawa_pion_exchange_mu_p_over_mu_n_within_0p15pct_codata",
            "computed": fmt(abs(ratio_miy_rel_pct), 20),
            "expected": "0",
            "tolerance": "0.15",
            "passed": abs(ratio_miy_rel_pct) < mp.mpf("0.15"),
            "source": "CODATA 2022 mu_p/mu_n = -1.45989804 (-0.0937% vs -2.262% Table 3.4a [16]; 24.15x reduction)",
        },
        {
            "name": "h3_diquark_pure_q_mu_p_over_mu_n_within_0p2pct_codata",
            "computed": fmt(abs(ratio_h3_qcg_rel_pct), 20),
            "expected": "0",
            "tolerance": "0.2",
            "passed": abs(ratio_h3_qcg_rel_pct) < mp.mpf("0.2"),
            "source": "CODATA 2022 mu_p/mu_n via pure-q H_3(q) diquark pole shift h_0^2([2]_q^2 - 2) (-0.1703%)",
        },
    ]

    data: dict[str, Any] = {
        "calibration_inputs": {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "h0_85dps": fmt(h0, OUT_DPS),
            "hbar_q0_85dps": fmt(hbar_q0, OUT_DPS),
            "two_q0_85dps": fmt(two_q0, OUT_DPS),
            "three_q0_85dps": fmt(three_q0, OUT_DPS),
            "four_q0_85dps": fmt(four_q0, OUT_DPS),
            "q_octet_dim_two_q_four_q_85dps": fmt(q_octet_dim0, OUT_DPS),
            "gmor_kaon_pion_core_R_Kpi_85dps": fmt(r_kpi0, OUT_DPS),
            "flavor_contrast_eps_F_85dps": fmt(eps_flavor0, OUT_DPS),
            "depletion_factor_three_q_over_two_q_sq_85dps": fmt(depletion_d0, OUT_DPS),
            "m_e_MeV": fmt(m_e_mev, 25),
            "m_e_sigma_MeV": fmt(m_e_sig_mev, 25),
            "mass_ratio_p_e": fmt(r_pe, 25),
            "mass_ratio_p_e_sigma": fmt(r_pe_sig, 25),
            "m_p_calibrated_MeV": fmt(m_p_cal_mev, OUT_DPS),
            "m_pi_charged_MeV": M_PI_CHARGED_STR,
            "m_pi_charged_sigma_MeV": M_PI_CHARGED_SIG_STR,
            "dq0_drpe_analytic": fmt(dq0_drpe, 35),
        },
        "stage_t2_symbolic_verification": sym_check,
        "cabibbo_su3_flavor_breaking": {
            "V_us_bare_85dps": fmt(v_us_bare, OUT_DPS),
            "V_ud_bare_85dps": fmt(v_ud_bare, OUT_DPS),
            "V_us_bare_rel_pct": fmt(v_us_bare_rel_pct, 25),
            "V_us_bare_pull_sigma": fmt(v_us_bare_pull, 20),
            "V_ud_bare_rel_pct": fmt(v_ud_bare_rel_pct, 25),
            "V_ud_bare_pull_sigma": fmt(v_ud_bare_pull, 20),
            "ud_impedance_num_85dps": fmt(ud_imp_num, OUT_DPS),
            "us_crossing_num_85dps": fmt(us_cross_num, OUT_DPS),
            "cabibbo_dressed_den_85dps": fmt(cab_ag_den, OUT_DPS),
            "V_us_ademollo_gatto_85dps": fmt(v_us_ag, OUT_DPS),
            "V_us_ademollo_gatto_sigma_pred": fmt(v_us_ag_sig_pred, 30),
            "V_ud_ademollo_gatto_85dps": fmt(v_ud_ag, OUT_DPS),
            "V_ud_ademollo_gatto_sigma_pred": fmt(v_ud_ag_sig_pred, 30),
            "V_us_pdg2024": fmt(v_us_pdg, 10),
            "V_us_pdg2024_sigma": fmt(v_us_pdg_sig, 10),
            "V_ud_pdg2024": fmt(v_ud_pdg, 10),
            "V_ud_pdg2024_sigma": fmt(v_ud_pdg_sig, 10),
            "V_us_ademollo_gatto_rel_pct": fmt(v_us_ag_rel_pct, 25),
            "V_us_ademollo_gatto_abs_rel_pct": fmt(abs(v_us_ag_rel_pct), 25),
            "V_us_ademollo_gatto_pull_sigma": fmt(v_us_ag_pull, 20),
            "V_ud_ademollo_gatto_rel_pct": fmt(v_ud_ag_rel_pct, 25),
            "V_ud_ademollo_gatto_pull_sigma": fmt(v_ud_ag_pull, 20),
            "V_us_error_reduction_factor": fmt(v_us_err_reduction, 15),
            "V_ud_error_reduction_factor": fmt(v_ud_err_reduction, 15),
            "unitarity_defect_ademollo_gatto": fmt(unitarity_ag_res, 30),
            "oakes_type_b_strange_pole_companion": {
                "V_us_oakes_type_b_85dps": fmt(v_us_otb, OUT_DPS),
                "V_ud_oakes_type_b_85dps": fmt(v_ud_otb, OUT_DPS),
                "V_us_oakes_type_b_rel_pct": fmt(v_us_otb_rel_pct, 25),
                "V_us_oakes_type_b_pull_sigma": fmt(v_us_otb_pull, 20),
                "V_ud_oakes_type_b_rel_pct": fmt(v_ud_otb_rel_pct, 25),
                "V_ud_oakes_type_b_pull_sigma": fmt(v_ud_otb_pull, 20),
            },
            "downstream_superallowed_Ft_and_tau_n": {
                "N_v_bring_schwinger_85dps": fmt(n_v_pred, OUT_DPS),
                "K_beta_s_85dps": fmt(k_beta_s, OUT_DPS),
                "Delta_R_V_inner_used": DELTA_R_V_INNER_STR,
                "Ft_exp_hardy_towner2020_s": fmt(ft_ht2020_s, 10),
                "Ft_exp_hardy_towner2020_sigma_s": fmt(ft_ht2020_sig_s, 10),
                "Ft_bare_tree_s": fmt(ft_bare_tree_s, 25),
                "Ft_ademollo_gatto_tree_s": fmt(ft_ag_tree_s, 25),
                "Ft_bare_with_inner_RC_s": fmt(ft_bare_inner_rc_s, 25),
                "Ft_bare_with_inner_RC_rel_pct": fmt(ft_bare_inner_rel_pct, 20),
                "Ft_ademollo_gatto_with_inner_RC_s": fmt(ft_ag_inner_rc_s, OUT_DPS),
                "Ft_ademollo_gatto_with_inner_RC_rel_pct": fmt(ft_ag_inner_rel_pct, 20),
                "Ft_ademollo_gatto_with_inner_RC_abs_rel_pct": fmt(abs(ft_ag_inner_rel_pct), 20),
                "Ft_inner_RC_error_reduction_factor": fmt(ft_inner_err_reduction, 15),
                "Ft_oakes_type_b_with_inner_RC_s": fmt(ft_otb_inner_rc_s, 25),
                "Ft_oakes_type_b_with_inner_RC_rel_pct": fmt(ft_otb_inner_rel_pct, 20),
                "tau_n_vud_sq_scaling_factor": fmt(tau_n_vud_scale_ratio, 25),
                "tau_n_bare_fC_outer_s": fmt(tau_n_bare_fc_outer_s, 25),
                "tau_n_ademollo_gatto_fC_outer_s": fmt(tau_n_ag_fc_outer_s, 25),
                "tau_n_bare_full_RC_s": fmt(tau_n_bare_full_rc_s, 25),
                "tau_n_ademollo_gatto_full_RC_s": fmt(tau_n_ag_full_rc_s, 25),
                "tau_n_pdg2024_s": fmt(tau_n_pdg_s, 10),
                "tau_n_pdg2024_sigma_s": fmt(tau_n_pdg_sig_s, 10),
            },
        },
        "siegert_miyazawa_exchange_magnetic_moment": {
            "g_A_zero_depleted_85dps": fmt(g_a_zero, OUT_DPS),
            "g_A_zero_vs_flag2024_rel_pct": fmt(g_a_zero_flag_rel_pct, 20),
            "g_A_zero_vs_flag2024_abs_rel_pct": fmt(abs(g_a_zero_flag_rel_pct), 20),
            "g_A_zero_vs_flag2024_pull_sigma": fmt(g_a_zero_flag_pull, 20),
            "g_A_zero_vs_pdg2024_rel_pct": fmt(g_a_zero_pdg_rel_pct, 20),
            "g_A_qcg_85dps": fmt(g_a_qcg, OUT_DPS),
            "g_A_qcg_vs_flag2024_rel_pct": fmt(g_a_qcg_flag_rel_pct, 20),
            "g_A_qcg_vs_pdg2024_rel_pct": fmt(g_a_qcg_pdg_rel_pct, 20),
            "G_ax_sym3": fmt(g_ax_sym3, 25),
            "G_ax_qcg_85dps": fmt(g_ax_qcg, OUT_DPS),
            "G_mag_codata_target_85dps": fmt(g_mag_codata_target, OUT_DPS),
            "delta_G_required_from_sym3": fmt(delta_g_req_sym3, 25),
            "delta_G_required_from_qcg": fmt(delta_g_req_qcg, 25),
            "mu_p_over_mu_n_exp_codata2022": fmt(mu_p_over_mu_n_exp, 25),
            "mu_p_over_mu_n_sigma_codata2022": fmt(mu_p_over_mu_n_sig, 25),
            "mu_p_over_mu_n_sym3_1body": "-1.5",
            "mu_p_over_mu_n_sym3_1body_rel_pct": fmt(ratio_sym3_1body_rel_pct, 20),
            "mu_p_over_mu_n_qcg_1body_table34a_85dps": fmt(ratio_qcg_1body, OUT_DPS),
            "mu_p_over_mu_n_qcg_1body_table34a_rel_pct": fmt(ratio_qcg_1body_rel_pct, 20),
            "delta_G_miyazawa_depleted_85dps": fmt(delta_g_miy, OUT_DPS),
            "delta_iv_three_delta_G_miyazawa_85dps": fmt(three * delta_g_miy, OUT_DPS),
            "G_mag_miyazawa_depleted_85dps": fmt(g_mag_miy, OUT_DPS),
            "mu_p_over_mu_n_miyazawa_85dps": fmt(ratio_miy, OUT_DPS),
            "mu_p_over_mu_n_miyazawa_abs_85dps": fmt(abs(ratio_miy), OUT_DPS),
            "mu_p_over_mu_n_miyazawa_sigma_pred": fmt(ratio_miy_sig_pred, 30),
            "mu_p_over_mu_n_miyazawa_rel_pct": fmt(ratio_miy_rel_pct, 25),
            "mu_p_over_mu_n_miyazawa_abs_rel_pct": fmt(abs(ratio_miy_rel_pct), 25),
            "miyazawa_error_reduction_vs_sym3": fmt(ratio_miy_improvement_vs_sym3, 15),
            "miyazawa_error_reduction_vs_table34a": fmt(ratio_miy_improvement_vs_table34a, 15),
            "isoscalar_moment_sum_shift": fmt(isoscalar_shift_res, 30),
            "h3_diquark_pure_q_companion": {
                "chi21_J2_q_sq_plus_q_inv_sq_85dps": fmt(chi21_j2_num, OUT_DPS),
                "chi21_double_comm_J2_85dps": fmt(chi21_dc_j2_num, OUT_DPS),
                "delta_G_h3_diquark_pole_85dps": fmt(delta_g_h3_diquark, OUT_DPS),
                "G_mag_h3_qcg_85dps": fmt(g_mag_h3_qcg, OUT_DPS),
                "mu_p_over_mu_n_h3_qcg_85dps": fmt(ratio_h3_qcg, OUT_DPS),
                "mu_p_over_mu_n_h3_qcg_abs_85dps": fmt(abs(ratio_h3_qcg), OUT_DPS),
                "mu_p_over_mu_n_h3_qcg_rel_pct": fmt(ratio_h3_qcg_rel_pct, 25),
                "mu_p_over_mu_n_h3_qcg_abs_rel_pct": fmt(abs(ratio_h3_qcg_rel_pct), 25),
                "h3_diquark_error_reduction_vs_table34a": fmt(ratio_h3_improvement_vs_table34a, 15),
            },
        },
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--write-witness", action="store_true", help="Write witness JSON (default)")
    parser.add_argument("--no-write-witness", action="store_true", help="Skip writing witness JSON")
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    if not all(bool(a["passed"]) for a in assertions):
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    cab = data["cabibbo_su3_flavor_breaking"]
    ftd = cab["downstream_superallowed_Ft_and_tau_n"]
    mag = data["siegert_miyazawa_exchange_magnetic_moment"]
    h3c = mag["h3_diquark_pure_q_companion"]

    print(f"q0 (proton, 85 dps)         : {data['calibration_inputs']['q0_proton_85dps'][:36]}...")
    print(
        f"|V_us| bare -> AG dressed   : {cab['V_us_bare_85dps'][:10]} ({cab['V_us_bare_rel_pct'][:7]}%) -> "
        f"{cab['V_us_ademollo_gatto_85dps'][:10]} ({cab['V_us_ademollo_gatto_rel_pct'][:7]}%, "
        f"{cab['V_us_error_reduction_factor'][:5]}x reduction)"
    )
    print(
        f"|V_ud| bare -> AG dressed   : {cab['V_ud_bare_85dps'][:10]} (+{cab['V_ud_bare_rel_pct'][:6]}%) -> "
        f"{cab['V_ud_ademollo_gatto_85dps'][:10]} (+{cab['V_ud_ademollo_gatto_rel_pct'][:6]}%, "
        f"{cab['V_ud_error_reduction_factor'][:5]}x reduction)"
    )
    print(
        f"Ft (with inner Delta_R^V)   : {ftd['Ft_bare_with_inner_RC_s'][:9]} s ({ftd['Ft_bare_with_inner_RC_rel_pct'][:6]}%) -> "
        f"{ftd['Ft_ademollo_gatto_with_inner_RC_s'][:9]} s ({ftd['Ft_ademollo_gatto_with_inner_RC_rel_pct'][:6]}%)"
    )
    print(
        f"mu_p/mu_n 1-body -> Miyazawa: {mag['mu_p_over_mu_n_qcg_1body_table34a_85dps'][:11]} "
        f"({mag['mu_p_over_mu_n_qcg_1body_table34a_rel_pct'][:7]}%) -> "
        f"{mag['mu_p_over_mu_n_miyazawa_85dps'][:11]} ({mag['mu_p_over_mu_n_miyazawa_rel_pct'][:8]}%, "
        f"{mag['miyazawa_error_reduction_vs_table34a'][:5]}x reduction)"
    )
    print(
        f"mu_p/mu_n pure-q H_3(q) pole: {h3c['mu_p_over_mu_n_h3_qcg_85dps'][:11]} "
        f"({h3c['mu_p_over_mu_n_h3_qcg_rel_pct'][:8]}%, {h3c['h3_diquark_error_reduction_vs_table34a'][:5]}x reduction)"
    )
    print(
        f"g_A^(0)(q0) invariant       : {mag['g_A_zero_depleted_85dps'][:10]} "
        f"({mag['g_A_zero_vs_flag2024_rel_pct'][:7]}% vs FLAG 2024)"
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "cabibbo-flavor-breaking-and-exchange-moment-probe",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "probes",
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit probe for Stage-T2 SU(3)_F Ademollo-Gatto q-octet "
            "Cayley Cabibbo dressing (|V_us| = 0.22225, -0.92% vs -9.24% bare; |V_ud| = 0.97499, "
            "+0.13% vs +0.55% bare) and Siegert-Miyazawa / H_3(q) two-body exchange magnetic "
            "moment (mu_p/mu_n = -1.46127, -0.094% vs -2.26% 1-body, leaving g_A^(0) = 1.25450 invariant)."
        )
        wb.set_content_block("prop:cabibbo-flavor-breaking-and-exchange-moment")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["calibration_inputs"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
