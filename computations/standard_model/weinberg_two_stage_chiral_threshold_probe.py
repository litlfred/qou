#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: Stage-T2 two-stage projective Georgi-Quinn-Weinberg
Left-Right chiral / Type-B threshold RG running (M_U(q_0) -> M_R(q_0) -> M_Z(q_0)), closed-form
2-loop leading-log stability check, and locked bottle-vs-beam free-neutron lifetime tau_n^*(q_0)
experimental discriminator (Wave-5 Phase 5C: qou-w5e5).

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 ModuleCat, 0 [Field], 0 field_simp, 0 classical, 0 R):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/TwoStageWeinbergThresholdRG.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton").
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean; probe-float64-guard.py --strict clean).
  - Zero numeric root finders, quadratures, ODE solvers, grid scans, fits, or inline float literals
    (nonexact-compute-audit.py clean): Bring-Schwinger cubics use closed-form Cardano/Vieta roots,
    2-loop RG shifts use Amaldi-de Boer-Furstenau closed-form analytic leading logarithms, and all
    multiple pre-existing derived scale candidates record selected = "none".
"""

from __future__ import annotations

import argparse
import json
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
from named_inputs import NI as _NI  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

# CAL-3 charged-pion rest mass input (MeV)
M_PI_CHARGED_STR = "139.57039"

# Strictly isolated empirical comparison-boundary table (NEVER used upstream in any model formula)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_sin2_msbar_mz": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
    "pdg2024_sin2_msbar_mz_unc": _NI.uncertainty("SIN2_THETA_W_MSBAR_PDG2024"),
    "pdg2024_alpha_em_inv_mz_msbar": "127.951",
    "pdg2024_alpha_s_mz": "0.1180",
    "pdg2024_alpha_s_mz_unc": "0.0009",
    "pdg2024_mw_gev": "80.3692",
    "pdg2024_mz_gev": _NI.str("M_Z_GEV_PDG2024"),
    "hardy_towner2020_ft_s": "3072.27",
    "hardy_towner2020_ft_unc_s": "0.72",
    "ucntau2021_tau_n_bottle_s": "877.75",
    "ucntau2021_tau_n_bottle_unc_s": "0.36",
    "pdg2024_tau_n_bottle_avg_s": "878.4",
    "pdg2024_tau_n_bottle_avg_unc_s": "0.5",
    "yue2013_nist_tau_n_beam_s": "887.7",
    "yue2013_nist_tau_n_beam_unc_s": "2.2",
    "pdg2024_lambda_axial": "1.2754",
    "pdg2024_lambda_axial_unc": "0.0013",
    "wilkinson1982_neutron_fC": "1.6887",
}


def _codata_mpf(name: str) -> tuple[mp.mpf, mp.mpf]:
    entry = codata(name)
    unc = entry.uncertainty_str if entry.has_uncertainty else "0"
    return mp.mpf(entry.value_str), mp.mpf(unc)


def _binom(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    for i in range(k):
        num = num * (n - i) // (i + 1)
    return num


def _qbal(k: int, qv: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    return (qv ** k - qv ** (-k)) / (qv - one / qv)


def _two_mul_plancherel(m: int, hv: mp.mpf) -> mp.mpf:
    acc = mp.mpf(0)
    for j in range(m + 1):
        acc += mp.mpf(_binom(m + j, 2 * j)) * (hv ** (2 * j))
    return acc


def _solve_real_cubic_closed_form(
    ca: mp.mpf, cb: mp.mpf, cc: mp.mpf, cd: mp.mpf, branch_upper_bound: mp.mpf
) -> mp.mpf:
    """Exact Cardano / Vieta closed-form root of ca * a^3 + cb * a^2 + cc * a + cd = 0
    in (0, branch_upper_bound) with zero numerical root-finding."""
    zero = mp.mpf(0)
    two = mp.mpf(2)
    three = mp.mpf(3)
    twenty_seven = mp.mpf(27)
    b = cb / ca
    c = cc / ca
    d = cd / ca
    p = c - (b ** 2) / three
    qd = (two * (b ** 3)) / twenty_seven - (b * c) / three + d
    disc = (qd / two) ** 2 + (p / three) ** 3
    if disc >= zero:
        s = mp.sqrt(disc)
        u = -mp.cbrt(qd / two + s) if qd >= zero else mp.cbrt(-qd / two + s)
        v = -(p / three) / u
        return u + v - b / three
    r = two * mp.sqrt(-p / three)
    theta = mp.acos((three * qd) / (p * r)) / three
    candidates = [
        r * mp.cos(theta - two * mp.pi * mp.mpf(k) / three) - b / three
        for k in range(3)
    ]
    in_branch = [x for x in candidates if zero < x < branch_upper_bound]
    if len(in_branch) != 1:
        raise ValueError(f"Expected unique positive cubic branch root, got {in_branch}")
    return in_branch[0]


def _two_loop_leading_log_shift(
    inv_a_hi: list[mp.mpf],
    b1_vec: list[mp.mpf],
    b2_mat: list[list[mp.mpf]],
    l_step: mp.mpf,
) -> tuple[list[mp.mpf], list[mp.mpf]]:
    """Exact closed-form 2-loop leading-log RG step (Amaldi, de Boer & Furstenau 1991, eq. 6):
    inv_a_lo^(1)[i] = inv_a_hi[i] + b1[i] * L
    delta^(2)[i] = sum_j (b_{ij} / (4 pi b_j)) * ln((inv_a_hi[j] + b_j L) / inv_a_hi[j])
    (or (b_{ij} / (4 pi)) * (L / inv_a_hi[j]) if b_j == 0).
    Zero ODE discretization, zero iteration, zero rootfinding.
    """
    four_pi = mp.mpf(4) * mp.pi
    inv_a_1loop = [inv_a_hi[i] + b1_vec[i] * l_step for i in range(3)]
    delta_2loop = [mp.mpf(0), mp.mpf(0), mp.mpf(0)]
    for j in range(3):
        if b1_vec[j] == mp.mpf(0):
            factor_j = l_step / (four_pi * inv_a_hi[j])
        else:
            ratio_j = inv_a_1loop[j] / inv_a_hi[j]
            if ratio_j <= mp.mpf(0):
                raise ValueError(f"1-loop coupling hit Landau pole in leading-log step (j={j})")
            factor_j = mp.log(ratio_j) / (four_pi * b1_vec[j])
        for i in range(3):
            delta_2loop[i] += b2_mat[i][j] * factor_j
    inv_a_2loop = [inv_a_1loop[i] + delta_2loop[i] for i in range(3)]
    return inv_a_1loop, inv_a_2loop


def _sm_two_loop_matrix(nh_int: int) -> list[list[mp.mpf]]:
    """Exact rational Machacek-Vaughn 2-loop gauge matrix b_{ij} for N_g = 3 SM with N_H doublets."""
    nh = mp.mpf(nh_int)
    return [
        [
            mp.mpf(19) / mp.mpf(5) + (mp.mpf(9) / mp.mpf(50)) * nh,
            mp.mpf(9) / mp.mpf(5) + (mp.mpf(9) / mp.mpf(10)) * nh,
            mp.mpf(44) / mp.mpf(5),
        ],
        [
            mp.mpf(3) / mp.mpf(5) + (mp.mpf(3) / mp.mpf(10)) * nh,
            mp.mpf(11) / mp.mpf(3) + (mp.mpf(13) / mp.mpf(6)) * nh,
            mp.mpf(12),
        ],
        [
            mp.mpf(11) / mp.mpf(10),
            mp.mpf(9) / mp.mpf(2),
            -mp.mpf(26),
        ],
    ]


def _lr_effective_two_loop_matrix(n_phi: int, n_chi: int, n_delta: int) -> list[list[mp.mpf]]:
    """Effective 3x3 2-loop gauge matrix on (alpha_1^eff, alpha_{2L}, alpha_3) above M_R under D-parity
    (alpha_{2R} = alpha_{2L}, alpha_1^{-1} = (3/5) alpha_{2R}^{-1} + (2/5) alpha_{BL}^{-1})."""
    np_v = mp.mpf(n_phi)
    nc_v = mp.mpf(n_chi)
    nd_v = mp.mpf(n_delta)

    b_bl_bl = mp.mpf(7) / mp.mpf(2) + (mp.mpf(9) / mp.mpf(8)) * nc_v + mp.mpf(27) * nd_v
    b_bl_2 = mp.mpf(9) / mp.mpf(2) + (mp.mpf(9) / mp.mpf(4)) * nc_v + mp.mpf(36) * nd_v
    b_bl_3 = mp.mpf(4)

    b_2_bl = mp.mpf(3) / mp.mpf(2) + (mp.mpf(3) / mp.mpf(4)) * nc_v + mp.mpf(9) * nd_v
    b_2_2 = (
        mp.mpf(11) / mp.mpf(3)
        + (mp.mpf(22) / mp.mpf(3)) * np_v
        + (mp.mpf(13) / mp.mpf(6)) * nc_v
        + (mp.mpf(56) / mp.mpf(3)) * nd_v
    )
    b_2_3 = mp.mpf(12)

    b_3_bl = mp.mpf(1) / mp.mpf(2)
    b_3_2 = mp.mpf(9)
    b_3_3 = -mp.mpf(26)

    three_fifths = mp.mpf(3) / mp.mpf(5)
    two_fifths = mp.mpf(2) / mp.mpf(5)
    b_1_1 = two_fifths * b_bl_bl + three_fifths * b_2_bl
    b_1_2 = two_fifths * b_bl_2 + three_fifths * b_2_2
    b_1_3 = two_fifths * b_bl_3 + three_fifths * b_2_3
    return [
        [b_1_1, b_1_2, b_1_3],
        [b_2_bl, b_2_2, b_2_3],
        [b_3_bl, b_3_2, b_3_3],
    ]


def _verify_symbolic_stage_t2() -> dict[str, Any]:
    """Exact SymPy verification of every Stage-T2 [CommRing R] identity in TwoStageWeinbergThresholdRG.lean."""
    inv_au, b1u, b2u, lu, b1i, b2i, li = sp.symbols("inv_aU b1_UV b2_UV L_UV b1_IR b2_IR L_IR")
    inv_a1 = inv_au + b1u * lu + b1i * li
    inv_a2 = inv_au + b2u * lu + b2i * li
    num = 3 * inv_a2
    den = 5 * inv_a1 + 3 * inv_a2

    gqw_2stage_defect = int(
        sp.simplify((8 * num - 3 * den) - (-15 * ((b1u - b2u) * lu + (b1i - b2i) * li))) != 0
    )

    num_desert = 3 * (inv_au + b2i * (lu + li))
    den_desert = 5 * (inv_au + b1i * (lu + li)) + 3 * (inv_au + b2i * (lu + li))
    desert_shift_defect = int(
        sp.simplify(
            ((8 * num - 3 * den) - (8 * num_desert - 3 * den_desert))
            - 15 * ((b1i - b2i) - (b1u - b2u)) * lu
        )
        != 0
    )

    ng, nh, nphi, nchi, ndelta, tuv, tir = sp.symbols("Ng NH NPhi Nchi NDelta t_UV t_IR")
    sm_b1 = 40 * ng + 3 * nh
    sm_b2 = 40 * ng - 220 + 5 * nh
    sm_b3 = 40 * ng - 330
    lr_bbl = 40 * ng + 15 * nchi + 90 * ndelta
    lr_b2 = 40 * ng - 220 + 10 * nphi + 5 * nchi + 20 * ndelta
    lr_b1 = 40 * ng - 132 + 6 * nphi + 9 * nchi + 48 * ndelta

    emb_defect = int(sp.simplify(5 * lr_b1 - (3 * lr_b2 + 2 * lr_bbl)) != 0) + int(
        sp.simplify(5 * (lr_b1 - lr_b2) - 2 * (lr_bbl - lr_b2)) != 0
    )
    diff_defect = (
        int(sp.simplify((sm_b1 - sm_b2) - (220 - 2 * nh)) != 0)
        + int(sp.simplify((lr_b1 - lr_b2) - (88 - 4 * nphi + 4 * nchi + 28 * ndelta)) != 0)
        + int(sp.simplify((lr_b2 - sm_b3) - (110 + 10 * nphi + 5 * nchi + 20 * ndelta)) != 0)
    )

    a1_ts = inv_au + lr_b1 * tuv + sm_b1 * tir
    a2_ts = inv_au + lr_b2 * tuv + sm_b2 * tir
    a3_ts = inv_au + sm_b3 * tuv + sm_b3 * tir
    tri_ts = 115 * a1_ts - 333 * a2_ts + 218 * a3_ts
    expected_tri = -(13860 + 2640 * nphi + 630 * nchi + 1140 * ndelta) * tuv - 1320 * (nh - 1) * tir
    tri_defect = int(sp.simplify(tri_ts - expected_tri) != 0)

    inv_aem_sym = (5 * a1_ts + 3 * a2_ts) / sp.Integer(3)
    a3_rel_defect = int(sp.simplify(218 * a3_ts - ((402 * a2_ts - 69 * inv_aem_sym) + tri_ts)) != 0)

    k_s, fc_s, v_s, do_s, drv_s, l1_s, l2_s = sp.symbols("K fC v dOut dRV l1 l2")
    g00 = 2 * k_s * v_s * drv_s
    gn1 = k_s * fc_s * v_s * do_s * drv_s * (1 + 3 * l1_s ** 2)
    gn2 = k_s * fc_s * v_s * do_s * drv_s * (1 + 3 * l2_s ** 2)
    disc_defect = int(sp.simplify((1 + 3 * l2_s ** 2) * gn1 - (1 + 3 * l1_s ** 2) * gn2) != 0) + int(
        sp.simplify(2 * (gn1 - gn2) - 3 * fc_s * do_s * g00 * (l1_s ** 2 - l2_s ** 2)) != 0
    )

    tot = gqw_2stage_defect + desert_shift_defect + emb_defect + diff_defect + tri_defect + a3_rel_defect + disc_defect
    return {
        "total_symbolic_defects": tot,
        "gqw_two_stage_threshold_identity_defect": gqw_2stage_defect,
        "gqw_two_stage_vs_single_desert_shift_defect": desert_shift_defect,
        "lr_hypercharge_embedding_defect": emb_defect,
        "beta_generation_independence_defect": diff_defect,
        "two_stage_coupling_triangle_shift_defect": tri_defect,
        "inv_alpha3_triangle_relation_defect": a3_rel_defect,
        "fixed_ft_axial_discriminator_defect": disc_defect,
    }


def _verify_symbolic_three_stage() -> dict[str, Any]:
    """Exact SymPy check of the three-stage identities (TwoStageWeinbergThreeStageRG.lean):
    GQW numerator/denominator identity over three stages, and the three-stage triangle law
    T_SM1 = -(13860 + 2640 NPhi + 630 Nchi + 1140 NDelta) t_UV - 1320 (NH_mid - 1) t_mid - 1320 (NH_IR - 1) t_IR."""
    inv_au, b1u, b2u, lu, b1m, b2m, lm, b1i, b2i, li = sp.symbols(
        "inv_aU b1_UV b2_UV L_UV b1_mid b2_mid L_mid b1_IR b2_IR L_IR"
    )
    a1 = inv_au + b1u * lu + b1m * lm + b1i * li
    a2 = inv_au + b2u * lu + b2m * lm + b2i * li
    gqw3_defect = int(
        sp.expand((8 * (3 * a2) - 3 * (5 * a1 + 3 * a2))
                  - (-15 * ((b1u - b2u) * lu + (b1m - b2m) * lm + (b1i - b2i) * li))) != 0
    )
    ng, nhm, nhi, nphi, nchi, ndelta, tuv, tmid, tir = sp.symbols(
        "Ng NH_mid NH_IR NPhi Nchi NDelta t_UV t_mid t_IR"
    )

    def sm_b(nh: Any) -> tuple[Any, Any, Any]:
        return 40 * ng + 3 * nh, 40 * ng - 220 + 5 * nh, 40 * ng - 330

    lr_b1 = 40 * ng - 132 + 6 * nphi + 9 * nchi + 48 * ndelta
    lr_b2 = 40 * ng - 220 + 10 * nphi + 5 * nchi + 20 * ndelta
    lr_b3 = 40 * ng - 330
    m1, m2, m3 = sm_b(nhm)
    i1, i2, i3 = sm_b(nhi)
    u1 = inv_au + lr_b1 * tuv + m1 * tmid + i1 * tir
    u2 = inv_au + lr_b2 * tuv + m2 * tmid + i2 * tir
    u3 = inv_au + lr_b3 * tuv + m3 * tmid + i3 * tir
    tri = 115 * u1 - 333 * u2 + 218 * u3
    expected = (-(13860 + 2640 * nphi + 630 * nchi + 1140 * ndelta) * tuv
                - 1320 * (nhm - 1) * tmid - 1320 * (nhi - 1) * tir)
    tri3_defect = int(sp.expand(tri - expected) != 0)
    return {
        "total_symbolic_defects": gqw3_defect + tri3_defect,
        "gqw_three_stage_threshold_identity_defect": gqw3_defect,
        "three_stage_coupling_triangle_shift_defect": tri3_defect,
    }


def _three_stage_row(
    inv_aem_mz: mp.mpf,
    inv_au_kashaev: mp.mpf,
    stages: list[tuple[list[mp.mpf], list[list[mp.mpf]], mp.mpf]],
) -> dict[str, Any]:
    """Multi-stage one-loop + closed-form two-loop leading-log run, UV stage first.
    stages = [(b1_vec, b2_mat, L), ...] ordered from M_U down to M_Z.
    Route B fixes alpha_U^{-1} from the internal alpha_EM^{-1}(M_Z) at one loop; Route A uses Kashaev."""
    two = mp.mpf(2)
    three = mp.mpf(3)
    five = mp.mpf(5)
    eight = mp.mpf(8)
    one = mp.mpf(1)
    d1 = sum((b[0] * l for b, _, l in stages), mp.mpf(0))
    d2 = sum((b[1] * l for b, _, l in stages), mp.mpf(0))
    inv_au_b = (three * inv_aem_mz - (five * d1 + three * d2)) / eight
    out: dict[str, Any] = {"inv_au_b": inv_au_b}
    for route, start in (("b", inv_au_b), ("a", inv_au_kashaev)):
        a1l = [start, start, start]
        a2l = [start, start, start]
        for b1v, b2m, l_step in stages:
            a1l, _ = _two_loop_leading_log_shift(a1l, b1v, b2m, l_step)
            _, a2l = _two_loop_leading_log_shift(a2l, b1v, b2m, l_step)
        if route == "b":
            num = three * a1l[1]
            den = five * a1l[0] + three * a1l[1]
            sin2_1l = num / den
        else:
            sin2_1l = a1l[1] / ((five / three) * a1l[0] + a1l[1])
        inv_aem_1l = (five / three) * a1l[0] + a1l[1]
        inv_aem_2l = (five / three) * a2l[0] + a2l[1]
        out[route] = {
            "a_1l": a1l,
            "a_2l": a2l,
            "inv_aem_1l": inv_aem_1l,
            "sin2_1l": sin2_1l,
            "as_1l": one / a1l[2],
            "sin2_2l": a2l[1] / inv_aem_2l,
            "as_2l": one / a2l[2],
        }
    _ = two
    return out


def run_probe(stages: int = 2, kh_scan: bool = False) -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    sym_check = _verify_symbolic_stage_t2()

    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    seven = mp.mpf(7)
    eight = mp.mpf(8)
    ten = mp.mpf(10)
    fifteen = mp.mpf(15)
    thirty = mp.mpf(30)
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    million = mp.mpf(10) ** 6
    pi = mp.pi

    q0 = q_at(WORK_DPS)
    vol_41 = vol_4_1_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    hbar_q0 = one - qi0
    u0_sweedler = q0 ** 2 - one
    q2 = q0 + qi0
    q3 = q0 ** 2 + one + qi0 ** 2
    q4 = (h0 ** 2 + two) * q2
    q6 = _qbal(6, q0)
    q8 = _qbal(8, q0)
    q9 = _qbal(9, q0)
    q10 = _qbal(10, q0)

    # CAL-1/2/3 & SI-2019 physical constants (zero float64)
    m_e_mev, _ = _codata_mpf("electron mass energy equivalent in MeV")
    r_pe, _ = _codata_mpf("proton-electron mass ratio")
    m_pi_mev = mp.mpf(M_PI_CHARGED_STR)
    m_p_mev = m_e_mev * r_pe
    m_e_gev = m_e_mev / thousand
    m_p_gev = m_p_mev / thousand
    m_mu_qou_mev = m_e_mev * vol_41 / (hbar_q0 ** 2)

    h_planck_j_s, _ = _codata_mpf("planck constant")
    e_charge_c, _ = _codata_mpf("elementary charge")
    hbar_mev_s = h_planck_j_s / (two * pi * e_charge_c * million)

    # ── 1. Internal Zero-Fit Bring-Schwinger Electroweak Couplings & Boson Scales ──
    h_hab = q2 / (eight * pi)
    t_em = q0 * q9 * q10 + two / (three * pi)
    # Form-C alpha cubic (owner tap "Move them all to Form C", 2026-12-27): the Form-B coefficient
    # h^2 H minus c2 = H (zeta(3) - Li_3(q^-2)) / (8 pi), q^-2 = (1 - hbar_q)^2.
    alpha_em_form_c = _solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab - h_hab * (mp.zeta(3) - mp.polylog(3, (1 - hbar_q0) ** 2)) / (8 * mp.pi), -h_hab, -t_em, one, two / t_em
    )
    inv_aem_0_qou = one / alpha_em_form_c
    a2pi = alpha_em_form_c / (two * pi)

    t_ew = q0 * (q2 / two) * q4 * q6 * q8 + one / pi
    # Form-B EW alpha_v cubic: alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_v = _solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab, -h_hab, t_ew, -one, two / t_ew
    )
    n_v = one / alpha_v
    v_weak_mev = n_v * m_p_mev
    v_ew_qou_gev = v_weak_mev / thousand
    g_f_mev_m2 = one / (mp.sqrt(two) * (v_weak_mev ** 2))
    k_beta_s = two * (pi ** 3) * hbar_mev_s * mp.log(two) / ((g_f_mev_m2 ** 2) * (m_e_mev ** 5))

    tp2 = _two_mul_plancherel(2, h0)
    tp3 = _two_mul_plancherel(3, h0)
    r_zw = (tp3 * (q2 ** 2)) / (tp2 * four)
    c2_w_os = one / (r_zw ** 2)
    s2_w_os = one - c2_w_os

    mw_over_mp_l0 = mp.sqrt(pi * alpha_em_form_c / s2_w_os) * n_v
    mz_over_mp_l0 = mw_over_mp_l0 * r_zw
    drho_yt1 = three / (mp.mpf(32) * (pi ** 2))
    dr_weak_1l = (alpha_em_form_c / (four * pi * s2_w_os)) * (
        ((seven - four * s2_w_os) / two) * mp.log(c2_w_os) + six
    )
    dr_vp_l0 = (alpha_em_form_c / (three * pi)) * (
        (mp.log((mz_over_mp_l0 * r_pe) ** 2) - five / three)
        + (mp.log((mz_over_mp_l0 * m_p_mev / m_mu_qou_mev) ** 2) - five / three)
        + (mp.mpf(14) / three) * (mp.log(mz_over_mp_l0 ** 2) - five / three)
    )
    dr_sirlin_1step = dr_vp_l0 - (c2_w_os / s2_w_os) * drho_yt1 + dr_weak_1l
    mz_over_mp_l2 = mz_over_mp_l0 / mp.sqrt(one - dr_sirlin_1step)
    mw_over_mp_l2 = mz_over_mp_l2 / r_zw
    mz_qou_gev = mz_over_mp_l2 * m_p_mev / thousand
    mw_qou_gev = mw_over_mp_l2 * m_p_mev / thousand

    d_inva_vp_qou = (two / (three * pi)) * (
        mp.log(mz_over_mp_l2 * r_pe)
        + mp.log(mz_over_mp_l2 * m_p_mev / m_mu_qou_mev)
        + (mp.mpf(14) / three) * mp.log(mz_over_mp_l2)
    )
    inv_aem_mz_qou = inv_aem_0_qou - d_inva_vp_qou

    inv_au_tew = t_ew / (two * pi)
    inv_au_kashaev = (four * pi / three) / hbar_q0

    # ── 2. Pre-Existing Derived Chiral / Type-B Intermediate M_R(q_0) and UV M_U(q_0) Scales ──
    z_m4 = (q0 ** 3) / (q0 ** 2 + one)
    tr_m4_p1_abs = abs((h0 ** 5) * z_m4 * (z_m4 ** 2 - h0 * z_m4 - one))

    mr_candidates: dict[str, tuple[str, mp.mpf]] = {
        "MR_TypeB_Markov_sq": (
            "M_Z(q_0) / |tr_{M,4}(P_1(q_0))|^2 (#13260 Type-B boundary pole squared Markov trace)",
            mz_qou_gev / (tr_m4_p1_abs ** 2),
        ),
        "MR_Sweedler_k12_neutrino": (
            "M_Z(q_0) * (q_0^2 - 1)^{-12} (NeutrinoUnknotSweedlerMassLift 6-hop k = 12 exponent)",
            mz_qou_gev * (u0_sweedler ** (-12)),
        ),
        "MR_Sweedler_k14_7hop": (
            "M_Z(q_0) * (q_0^2 - 1)^{-14} (NeutrinoUnknotSweedlerMassLift 7-hop k = 14 exponent)",
            mz_qou_gev * (u0_sweedler ** (-14)),
        ),
        "MR_Sweedler_k15_color_bring": (
            "M_Z(q_0) * (q_0^2 - 1)^{-15} (N_c * 5 = 15 color-Bring Sweedler step)",
            mz_qou_gev * (u0_sweedler ** (-15)),
        ),
    }

    mu_candidates: dict[str, tuple[str, mp.mpf]] = {
        "MU_Sweedler_k20_lcm45": (
            "M_Z(q_0) * (q_0^2 - 1)^{-20} (sm8w lcm(4, 5) = 20 Sweedler-Bring step)",
            mz_qou_gev * (u0_sweedler ** (-20)),
        ),
        "MU_Sweedler_k21": (
            "M_Z(q_0) * (q_0^2 - 1)^{-21} (sm8w k = 21 Sweedler step)",
            mz_qou_gev * (u0_sweedler ** (-21)),
        ),
        "MU_Lambda_EWB_cubic": (
            "v_EW(q_0)^5 / (m_e * m_p(q_0)^3) (NeutrinoUnknotSweedlerMassLift cubic Weinberg UV scale)",
            (v_ew_qou_gev ** 5) / (m_e_gev * (m_p_gev ** 3)),
        ),
        "MU_Seesaw_Sweedler12": (
            "v_EW(q_0)^2 / ((q_0^2 - 1)^{12} * m_e) (NeutrinoUnknotSweedlerMassLift dim-5 seesaw scale)",
            (v_ew_qou_gev ** 2) / ((u0_sweedler ** 12) * m_e_gev),
        ),
    }

    sin2_pdg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_sin2_msbar_mz"])
    sin2_pdg_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_sin2_msbar_mz_unc"])
    as_pdg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_alpha_s_mz"])
    as_pdg_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_alpha_s_mz_unc"])
    inv_aem_pdg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_alpha_em_inv_mz_msbar"])

    # ── 3. Single-Desert Minimal-SM (N_H = 1) vs Type-B Two-Channel Higgs (N_H = 2) Baselines ──
    single_desert_baselines: dict[str, Any] = {}
    for nh_ir in (1, 2):
        b1_ir = [
            (mp.mpf(40) * three + three * mp.mpf(nh_ir)) / thirty,
            (mp.mpf(40) * three - mp.mpf(220) + five * mp.mpf(nh_ir)) / thirty,
            -seven,
        ]
        b2_ir_mat = _sm_two_loop_matrix(nh_ir)
        for k_step in (17, 18, 20, 21):
            ln_rat = mp.mpf(k_step) * (-mp.log(u0_sweedler))
            l_ir = ln_rat / (two * pi)
            d1, d2, d3 = b1_ir[0] * l_ir, b1_ir[1] * l_ir, b1_ir[2] * l_ir
            inv_au_b = (three * inv_aem_mz_qou - (five * d1 + three * d2)) / eight
            a1_1l, a1_2l = _two_loop_leading_log_shift([inv_au_b, inv_au_b, inv_au_b], b1_ir, b2_ir_mat, l_ir)
            sin2_1l = a1_1l[1] / inv_aem_mz_qou
            as_1l = one / a1_1l[2]
            inv_aem_2l = (five / three) * a1_2l[0] + a1_2l[1]
            sin2_2l = a1_2l[1] / inv_aem_2l
            as_2l = one / a1_2l[2]
            tri_1l = mp.mpf(115) * a1_1l[0] - mp.mpf(333) * a1_1l[1] + mp.mpf(218) * a1_1l[2]
            _ = d3
            key = f"single_desert_NH{nh_ir}_Sweedler_k{k_step}"
            single_desert_baselines[key] = {
                "N_H_IR": nh_ir,
                "k_U_sweedler": k_step,
                "ln_MU_over_MZ": fmt(ln_rat, OUT_DPS),
                "inv_alpha_U_route_b": fmt(inv_au_b, OUT_DPS),
                "sin2_thetaW_MZ_1loop": fmt(sin2_1l, OUT_DPS),
                "sin2_thetaW_MZ_1loop_rel_pct": fmt(((sin2_1l - sin2_pdg) / sin2_pdg) * hundred, 20),
                "alpha_s_MZ_1loop": fmt(as_1l, OUT_DPS),
                "alpha_s_MZ_1loop_rel_pct": fmt(((as_1l - as_pdg) / as_pdg) * hundred, 20),
                "sin2_thetaW_MZ_2loop_ll": fmt(sin2_2l, OUT_DPS),
                "sin2_thetaW_MZ_2loop_ll_rel_pct": fmt(((sin2_2l - sin2_pdg) / sin2_pdg) * hundred, 20),
                "alpha_s_MZ_2loop_ll": fmt(as_2l, OUT_DPS),
                "alpha_s_MZ_2loop_ll_rel_pct": fmt(((as_2l - as_pdg) / as_pdg) * hundred, 20),
                "sm1_triangle_value_1loop": fmt(tri_1l, 25),
            }

    # ── 4. Two-Stage Left-Right Braided Parity + Type-B Threshold Evaluations (selected = "none") ──
    lr_models: dict[str, tuple[int, int, int, str]] = {
        "LR_Bidoublet_Core": (1, 0, 0, "SU(2)_L x SU(2)_R x U(1)_{B-L} + 1 complex bidoublet Phi(1,2,2,0)"),
        "LR_Doublet_DParity": (
            1,
            1,
            0,
            "Senjanovic-Mohapatra (1975) D-parity LR: Phi(1,2,2,0) + chi_L(1,2,1,1) + chi_R(1,1,2,1)",
        ),
        "LR_Triplet_Seesaw_DParity": (
            1,
            0,
            1,
            "Mohapatra-Senjanovic (1980) D-parity seesaw LR: Phi(1,2,2,0) + Delta_L(1,3,1,2) + Delta_R(1,1,3,2)",
        ),
    }

    two_stage_table: dict[str, Any] = {}
    max_gqw_identity_residual = zero
    max_triangle_law_residual = zero
    max_2loop_sin2_shift = zero

    for lr_key, (nphi, nchi, ndelta, lr_desc) in lr_models.items():
        b1_uv = [
            (mp.mpf(40) * three - mp.mpf(132) + mp.mpf(6 * nphi + 9 * nchi + 48 * ndelta)) / thirty,
            (mp.mpf(40) * three - mp.mpf(220) + mp.mpf(10 * nphi + 5 * nchi + 20 * ndelta)) / thirty,
            -seven,
        ]
        b2_uv_mat = _lr_effective_two_loop_matrix(nphi, nchi, ndelta)

        for nh_ir in (1, 2):
            b1_ir = [
                (mp.mpf(40) * three + three * mp.mpf(nh_ir)) / thirty,
                (mp.mpf(40) * three - mp.mpf(220) + five * mp.mpf(nh_ir)) / thirty,
                -seven,
            ]
            b2_ir_mat = _sm_two_loop_matrix(nh_ir)

            for mr_key, (_, mr_gev) in mr_candidates.items():
                for mu_key, (_, mu_gev) in mu_candidates.items():
                    if mr_gev >= mu_gev:
                        continue
                    l_ir = mp.log(mr_gev / mz_qou_gev) / (two * pi)
                    l_uv = mp.log(mu_gev / mr_gev) / (two * pi)
                    t_ir = l_ir / thirty
                    t_uv = l_uv / thirty

                    d1 = b1_uv[0] * l_uv + b1_ir[0] * l_ir
                    d2 = b1_uv[1] * l_uv + b1_ir[1] * l_ir
                    d3 = b1_uv[2] * l_uv + b1_ir[2] * l_ir
                    _ = d3

                    # Route B: Eliminate alpha_U via QOU's own internal inv_aem_mz_qou (zero empirical input)
                    inv_au_b = (three * inv_aem_mz_qou - (five * d1 + three * d2)) / eight
                    a_mr_1l_b, a_mr_2l_b = _two_loop_leading_log_shift(
                        [inv_au_b, inv_au_b, inv_au_b], b1_uv, b2_uv_mat, l_uv
                    )
                    a_mz_1l_b, _ = _two_loop_leading_log_shift(a_mr_1l_b, b1_ir, b2_ir_mat, l_ir)
                    _, a_mz_2l_b = _two_loop_leading_log_shift(a_mr_2l_b, b1_ir, b2_ir_mat, l_ir)

                    num_b = three * a_mz_1l_b[1]
                    den_b = five * a_mz_1l_b[0] + three * a_mz_1l_b[1]
                    id_res = abs(
                        (eight * num_b - three * den_b)
                        - (-fifteen * ((b1_uv[0] - b1_uv[1]) * l_uv + (b1_ir[0] - b1_ir[1]) * l_ir))
                    )
                    max_gqw_identity_residual = max(max_gqw_identity_residual, id_res)

                    tri_num = mp.mpf(115) * a_mz_1l_b[0] - mp.mpf(333) * a_mz_1l_b[1] + mp.mpf(218) * a_mz_1l_b[2]
                    tri_expected = (
                        -mp.mpf(13860 + 2640 * nphi + 630 * nchi + 1140 * ndelta) * t_uv
                        - mp.mpf(1320 * (nh_ir - 1)) * t_ir
                    )
                    max_triangle_law_residual = max(max_triangle_law_residual, abs(tri_num - tri_expected))

                    sin2_1l_b = num_b / den_b
                    as_1l_b = one / a_mz_1l_b[2]
                    inv_aem_2l_b = (five / three) * a_mz_2l_b[0] + a_mz_2l_b[1]
                    sin2_2l_b = a_mz_2l_b[1] / inv_aem_2l_b
                    as_2l_b = one / a_mz_2l_b[2]
                    max_2loop_sin2_shift = max(max_2loop_sin2_shift, abs(sin2_2l_b - sin2_1l_b))

                    # Route A: Pure UV-to-IR from Kashaev inv_au_kashaev = (4 pi / 3) / hbar_{q_0}
                    a_mr_1l_a, a_mr_2l_a = _two_loop_leading_log_shift(
                        [inv_au_kashaev, inv_au_kashaev, inv_au_kashaev], b1_uv, b2_uv_mat, l_uv
                    )
                    a_mz_1l_a, _ = _two_loop_leading_log_shift(a_mr_1l_a, b1_ir, b2_ir_mat, l_ir)
                    _, a_mz_2l_a = _two_loop_leading_log_shift(a_mr_2l_a, b1_ir, b2_ir_mat, l_ir)
                    inv_aem_1l_a = (five / three) * a_mz_1l_a[0] + a_mz_1l_a[1]
                    sin2_1l_a = a_mz_1l_a[1] / inv_aem_1l_a
                    as_1l_a = one / a_mz_1l_a[2]
                    inv_aem_2l_a = (five / three) * a_mz_2l_a[0] + a_mz_2l_a[1]
                    sin2_2l_a = a_mz_2l_a[1] / inv_aem_2l_a
                    as_2l_a = one / a_mz_2l_a[2]

                    row_id = f"{lr_key}__NH{nh_ir}__{mr_key}__{mu_key}"
                    two_stage_table[row_id] = {
                        "lr_model": lr_key,
                        "lr_description": lr_desc,
                        "N_H_IR": nh_ir,
                        "mr_scale_id": mr_key,
                        "mu_scale_id": mu_key,
                        "MR_GeV": fmt(mr_gev, 30),
                        "MU_GeV": fmt(mu_gev, 30),
                        "L_IR": fmt(l_ir, 30),
                        "L_UV": fmt(l_uv, 30),
                        "sm1_triangle_shift_1loop": fmt(tri_num, 30),
                        "route_b_qou_ir_aem": {
                            "inv_alpha_U_1loop": fmt(inv_au_b, OUT_DPS),
                            "sin2_thetaW_MZ_1loop": fmt(sin2_1l_b, OUT_DPS),
                            "sin2_thetaW_MZ_1loop_rel_pct": fmt(((sin2_1l_b - sin2_pdg) / sin2_pdg) * hundred, 20),
                            "sin2_thetaW_MZ_1loop_pull_sigma": fmt((sin2_1l_b - sin2_pdg) / sin2_pdg_unc, 20),
                            "alpha_s_MZ_1loop": fmt(as_1l_b, OUT_DPS),
                            "alpha_s_MZ_1loop_rel_pct": fmt(((as_1l_b - as_pdg) / as_pdg) * hundred, 20),
                            "sin2_thetaW_MZ_2loop_ll": fmt(sin2_2l_b, OUT_DPS),
                            "sin2_thetaW_MZ_2loop_ll_rel_pct": fmt(((sin2_2l_b - sin2_pdg) / sin2_pdg) * hundred, 20),
                            "alpha_s_MZ_2loop_ll": fmt(as_2l_b, OUT_DPS),
                            "alpha_s_MZ_2loop_ll_rel_pct": fmt(((as_2l_b - as_pdg) / as_pdg) * hundred, 20),
                            "alpha_s_MZ_2loop_ll_pull_sigma": fmt((as_2l_b - as_pdg) / as_pdg_unc, 20),
                            "two_loop_sin2_shift": fmt(sin2_2l_b - sin2_1l_b, 25),
                        },
                        "route_a_kashaev_uv": {
                            "inv_alpha_U": fmt(inv_au_kashaev, 30),
                            "inv_alpha_EM_MZ_1loop": fmt(inv_aem_1l_a, 30),
                            "inv_alpha_EM_MZ_1loop_rel_pct": fmt(
                                ((inv_aem_1l_a - inv_aem_pdg) / inv_aem_pdg) * hundred, 20
                            ),
                            "sin2_thetaW_MZ_1loop": fmt(sin2_1l_a, OUT_DPS),
                            "sin2_thetaW_MZ_1loop_rel_pct": fmt(((sin2_1l_a - sin2_pdg) / sin2_pdg) * hundred, 20),
                            "alpha_s_MZ_1loop": fmt(as_1l_a, OUT_DPS),
                            "alpha_s_MZ_1loop_rel_pct": fmt(((as_1l_a - as_pdg) / as_pdg) * hundred, 20),
                            "sin2_thetaW_MZ_2loop_ll": fmt(sin2_2l_a, OUT_DPS),
                            "sin2_thetaW_MZ_2loop_ll_rel_pct": fmt(((sin2_2l_a - sin2_pdg) / sin2_pdg) * hundred, 20),
                            "alpha_s_MZ_2loop_ll": fmt(as_2l_a, OUT_DPS),
                            "alpha_s_MZ_2loop_ll_rel_pct": fmt(((as_2l_a - as_pdg) / as_pdg) * hundred, 20),
                        },
                    }

    # ── 5. Locked Bottle-vs-Beam Free-Neutron Lifetime tau_n^*(q_0) Discriminator (selected = "none") ──
    q_octet_dim = q2 * q4
    r_kpi = q3 * q4
    z_ud_num = q_octet_dim * ((r_kpi + one) ** 2) - ((r_kpi - one) ** 2)
    a_num = h0 * q4 * ((r_kpi + one) ** 2)
    a_star = a_num / z_ud_num
    c_star = two * ((h0 / q2) ** 2)
    det3_cayley = one + a_star ** 2 + c_star ** 2
    v_ud_star_3x3 = (one - a_star ** 2 + c_star ** 2) / det3_cayley
    v_ud_ag2 = z_ud_num / mp.sqrt(z_ud_num ** 2 + (two * a_num) ** 2)

    g_a_sym3 = (five / three) * (q3 / (q2 ** 2))
    g_a_qcg = (three * q3 - four) / (q2 ** 2)
    ma_over_mp_2pi = one + (two * m_pi_mev) / m_p_mev
    c_born_v_sym3 = (three / four) * g_a_sym3
    c_born_a_sym3 = (three / four) * (six / g_a_sym3)
    c_born_v_qcg = (three / four) * g_a_qcg
    c_born_a_qcg = (three / four) * (six / g_a_qcg)

    delta_rv_qou = a2pi * (
        three * mp.log(mz_over_mp_l2)
        + mp.log(mz_over_mp_l2 / ma_over_mp_2pi)
        + two * c_born_v_sym3
    )
    delta_rc_lam_amp_sym3 = a2pi * (c_born_a_sym3 - c_born_v_sym3)
    delta_rc_lam_amp_qcg = a2pi * (c_born_a_qcg - c_born_v_qcg)
    lam_star_sym3 = g_a_sym3 * (one + delta_rc_lam_amp_sym3)
    lam_star_qcg = g_a_qcg * (one + delta_rc_lam_amp_qcg)

    outer_witness = json.loads(
        (_ROOT / "computations" / "probes" / "neutron-outer-rc-and-ft-ratio-probe.witness.json").read_text(
            encoding="utf-8"
        )
    )
    delta_out_n = mp.mpf(outer_witness["data"]["outer_correction"]["delta_out_model"])
    f_c_n = mp.mpf(COMPARISON_BOUNDARY["wilkinson1982_neutron_fC"])
    f_r_n = f_c_n * (one + delta_out_n)
    ln2 = mp.log(two)

    ft_star_3x3_s = k_beta_s / (two * (v_ud_star_3x3 ** 2) * (one + delta_rv_qou))
    ft_star_ag2_s = k_beta_s / (two * (v_ud_ag2 ** 2) * (one + delta_rv_qou))

    tau_n_3x3_qcg_s = (two * ft_star_3x3_s) / (ln2 * f_r_n * (one + three * (lam_star_qcg ** 2)))
    tau_n_ag2_qcg_s = (two * ft_star_ag2_s) / (ln2 * f_r_n * (one + three * (lam_star_qcg ** 2)))
    tau_n_3x3_sym3_s = (two * ft_star_3x3_s) / (ln2 * f_r_n * (one + three * (lam_star_sym3 ** 2)))

    tau_ucntau_s = mp.mpf(COMPARISON_BOUNDARY["ucntau2021_tau_n_bottle_s"])
    tau_bottle_s = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_bottle_avg_s"])
    tau_beam_s = mp.mpf(COMPARISON_BOUNDARY["yue2013_nist_tau_n_beam_s"])
    tau_beam_unc_s = mp.mpf(COMPARISON_BOUNDARY["yue2013_nist_tau_n_beam_unc_s"])
    tau_midpoint_s = (tau_bottle_s + tau_beam_s) / two

    lam_req_bottle = mp.sqrt(((two * ft_star_3x3_s) / (ln2 * f_r_n * tau_bottle_s) - one) / three)
    lam_req_beam = mp.sqrt(((two * ft_star_3x3_s) / (ln2 * f_r_n * tau_beam_s) - one) / three)

    hl_triplet_nh2_k14_lewb = two_stage_table[
        "LR_Triplet_Seesaw_DParity__NH2__MR_Sweedler_k14_7hop__MU_Lambda_EWB_cubic"
    ]
    hl_triplet_nh2_k14_k21 = two_stage_table[
        "LR_Triplet_Seesaw_DParity__NH2__MR_Sweedler_k14_7hop__MU_Sweedler_k21"
    ]
    hl_doublet_nh2_k15_seesaw = two_stage_table[
        "LR_Doublet_DParity__NH2__MR_Sweedler_k15_color_bring__MU_Seesaw_Sweedler12"
    ]
    hl_triplet_nh1_k12_lewb = two_stage_table[
        "LR_Triplet_Seesaw_DParity__NH1__MR_Sweedler_k12_neutrino__MU_Lambda_EWB_cubic"
    ]

    if stages == 3:
        return _run_three_stage(
            q0=q0,
            u0_sweedler=u0_sweedler,
            mz_qou_gev=mz_qou_gev,
            inv_aem_mz_qou=inv_aem_mz_qou,
            inv_au_kashaev=inv_au_kashaev,
            lr_models=lr_models,
            mr_candidates=mr_candidates,
            mu_candidates=mu_candidates,
            two_stage_table=two_stage_table,
            sin2_pdg=sin2_pdg,
            as_pdg=as_pdg,
            kh_scan=kh_scan,
        )

    assertions = [
        {
            "name": "stage_t2_symbolic_two_stage_rg_and_discriminator_identities_exact",
            "computed": str(sym_check["total_symbolic_defects"]),
            "expected": "0",
            "passed": sym_check["total_symbolic_defects"] == 0,
            "tolerance": "0",
            "source": "TwoStageWeinbergThresholdRG.lean (gqw_two_stage_threshold_identity, lr_hypercharge_embedding_slope_reduction, two_stage_coupling_triangle_shift_law, fixed_ft_neutron_rate_axial_discriminator)",
        },
        {
            "name": "numerical_two_stage_gqw_and_triangle_laws_hold_to_85dps",
            "computed": fmt(max(max_gqw_identity_residual, max_triangle_law_residual), 15),
            "expected": "0",
            "passed": max(max_gqw_identity_residual, max_triangle_law_residual) < mp.mpf(10) ** (-84),
            "tolerance": "1e-84",
            "source": "95-dps evaluation across all 2-stage (LR model x N_H x M_R x M_U) pairs",
        },
        {
            "name": "lr_triplet_nh2_k14_lambda_ewb_simultaneously_closes_sin2_and_lifts_alpha_s",
            "computed": hl_triplet_nh2_k14_lewb["route_b_qou_ir_aem"]["sin2_thetaW_MZ_1loop"],
            "expected": COMPARISON_BOUNDARY["pdg2024_sin2_msbar_mz"],
            "passed": (
                abs(
                    mp.mpf(hl_triplet_nh2_k14_lewb["route_b_qou_ir_aem"]["sin2_thetaW_MZ_1loop"]) - sin2_pdg
                )
                < one / mp.mpf(2000)
                and abs(
                    mp.mpf(hl_triplet_nh2_k14_lewb["route_b_qou_ir_aem"]["alpha_s_MZ_2loop_ll"]) - as_pdg
                )
                < mp.mpf(8) / thousand
            ),
            "tolerance": "0.0005",
            "source": "Mohapatra-Senjanovic LR + N_H=2 Type-B Higgs at pre-existing (MR_Sweedler_k14, MU_Lambda_EWB)",
        },
        {
            "name": "two_loop_leading_log_shift_perturbatively_stable_across_all_pairs",
            "computed": fmt(max_2loop_sin2_shift, 15),
            "expected": "0",
            "passed": max_2loop_sin2_shift < mp.mpf(4) / thousand,
            "tolerance": "0.004",
            "source": "Closed-form Amaldi-de Boer-Furstenau 2-loop leading-log stability |delta^(2) sin^2 theta_W(M_Z)| < 0.004",
        },
        {
            "name": "qcg_correlated_tau_n_strictly_brackets_bottle_and_beam_and_excludes_sym3",
            "computed": fmt(tau_n_3x3_qcg_s, 15),
            "expected": fmt(tau_midpoint_s, 15),
            "passed": (
                tau_ucntau_s < tau_bottle_s < tau_n_ag2_qcg_s < tau_n_3x3_qcg_s < tau_beam_s < tau_n_3x3_sym3_s
                and two * abs(tau_n_3x3_qcg_s - tau_midpoint_s) < (tau_beam_s - tau_bottle_s)
            ),
            "tolerance": "4.65",
            "source": "877.75 s (UCNtau) < 878.4 s (PDG bottle) < 881.52 s (AG2+qCG) < 882.65 s (3x3+qCG) < 887.7 s (NIST beam) < 899.41 s (bare Sym^3)",
        },
    ]

    data: dict[str, Any] = {
        "metadata": {
            "bean": "qou-w5e5",
            "wave": "Wave-5 Phase 5C",
            "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/TwoStageWeinbergThresholdRG.lean",
            "anti_fit_policy": "NO FITTING, EXCEPT CAL-1/2/3 — zero fitted intermediate scales, zero external alpha_EM(M_Z) inputs, selected = none across multiple pre-existing derived scales",
            "selected": "none",
        },
        "symbolic_stage_t2_verification": sym_check,
        "calibration_and_electroweak_scales": {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "u0_sweedler_single_passage_85dps": fmt(u0_sweedler, OUT_DPS),
            "tr_M4_TypeB_P1_abs_85dps": fmt(tr_m4_p1_abs, OUT_DPS),
            "inv_alpha_EM_0_form_c_85dps": fmt(inv_aem_0_qou, OUT_DPS),
            "inv_alpha_EM_MZ_qou_internal_85dps": fmt(inv_aem_mz_qou, OUT_DPS),
            "v_EW_qou_GeV_85dps": fmt(v_ew_qou_gev, OUT_DPS),
            "MW_qou_onshell_GeV_85dps": fmt(mw_qou_gev, OUT_DPS),
            "MZ_qou_onshell_GeV_85dps": fmt(mz_qou_gev, OUT_DPS),
            "sin2_thetaW_onshell_qou_85dps": fmt(s2_w_os, OUT_DPS),
            "inv_alpha_U_tew_85dps": fmt(inv_au_tew, OUT_DPS),
            "inv_alpha_U_kashaev_85dps": fmt(inv_au_kashaev, OUT_DPS),
            "pre_existing_MR_candidates_GeV": {
                k: {"origin": desc, "GeV_85dps": fmt(val, OUT_DPS)} for k, (desc, val) in mr_candidates.items()
            },
            "pre_existing_MU_candidates_GeV": {
                k: {"origin": desc, "GeV_85dps": fmt(val, OUT_DPS)} for k, (desc, val) in mu_candidates.items()
            },
        },
        "single_desert_nh1_vs_nh2_baselines": single_desert_baselines,
        "two_stage_chiral_threshold_running": {
            "selected": "none",
            "max_gqw_identity_residual": fmt(max_gqw_identity_residual, 20),
            "max_triangle_law_residual": fmt(max_triangle_law_residual, 20),
            "max_2loop_leading_log_sin2_shift": fmt(max_2loop_sin2_shift, 20),
            "headline_pre_existing_scale_pairs": {
                "triplet_seesaw_NH2_k14_to_Lambda_EWB": hl_triplet_nh2_k14_lewb,
                "triplet_seesaw_NH2_k14_to_Sweedler_k21": hl_triplet_nh2_k14_k21,
                "doublet_lr_NH2_k15_to_Seesaw_k12": hl_doublet_nh2_k15_seesaw,
                "triplet_seesaw_NH1_k12_to_Lambda_EWB": hl_triplet_nh1_k12_lewb,
            },
            "all_pre_existing_pairs": two_stage_table,
        },
        "bottle_vs_beam_neutron_lifetime_discriminator": {
            "selected": "none",
            "Ft_star_3x3_s_85dps": fmt(ft_star_3x3_s, OUT_DPS),
            "Ft_star_3x3_rel_pct_vs_hardy_towner": fmt(
                ((ft_star_3x3_s - mp.mpf(COMPARISON_BOUNDARY["hardy_towner2020_ft_s"]))
                 / mp.mpf(COMPARISON_BOUNDARY["hardy_towner2020_ft_s"]))
                * hundred,
                20,
            ),
            "lambda_star_qcg_85dps": fmt(lam_star_qcg, OUT_DPS),
            "lambda_star_sym3_85dps": fmt(lam_star_sym3, OUT_DPS),
            "sirlin_outer_delta_R_neutron_85dps": fmt(delta_out_n, OUT_DPS),
            "tau_n_star_3x3_qcg_s_85dps": fmt(tau_n_3x3_qcg_s, OUT_DPS),
            "tau_n_star_ag2_qcg_s_85dps": fmt(tau_n_ag2_qcg_s, OUT_DPS),
            "tau_n_star_3x3_sym3_s_85dps": fmt(tau_n_3x3_sym3_s, OUT_DPS),
            "bottle_ucntau2021_s": COMPARISON_BOUNDARY["ucntau2021_tau_n_bottle_s"],
            "bottle_pdg2024_avg_s": COMPARISON_BOUNDARY["pdg2024_tau_n_bottle_avg_s"],
            "beam_yue2013_nist_s": COMPARISON_BOUNDARY["yue2013_nist_tau_n_beam_s"],
            "bottle_beam_midpoint_s": fmt(tau_midpoint_s, 10),
            "tau_3x3_qcg_minus_midpoint_s": fmt(tau_n_3x3_qcg_s - tau_midpoint_s, 20),
            "tau_3x3_qcg_rel_pct_vs_pdg_bottle": fmt(
                ((tau_n_3x3_qcg_s - tau_bottle_s) / tau_bottle_s) * hundred, 20
            ),
            "tau_3x3_qcg_rel_pct_vs_ucntau_bottle": fmt(
                ((tau_n_3x3_qcg_s - tau_ucntau_s) / tau_ucntau_s) * hundred, 20
            ),
            "tau_3x3_qcg_rel_pct_vs_nist_beam": fmt(
                ((tau_n_3x3_qcg_s - tau_beam_s) / tau_beam_s) * hundred, 20
            ),
            "tau_3x3_qcg_pull_sigma_vs_nist_beam": fmt(
                (tau_n_3x3_qcg_s - tau_beam_s) / tau_beam_unc_s, 20
            ),
            "tau_3x3_sym3_pull_sigma_vs_nist_beam": fmt(
                (tau_n_3x3_sym3_s - tau_beam_s) / tau_beam_unc_s, 20
            ),
            "lambda_required_at_Ft_star_for_pdg_bottle": fmt(lam_req_bottle, OUT_DPS),
            "lambda_required_at_Ft_star_for_nist_beam": fmt(lam_req_beam, OUT_DPS),
        },
        "comparison_boundary_inputs": dict(COMPARISON_BOUNDARY),
    }
    return data, assertions


# Sweedler rung of the non-carrier UV hook state H_2 (owner rulings 2026-12-26, PR #20158 / #20160):
# M_H2 = M_Z(q_0) (q_0^2 - 1)^{-k_H}. k_H is a free named integer scanned over 1..k_R (owner tap 2026-12-26
# 22:48Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMX84hDWvZgkMZPf9N8kojSe, "Free integer, scan 1 to k_R");
# K_H_DISPLAY = 2 (M_H2 ~ 1.69 TeV) is only the display row of the 48-row table, not selected.
# Preregistered in computations/standard_model/PREREGISTRATION_weinberg_three_stage_kH2.md (Amendment 1).
K_H_DISPLAY = 2
DISPLAY_LABEL = "display row (k_H = 2, not selected)"
# Scanned pairs (Amendment 1 A1): (scan key, LR model, M_R key with its Sweedler exponent k_R, M_U key).
KH_SCAN_PAIRS: list[tuple[str, str, str, int, str]] = [
    ("triplet_seesaw_three_stage_kH_scan", "LR_Triplet_Seesaw_DParity", "MR_Sweedler_k14_7hop", 14,
     "MU_Lambda_EWB_cubic"),
    ("triplet_seesaw_three_stage_kH_scan_k14_to_Sweedler_k21", "LR_Triplet_Seesaw_DParity", "MR_Sweedler_k14_7hop", 14,
     "MU_Sweedler_k21"),
    ("doublet_lr_three_stage_kH_scan_k15_to_Seesaw_k12", "LR_Doublet_DParity", "MR_Sweedler_k15_color_bring", 15,
     "MU_Seesaw_Sweedler12"),
]
KH_SPAN_MAX = 15
F18_WITNESS_REL = "computations/standard_model/f18-sm-completeness-and-neutral-knot-kernel.witness.json"


def _sm_one_loop_vec(nh_int: int) -> list[mp.mpf]:
    thirty = mp.mpf(30)
    return [
        (mp.mpf(120) + mp.mpf(3 * nh_int)) / thirty,
        (mp.mpf(120) - mp.mpf(220) + mp.mpf(5 * nh_int)) / thirty,
        -mp.mpf(7),
    ]


def _lr_one_loop_vec(nphi: int, nchi: int, ndelta: int) -> list[mp.mpf]:
    thirty = mp.mpf(30)
    return [
        (mp.mpf(120) - mp.mpf(132) + mp.mpf(6 * nphi + 9 * nchi + 48 * ndelta)) / thirty,
        (mp.mpf(120) - mp.mpf(220) + mp.mpf(10 * nphi + 5 * nchi + 20 * ndelta)) / thirty,
        -mp.mpf(7),
    ]


def _run_three_stage(
    *,
    q0: mp.mpf,
    u0_sweedler: mp.mpf,
    mz_qou_gev: mp.mpf,
    inv_aem_mz_qou: mp.mpf,
    inv_au_kashaev: mp.mpf,
    lr_models: dict[str, tuple[int, int, int, str]],
    mr_candidates: dict[str, tuple[str, mp.mpf]],
    mu_candidates: dict[str, tuple[str, mp.mpf]],
    two_stage_table: dict[str, Any],
    sin2_pdg: mp.mpf,
    as_pdg: mp.mpf,
    kh_scan: bool = False,
) -> tuple[dict[str, Any], list[dict[str, Any]]]:
    """Three-stage run (owner tap 2026-12-26 "Recompute with three stages"):
    LR model on [M_R, M_U]; SM with N_H = 2 on [M_H2, M_R]; SM with N_H = 1 on [M_Z, M_H2],
    M_H2 = M_Z (q_0^2 - 1)^{-k_H}. The 48-row table is at the display row k_H = 2 (not selected); with
    kh_scan the k_H = 1..k_R scan of Amendment 1 is added (owner tap 22:48Z, k_H a free named integer).
    Every assertion is a code check (preregistration C1-C5, S1-S4); no assertion compares to data."""
    zero = mp.mpf(0)
    two = mp.mpf(2)
    fifteen = mp.mpf(15)
    thirty = mp.mpf(30)
    hundred = mp.mpf(100)
    pi = mp.pi

    sym3 = _verify_symbolic_three_stage()
    mh2_gev = mz_qou_gev * (u0_sweedler ** (-K_H_DISPLAY))

    f18 = json.loads((_ROOT / F18_WITNESS_REL).read_text(encoding="utf-8"))
    mh2_f18 = mp.mpf(f18["data"]["f18_wilsonian_and_direct_detection_portals_85dps"]["M_H2_k2_GeV"])
    mh2_f18_rel = abs(mh2_gev - mh2_f18) / mh2_gev

    b1_sm2, b1_sm1 = _sm_one_loop_vec(2), _sm_one_loop_vec(1)
    b2_sm2, b2_sm1 = _sm_two_loop_matrix(2), _sm_two_loop_matrix(1)

    table: dict[str, Any] = {}
    not_applicable: list[str] = []
    max_gqw = zero
    max_tri = zero
    max_endpoint_kh0 = zero
    max_endpoint_mr = zero
    max_2l_shift = zero

    def route_b_vals(r: dict[str, Any]) -> list[mp.mpf]:
        return [r["b"]["sin2_1l"], r["b"]["as_1l"], r["b"]["sin2_2l"], r["b"]["as_2l"]]

    def stored_b_vals(row: dict[str, Any]) -> list[mp.mpf]:
        rb = row["route_b_qou_ir_aem"]
        return [mp.mpf(rb[k]) for k in (
            "sin2_thetaW_MZ_1loop", "alpha_s_MZ_1loop", "sin2_thetaW_MZ_2loop_ll", "alpha_s_MZ_2loop_ll")]

    for lr_key, (nphi, nchi, ndelta, lr_desc) in lr_models.items():
        b1_uv = _lr_one_loop_vec(nphi, nchi, ndelta)
        b2_uv = _lr_effective_two_loop_matrix(nphi, nchi, ndelta)
        for mr_key, (_, mr_gev) in mr_candidates.items():
            for mu_key, (_, mu_gev) in mu_candidates.items():
                if mr_gev >= mu_gev:
                    continue
                row_id = f"{lr_key}__three_stage_kH{K_H_DISPLAY}__{mr_key}__{mu_key}"
                if mh2_gev >= mr_gev:
                    not_applicable.append(row_id)
                    continue
                l_uv = mp.log(mu_gev / mr_gev) / (two * pi)
                l_mid = mp.log(mr_gev / mh2_gev) / (two * pi)
                l_ir = mp.log(mh2_gev / mz_qou_gev) / (two * pi)
                stages = [(b1_uv, b2_uv, l_uv), (b1_sm2, b2_sm2, l_mid), (b1_sm1, b2_sm1, l_ir)]
                r = _three_stage_row(inv_aem_mz_qou, inv_au_kashaev, stages)
                a1l = r["b"]["a_1l"]

                gqw = abs((mp.mpf(8) * (3 * a1l[1]) - 3 * (5 * a1l[0] + 3 * a1l[1]))
                          - (-fifteen * sum(((b[0] - b[1]) * l for b, _, l in stages), zero)))
                max_gqw = max(max_gqw, gqw)
                t_uv, t_mid, t_ir = l_uv / thirty, l_mid / thirty, l_ir / thirty
                tri = mp.mpf(115) * a1l[0] - mp.mpf(333) * a1l[1] + mp.mpf(218) * a1l[2]
                tri_exp = (-mp.mpf(13860 + 2640 * nphi + 630 * nchi + 1140 * ndelta) * t_uv
                           - mp.mpf(1320) * t_mid - mp.mpf(0) * t_ir)
                max_tri = max(max_tri, abs(tri - tri_exp))
                max_2l_shift = max(max_2l_shift, abs(r["b"]["sin2_2l"] - r["b"]["sin2_1l"]))

                # C3: k_H = 0 endpoint (M_H2 = M_Z) reproduces the two-stage N_H = 2 row
                l_mid0 = mp.log(mr_gev / mz_qou_gev) / (two * pi)
                r0 = _three_stage_row(inv_aem_mz_qou, inv_au_kashaev,
                                      [(b1_uv, b2_uv, l_uv), (b1_sm2, b2_sm2, l_mid0), (b1_sm1, b2_sm1, zero)])
                ts2 = two_stage_table[f"{lr_key}__NH2__{mr_key}__{mu_key}"]
                ts1 = two_stage_table[f"{lr_key}__NH1__{mr_key}__{mu_key}"]
                for x, y in zip(route_b_vals(r0), stored_b_vals(ts2)):
                    max_endpoint_kh0 = max(max_endpoint_kh0, abs(x - y))
                # C4: M_H2 = M_R endpoint reproduces the two-stage N_H = 1 row
                r1 = _three_stage_row(inv_aem_mz_qou, inv_au_kashaev,
                                      [(b1_uv, b2_uv, l_uv), (b1_sm2, b2_sm2, zero), (b1_sm1, b2_sm1, l_mid0)])
                for x, y in zip(route_b_vals(r1), stored_b_vals(ts1)):
                    max_endpoint_mr = max(max_endpoint_mr, abs(x - y))

                rb, ra = r["b"], r["a"]
                two_b = stored_b_vals(ts2)
                table[row_id] = {
                    "lr_model": lr_key,
                    "lr_description": lr_desc,
                    "higgs_configuration": "N_H = 2 on [M_H2, M_R], N_H = 1 on [M_Z, M_H2]",
                    "k_H": K_H_DISPLAY,
                    "k_H_label": DISPLAY_LABEL,
                    "mr_scale_id": mr_key,
                    "mu_scale_id": mu_key,
                    "MR_GeV": fmt(mr_gev, 30),
                    "MU_GeV": fmt(mu_gev, 30),
                    "M_H2_GeV": fmt(mh2_gev, 30),
                    "L_UV": fmt(l_uv, 30),
                    "L_mid": fmt(l_mid, 30),
                    "L_IR": fmt(l_ir, 30),
                    "sm1_triangle_shift_1loop": fmt(tri, 30),
                    "sm1_triangle_higgs_term_minus1320_t_mid": fmt(-mp.mpf(1320) * t_mid, 30),
                    "sm1_triangle_higgs_term_kH0_minus1320_t_IR_full": fmt(
                        -mp.mpf(1320) * (l_mid + l_ir) / thirty, 30),
                    "route_b_qou_ir_aem": {
                        "inv_alpha_U_1loop": fmt(r["inv_au_b"], OUT_DPS),
                        "sin2_thetaW_MZ_1loop": fmt(rb["sin2_1l"], OUT_DPS),
                        "sin2_thetaW_MZ_1loop_rel_pct": fmt(((rb["sin2_1l"] - sin2_pdg) / sin2_pdg) * hundred, 20),
                        "alpha_s_MZ_1loop": fmt(rb["as_1l"], OUT_DPS),
                        "alpha_s_MZ_1loop_rel_pct": fmt(((rb["as_1l"] - as_pdg) / as_pdg) * hundred, 20),
                        "sin2_thetaW_MZ_2loop_ll": fmt(rb["sin2_2l"], OUT_DPS),
                        "sin2_thetaW_MZ_2loop_ll_rel_pct": fmt(((rb["sin2_2l"] - sin2_pdg) / sin2_pdg) * hundred, 20),
                        "alpha_s_MZ_2loop_ll": fmt(rb["as_2l"], OUT_DPS),
                        "alpha_s_MZ_2loop_ll_rel_pct": fmt(((rb["as_2l"] - as_pdg) / as_pdg) * hundred, 20),
                        "two_loop_sin2_shift": fmt(rb["sin2_2l"] - rb["sin2_1l"], 25),
                    },
                    "route_a_kashaev_uv": {
                        "inv_alpha_U": fmt(inv_au_kashaev, 30),
                        "inv_alpha_EM_MZ_1loop": fmt(ra["inv_aem_1l"], 30),
                        "sin2_thetaW_MZ_1loop": fmt(ra["sin2_1l"], OUT_DPS),
                        "alpha_s_MZ_1loop": fmt(ra["as_1l"], OUT_DPS),
                        "sin2_thetaW_MZ_2loop_ll": fmt(ra["sin2_2l"], OUT_DPS),
                        "alpha_s_MZ_2loop_ll": fmt(ra["as_2l"], OUT_DPS),
                    },
                    "shift_vs_two_stage_kH0_NH2_to_MZ": {
                        "sin2_thetaW_MZ_1loop": fmt(rb["sin2_1l"] - two_b[0], 30),
                        "alpha_s_MZ_1loop": fmt(rb["as_1l"] - two_b[1], 30),
                        "sin2_thetaW_MZ_2loop_ll": fmt(rb["sin2_2l"] - two_b[2], 30),
                        "alpha_s_MZ_2loop_ll": fmt(rb["as_2l"] - two_b[3], 30),
                    },
                }

    trip = [v for v in table.values() if v["lr_model"] == "LR_Triplet_Seesaw_DParity"]

    def span(key: str) -> dict[str, Any]:
        vals = [mp.mpf(v["route_b_qou_ir_aem"][key]) for v in trip]
        return {"rows": len(vals), "min": fmt(min(vals), 30), "max": fmt(max(vals), 30)}

    two_trip = [v for v in two_stage_table.values()
                if v["lr_model"] == "LR_Triplet_Seesaw_DParity" and v["N_H_IR"] == 2]

    def span2(key: str) -> dict[str, Any]:
        vals = [mp.mpf(v["route_b_qou_ir_aem"][key]) for v in two_trip]
        return {"rows": len(vals), "min": fmt(min(vals), 30), "max": fmt(max(vals), 30)}

    k = K_H_DISPLAY
    headline = {
        f"triplet_seesaw_three_stage_kH{k}":
            table[f"LR_Triplet_Seesaw_DParity__three_stage_kH{k}__MR_Sweedler_k14_7hop__MU_Lambda_EWB_cubic"],
        f"triplet_seesaw_three_stage_kH{k}_k14_to_Sweedler_k21":
            table[f"LR_Triplet_Seesaw_DParity__three_stage_kH{k}__MR_Sweedler_k14_7hop__MU_Sweedler_k21"],
        f"doublet_lr_three_stage_kH{k}_k15_to_Seesaw_k12":
            table[f"LR_Doublet_DParity__three_stage_kH{k}__MR_Sweedler_k15_color_bring__MU_Seesaw_Sweedler12"],
    }

    tiny = mp.mpf(10) ** (-84)
    endpoint_tol = mp.mpf(10) ** (-80)
    assertions = [
        {
            "name": "three_stage_symbolic_gqw_and_triangle_identities_exact",
            "computed": str(sym3["total_symbolic_defects"]),
            "expected": "0",
            "passed": sym3["total_symbolic_defects"] == 0,
            "tolerance": "0",
            "source": "Preregistration C1; TwoStageWeinbergThreeStageRG.lean (three_stage_coupling_triangle_shift_law)",
        },
        {
            "name": "numerical_three_stage_gqw_and_triangle_laws_hold_to_85dps",
            "computed": fmt(max(max_gqw, max_tri), 15),
            "expected": "0",
            "passed": max(max_gqw, max_tri) < tiny,
            "tolerance": "1e-84",
            "source": "Preregistration C2; 95-dps evaluation over all three-stage rows",
        },
        {
            "name": "kH0_endpoint_reproduces_two_stage_NH2_rows",
            "computed": fmt(max_endpoint_kh0, 15),
            "expected": "0",
            "passed": max_endpoint_kh0 < endpoint_tol,
            "tolerance": "1e-80",
            "source": "Preregistration C3; M_H2 = M_Z gives the two-stage N_H = 2-to-M_Z rows",
        },
        {
            "name": "MH2_equals_MR_endpoint_reproduces_two_stage_NH1_rows",
            "computed": fmt(max_endpoint_mr, 15),
            "expected": "0",
            "passed": max_endpoint_mr < endpoint_tol,
            "tolerance": "1e-80",
            "source": "Preregistration C4; M_H2 = M_R gives the two-stage N_H = 1 rows",
        },
        {
            "name": "MH2_kH2_matches_f18_witness_rung",
            "computed": fmt(mh2_gev, 25),
            "expected": fmt(mh2_f18, 25),
            "passed": mh2_f18_rel < mp.mpf(10) ** (-6),
            "tolerance": "1e-6 relative",
            "source": "Preregistration C5; " + F18_WITNESS_REL + " M_H2_k2_GeV (same Sweedler rung)",
        },
    ]

    data: dict[str, Any] = {
        "metadata": {
            "owner_tap": "Carl, 2026-12-26 21:41:59Z, card cmsg_01CLiYvjTLE97k3bqmy2GDQMLfpqu8mWkiRDD9891qEM2F: "
                         "\"Recompute with three stages\"",
            "preregistration": "computations/standard_model/PREREGISTRATION_weinberg_three_stage_kH2.md",
            "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/TwoStageWeinbergThreeStageRG.lean",
            "anti_fit_policy": "NO FITTING, EXCEPT CAL-1/2/3 — zero fitted parameters; no assertion compares to data",
            "selected": "none (M_R, M_U menu; k_H is a free named integer, scanned over 1..k_R)",
            "owner_tap_kH": "Carl, 2026-12-26 22:48Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMX84hDWvZgkMZPf9N8kojSe: "
                            "\"Free integer, scan 1 to k_R\"",
            "k_H": K_H_DISPLAY,
            "k_H_status": DISPLAY_LABEL + "; k_H is a free named integer scanned over 1..k_R (preregistration "
                          "Amendment 1); the 48-row table and the headline keys are at this display row",
            "two_stage_witness": "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
            "two_stage_witness_label": "k_H = 0 configuration: M_H2 = M_Z, N_H = 2 down to M_Z (scan configuration "
                                       "outside the one-doublet electroweak sector)",
        },
        "symbolic_three_stage_verification": sym3,
        "scales": {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "MZ_qou_onshell_GeV_85dps": fmt(mz_qou_gev, OUT_DPS),
            "u0_sweedler_single_passage_85dps": fmt(u0_sweedler, OUT_DPS),
            "M_H2_kH2_GeV_85dps": fmt(mh2_gev, OUT_DPS),
            "M_H2_kH2_label": DISPLAY_LABEL,
            "M_H2_f18_witness_GeV": fmt(mh2_f18, 25),
            "M_H2_f18_rel_diff": fmt(mh2_f18_rel, 15),
            "inv_alpha_EM_MZ_qou_internal_85dps": fmt(inv_aem_mz_qou, OUT_DPS),
        },
        "three_stage_chiral_threshold_running": {
            "selected": "none",
            "max_gqw_identity_residual": fmt(max_gqw, 20),
            "max_triangle_law_residual": fmt(max_tri, 20),
            "max_kH0_endpoint_residual": fmt(max_endpoint_kh0, 20),
            "max_MR_endpoint_residual": fmt(max_endpoint_mr, 20),
            "max_2loop_leading_log_sin2_shift": fmt(max_2l_shift, 20),
            "not_applicable_rows": not_applicable,
            "triplet_seesaw_span": {
                "sin2_thetaW_MZ_1loop": span("sin2_thetaW_MZ_1loop"),
                "alpha_s_MZ_2loop_ll": span("alpha_s_MZ_2loop_ll"),
            },
            "two_stage_kH0_triplet_seesaw_NH2_span": {
                "sin2_thetaW_MZ_1loop": span2("sin2_thetaW_MZ_1loop"),
                "alpha_s_MZ_2loop_ll": span2("alpha_s_MZ_2loop_ll"),
            },
            "display_row_label": DISPLAY_LABEL,
            "headline_pre_existing_scale_pairs": headline,
            "all_pre_existing_pairs": table,
        },
    }
    if kh_scan:
        scan_data, scan_assertions = _kh_scan(
            mz_qou_gev=mz_qou_gev, u0_sweedler=u0_sweedler, inv_aem_mz_qou=inv_aem_mz_qou,
            inv_au_kashaev=inv_au_kashaev, lr_models=lr_models, mr_candidates=mr_candidates,
            mu_candidates=mu_candidates, two_stage_table=two_stage_table, display_table=table,
        )
        data["three_stage_chiral_threshold_running"]["kH_scan"] = scan_data
        assertions.extend(scan_assertions)
    return data, assertions


def _kh_scan(
    *,
    mz_qou_gev: mp.mpf,
    u0_sweedler: mp.mpf,
    inv_aem_mz_qou: mp.mpf,
    inv_au_kashaev: mp.mpf,
    lr_models: dict[str, tuple[int, int, int, str]],
    mr_candidates: dict[str, tuple[str, mp.mpf]],
    mu_candidates: dict[str, tuple[str, mp.mpf]],
    two_stage_table: dict[str, Any],
    display_table: dict[str, Any],
) -> tuple[dict[str, Any], list[dict[str, Any]]]:
    """k_H scan, preregistration Amendment 1 (owner tap 2026-12-26 22:48Z, "Free integer, scan 1 to k_R").
    M_H2 = M_Z (q_0^2 - 1)^{-k_H}, k_H = 1..k_R for each scanned pair; per-k_H span over the 16 triplet-seesaw
    rows with M_H2 <= M_R. No PDG residual, no selection: the result is the whole table and its range."""
    zero = mp.mpf(0)
    two = mp.mpf(2)
    fifteen = mp.mpf(15)
    thirty = mp.mpf(30)
    pi = mp.pi
    keys4 = ("sin2_thetaW_MZ_1loop", "alpha_s_MZ_1loop", "sin2_thetaW_MZ_2loop_ll", "alpha_s_MZ_2loop_ll")
    b1_sm2, b1_sm1 = _sm_one_loop_vec(2), _sm_one_loop_vec(1)
    b2_sm2, b2_sm1 = _sm_two_loop_matrix(2), _sm_two_loop_matrix(1)

    def mh2_of(k_h: int) -> mp.mpf:
        return mz_qou_gev * (u0_sweedler ** (-k_h)) if k_h > 0 else mz_qou_gev

    def point(lr_key: str, mr_gev: mp.mpf, mu_gev: mp.mpf, mh2: mp.mpf) -> dict[str, Any]:
        nphi, nchi, ndelta, _ = lr_models[lr_key]
        b1_uv = _lr_one_loop_vec(nphi, nchi, ndelta)
        b2_uv = _lr_effective_two_loop_matrix(nphi, nchi, ndelta)
        l_uv = mp.log(mu_gev / mr_gev) / (two * pi)
        l_mid = mp.log(mr_gev / mh2) / (two * pi)
        l_ir = mp.log(mh2 / mz_qou_gev) / (two * pi)
        stages = [(b1_uv, b2_uv, l_uv), (b1_sm2, b2_sm2, l_mid), (b1_sm1, b2_sm1, l_ir)]
        r = _three_stage_row(inv_aem_mz_qou, inv_au_kashaev, stages)
        a1l = r["b"]["a_1l"]
        gqw = abs((mp.mpf(8) * (3 * a1l[1]) - 3 * (5 * a1l[0] + 3 * a1l[1]))
                  - (-fifteen * sum(((b[0] - b[1]) * l for b, _, l in stages), zero)))
        t_uv, t_mid = l_uv / thirty, l_mid / thirty
        tri = mp.mpf(115) * a1l[0] - mp.mpf(333) * a1l[1] + mp.mpf(218) * a1l[2]
        tri_exp = -mp.mpf(13860 + 2640 * nphi + 630 * nchi + 1140 * ndelta) * t_uv - mp.mpf(1320) * t_mid
        rb = r["b"]
        return {
            "vals": [rb["sin2_1l"], rb["as_1l"], rb["sin2_2l"], rb["as_2l"]],
            "inv_au_b": r["inv_au_b"], "l_mid": l_mid, "l_ir": l_ir, "tri": tri,
            "higgs": -mp.mpf(1320) * t_mid, "res": max(gqw, abs(tri - tri_exp)),
        }

    max_s1 = zero
    max_s2 = zero
    max_s3 = zero
    max_s4 = zero
    pairs_out: dict[str, Any] = {}
    for scan_key, lr_key, mr_key, k_r, mu_key in KH_SCAN_PAIRS:
        mr_gev = mr_candidates[mr_key][1]
        mu_gev = mu_candidates[mu_key][1]
        # S1: k_H = 0 endpoint vs the two-stage N_H = 2 row; S2: k_H = k_R endpoint vs the two-stage N_H = 1 row
        p0 = point(lr_key, mr_gev, mu_gev, mh2_of(0))
        ts2 = two_stage_table[f"{lr_key}__NH2__{mr_key}__{mu_key}"]["route_b_qou_ir_aem"]
        ts1 = two_stage_table[f"{lr_key}__NH1__{mr_key}__{mu_key}"]["route_b_qou_ir_aem"]
        for x, kk in zip(p0["vals"], keys4):
            max_s1 = max(max_s1, abs(x - mp.mpf(ts2[kk])))
        rows: dict[str, Any] = {}
        cols: list[list[mp.mpf]] = [[], [], [], []]
        for k_h in range(1, k_r + 1):
            mh2 = mh2_of(k_h)
            pt = point(lr_key, mr_gev, mu_gev, mh2)
            max_s4 = max(max_s4, pt["res"])
            if k_h == k_r:
                for x, kk in zip(pt["vals"], keys4):
                    max_s2 = max(max_s2, abs(x - mp.mpf(ts1[kk])))
            if k_h == K_H_DISPLAY:
                disp = display_table[f"{lr_key}__three_stage_kH{K_H_DISPLAY}__{mr_key}__{mu_key}"]["route_b_qou_ir_aem"]
                for x, kk in zip(pt["vals"], keys4):
                    max_s3 = max(max_s3, abs(x - mp.mpf(disp[kk])))
            for i in range(4):
                cols[i].append(pt["vals"][i])
            rows[str(k_h)] = {
                "k_H": k_h,
                "label": DISPLAY_LABEL if k_h == K_H_DISPLAY else "scan row",
                "M_H2_GeV": fmt(mh2, 30),
                "L_mid": fmt(pt["l_mid"], 30),
                "L_IR": fmt(pt["l_ir"], 30),
                "inv_alpha_U_1loop": fmt(pt["inv_au_b"], OUT_DPS),
                "sin2_thetaW_MZ_1loop": fmt(pt["vals"][0], OUT_DPS),
                "alpha_s_MZ_1loop": fmt(pt["vals"][1], OUT_DPS),
                "sin2_thetaW_MZ_2loop_ll": fmt(pt["vals"][2], OUT_DPS),
                "alpha_s_MZ_2loop_ll": fmt(pt["vals"][3], OUT_DPS),
                "sm1_triangle_shift_1loop": fmt(pt["tri"], 30),
                "sm1_triangle_higgs_term_minus1320_t_mid": fmt(pt["higgs"], 30),
            }
        pairs_out[scan_key] = {
            "lr_model": lr_key,
            "mr_scale_id": mr_key,
            "mu_scale_id": mu_key,
            "k_R": k_r,
            "k_H_range": f"1..{k_r}",
            "selected": "none (k_H free named integer; the table and its range are the result)",
            "range_over_kH": {
                kk: {"min": fmt(min(c), 30), "max": fmt(max(c), 30)} for kk, c in zip(keys4, cols)
            },
            "per_kH": rows,
        }

    trip_pairs = [(mr_key, mu_key) for mr_key, (_, mr) in mr_candidates.items()
                  for mu_key, (_, mu) in mu_candidates.items() if mr < mu]
    span_by_kh: dict[str, Any] = {}
    for k_h in range(1, KH_SPAN_MAX + 1):
        mh2 = mh2_of(k_h)
        s1, a2 = [], []
        na = 0
        for mr_key, mu_key in trip_pairs:
            mr_gev = mr_candidates[mr_key][1]
            if mh2 > mr_gev:
                na += 1
                continue
            pt = point("LR_Triplet_Seesaw_DParity", mr_gev, mu_candidates[mu_key][1], mh2)
            max_s4 = max(max_s4, pt["res"])
            s1.append(pt["vals"][0])
            a2.append(pt["vals"][3])
        span_by_kh[str(k_h)] = {
            "k_H": k_h,
            "label": DISPLAY_LABEL if k_h == K_H_DISPLAY else "scan row",
            "rows_used": len(s1),
            "not_applicable_rows": na,
            "sin2_thetaW_MZ_1loop": ({"min": fmt(min(s1), 30), "max": fmt(max(s1), 30)} if s1 else None),
            "alpha_s_MZ_2loop_ll": ({"min": fmt(min(a2), 30), "max": fmt(max(a2), 30)} if a2 else None),
        }

    endpoint_tol = mp.mpf(10) ** (-80)
    tiny = mp.mpf(10) ** (-84)
    assertions = [
        {"name": "kH_scan_kH0_endpoint_reproduces_two_stage_NH2_rows", "computed": fmt(max_s1, 15),
         "expected": "0", "passed": max_s1 < endpoint_tol, "tolerance": "1e-80",
         "source": "Preregistration Amendment 1 S1; k_H = 0 gives the two-stage N_H = 2-to-M_Z row of each pair"},
        {"name": "kH_scan_kR_endpoint_reproduces_two_stage_NH1_rows", "computed": fmt(max_s2, 15),
         "expected": "0", "passed": max_s2 < endpoint_tol, "tolerance": "1e-80",
         "source": "Preregistration Amendment 1 S2; k_H = k_R (M_H2 = M_R) gives the two-stage N_H = 1 row"},
        {"name": "kH_scan_display_row_matches_three_stage_table", "computed": fmt(max_s3, 15),
         "expected": "0", "passed": max_s3 < endpoint_tol, "tolerance": "1e-80",
         "source": "Preregistration Amendment 1 S3; scan point k_H = 2 equals the 48-row table row"},
        {"name": "kH_scan_gqw_and_triangle_laws_hold_to_85dps", "computed": fmt(max_s4, 15),
         "expected": "0", "passed": max_s4 < tiny, "tolerance": "1e-84",
         "source": "Preregistration Amendment 1 S4; every scan point"},
    ]
    data = {
        "owner_tap": "Carl, 2026-12-26 22:48Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMX84hDWvZgkMZPf9N8kojSe: "
                     "\"Free integer, scan 1 to k_R\"",
        "preregistration": "computations/standard_model/PREREGISTRATION_weinberg_three_stage_kH2.md (Amendment 1)",
        "M_H2_formula": "M_Z(q_0) (q_0^2 - 1)^{-k_H}",
        "selected": "none",
        "comparison_to_data": "none (no PDG residual in this section; no assertion reads a measured value)",
        "display_row": DISPLAY_LABEL,
        "max_kH0_endpoint_residual": fmt(max_s1, 20),
        "max_kR_endpoint_residual": fmt(max_s2, 20),
        "max_display_row_residual": fmt(max_s3, 20),
        "max_identity_residual": fmt(max_s4, 20),
        "pairs": pairs_out,
        "triplet_seesaw_span_by_kH": span_by_kh,
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run assertions without writing witness JSON",
    )
    parser.add_argument(
        "--stages",
        type=int,
        choices=(2, 3),
        default=2,
        help="2: existing two-stage run (k_H = 0 configuration, N_H = 2 down to M_Z); "
        "3: three-stage run with N_H = 2 only above M_H2 (48-row table at the display row k_H = 2)",
    )
    parser.add_argument(
        "--kH-scan",
        dest="kh_scan",
        action="store_true",
        help="implies --stages 3: add the k_H = 1..k_R scan (k_H a free named integer, owner tap 2026-12-26 22:48Z; "
        "preregistration Amendment 1)",
    )
    args = parser.parse_args()
    if args.kh_scan:
        args.stages = 3
    if args.stages == 3:
        # The three-stage witness always carries the k_H scan (Amendment 1): k_H = 2 alone is only a display row.
        args.kh_scan = True

    t0 = time.perf_counter()
    data, assertions = run_probe(stages=args.stages, kh_scan=args.kh_scan)
    elapsed_ms = int(round((time.perf_counter() - t0) * 1000))

    passed_cnt = sum(1 for a in assertions if a["passed"])
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(f"  [{mark}] {a['name']}: computed={a['computed'][:32]} expected={a['expected'][:32]}")
    print(f"All {passed_cnt}/{len(assertions)} assertions passed in {elapsed_ms} ms.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness and args.stages == 3:
        out_dir = _ROOT / "computations" / "standard_model"
        wb = WitnessBuilder("weinberg-three-stage-chiral-threshold", engine="mpmath", output_dir=out_dir)
        wb.set_description(
            "85-dps proton-pinned zero-fit three-stage Weinberg running (owner tap 2026-12-26): Left-Right model on "
            "[M_R, M_U], SM with N_H = 2 on [M_H2, M_R], SM with N_H = 1 on [M_Z, M_H2], M_H2 = M_Z (q_0^2-1)^{-k_H} "
            "with k_H a free named integer (owner tap 2026-12-26 22:48Z): the k_H = 1..k_R scan (with --kH-scan) is the "
            "result; the 48-row table is at the display row k_H = 2 (not selected). Preregistered in "
            "PREREGISTRATION_weinberg_three_stage_kH2.md (Amendment 1)."
        )
        wb.set_content_block("ident:two-stage-weinberg-chiral-threshold-rg")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("stages", 3)
        wb.add_parameter("k_H_display_row", K_H_DISPLAY)
        wb.add_parameter("kH_scan", bool(args.kh_scan))
        q0_50_str = fmt(mp.mpf(data["scales"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        for a in assertions:
            wb.add_assertion(a["name"], computed=a["computed"], expected=a["expected"],
                             tolerance=a["tolerance"], source=a["source"])
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")
    elif not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "weinberg-two-stage-chiral-threshold",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit witness for Wave-5 Phase 5C (qou-w5e5): "
            "Stage-T2 two-stage projective Georgi-Quinn-Weinberg Left-Right braided parity + Type-B N_H=2 "
            "threshold RG running across pre-existing QOU derived scales (selected = none), closed-form "
            "Amaldi-de Boer-Furstenau 2-loop leading-log stability check, and locked bottle-vs-beam "
            "free-neutron lifetime tau_n^*(q_0) = 882.65 s experimental discriminator."
        )
        wb.set_content_block("thm:two-stage-weinberg-chiral-threshold-rg")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["calibration_and_electroweak_scales"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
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
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
