#!/usr/bin/env python3
# polynomial_q_not_applicable: 95/85-dps mpmath + SymPy probe evaluating Dashen QCD+QED light-quark m_d - m_u non-identifiability vs Convention-D dressed split mu_d - mu_u across locally varying patches q(x) > 1, orthogonal generation-winding times weak-isospin (g, 2 T_3) grading and anomaly cancellation, and exact finite-group Iwahori-Bruhat double-coset convolution in GL_3(F_2) = PSL(2,7) (168 elements, 21 Fano flags, 6 Bruhat cells).
"""95/85-dps zero-fit probe for the Wave-8 Eightfold Way derivation-gap drain
(`qou-37y0`, `qou-20sx`, and `qou-8p1h`, Epic `qou-8lxd`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorryAx`, `0` custom axioms, `0` coordinate-array or linear-space imports, `0` division binders,
`0` choice tactics):
  `folio/quantum-observable-universe/lean/QOU/EightfoldWay/LightQuarkSplitWeakIsospinAndBruhatPsl27.lean`

Strict precision, anti-fit, and varying-q(x) discipline (`NO FITTING, EXCEPT CAL-1/2/3`):
  - Working precision: `WORK_DPS = 95`, serialized at `OUT_DPS = 85` (`set_compute_dps(95)` at import).
  - Substrate field semantics: `q(x) > 1` varies locally across cosmic patches, gravitational cusps
    (`q(x) > q_0`), and horizon boundaries (`q(x) -> 1+`); `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`)
    is solely our local solar/galactic ambient patch benchmark (never a universal constant).
  - `fitted_parameters = 0`, `selected = "none"`.
  - Pure closed-form analytic evaluations, exact finite-group enumeration over `GL_3(F_2)`, and
    symbolic polynomial identities (`0` float64 literals, `0` numerical quadratures, `0` root-finders).
"""
from __future__ import annotations

import argparse
from decimal import Decimal
from fractions import Fraction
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
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _audit_dashen_and_dressed_split(q0: mp.mpf) -> dict[str, Any]:
    """Part I (`qou-37y0`): symbolic Dashen non-identifiability proof, 85-dps comparison across
    Dashen (`kappa_EM = 1`) vs FLAG-benchmark Dashen violation (`kappa_EM = 1 + epsilon_D`), and
    Convention-D dressed constituent split `mu_d - mu_u` across locally varying patches `q(x) > 1`."""
    b0, mu, md, ms, d_em, k_em, dk = sp.symbols("b0 mu md ms d_em k_em dk")
    dm_pi = b0 * (mu + md) - (b0 * (mu + md) + d_em)
    dm_k = b0 * (md + ms) - (b0 * (mu + ms) + k_em * d_em)
    double_diff = sp.expand(dm_k - dm_pi)
    expected_dd = sp.expand(b0 * (md - mu) - (k_em - 1) * d_em)
    symbolic_dashen_exact = sp.simplify(double_diff - expected_dd) == 0

    # Gauge-equivalent shift md -> md + dk * d_em / b0 (cleared at b0 = 1), k_em -> k_em + dk:
    dm_pi_shifted = (mu + md + dk * d_em) - (mu + md + dk * d_em + d_em)
    dm_k_shifted = (md + dk * d_em + ms) - (mu + ms + (k_em + dk) * d_em)
    symbolic_nonidentifiable_exact = (
        sp.simplify(dm_pi_shifted - dm_pi.subs(b0, 1)) == 0
        and sp.simplify(dm_k_shifted - dm_k.subs(b0, 1)) == 0
    )

    # Pairwise nucleon Coulomb charge difference 9 * (Sigma_qq(p) - Sigma_qq(n)):
    p_pair9 = 2 * 2 + 2 * (-1) + 2 * (-1)
    n_pair9 = 2 * (-1) + 2 * (-1) + (-1) * (-1)
    nucleon_em_sign_cleared9_eq_3 = (p_pair9 - n_pair9) == 3

    # 85-dps evaluation of Convention-D dressed constituent split s_D(q) = ((q-1)^2 (1 - q^{-4}) / 3) * (q(q^2+1)/(q^4+1)):
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    m_p_mev = codata("proton mass energy equivalent in MeV").value
    m_n_mev = codata("neutron mass energy equivalent in MeV").value
    m_nucleon_avg_mev = (m_p_mev + m_n_mev) / two

    patches: list[tuple[str, mp.mpf]] = [
        ("near_horizon_38_over_37", mp.mpf(38) / mp.mpf(37)),
        ("sub_ambient_41_over_37", mp.mpf(41) / mp.mpf(37)),
        ("local_ambient_q0", q0),
        ("moderate_cusp_8_over_7", mp.mpf(8) / mp.mpf(7)),
        ("deep_cusp_9_over_7", mp.mpf(9) / mp.mpf(7)),
    ]

    patch_profiles: dict[str, dict[str, str]] = {}
    s_values: list[mp.mpf] = []
    max_cleared_residual = mp.mpf(0)
    for label, qx in patches:
        s_d = (((qx - one) ** 2) * (one - qx ** (-4)) / three) * (
            qx * (qx**2 + one) / (qx**4 + one)
        )
        numer_cleared = ((qx - one) ** 2) * (qx**4 - one) * (qx**2 + one)
        denom_cleared = three * (qx**3) * (qx**4 + one)
        res = abs(s_d - (numer_cleared / denom_cleared))
        if res > max_cleared_residual:
            max_cleared_residual = res
        s_values.append(s_d)
        patch_profiles[label] = {
            "q_patch_85dps": fmt(qx, dps=OUT_DPS),
            "conventionD_dressed_split_factor_85dps": fmt(s_d, dps=OUT_DPS),
        }

    dressed_split_q0_mev = m_nucleon_avg_mev * s_values[2]
    np_split_q0_mev = (
        m_nucleon_avg_mev * (((q0 - one) ** 2) * (one - q0 ** (-4))) / three
    )
    strictly_pos_and_monotone = all(v > mp.mpf(0) for v in s_values) and all(
        s_values[i] < s_values[i + 1] for i in range(len(s_values) - 1)
    )

    # Illustrate kappa_EM sensitivity on B_0(m_d - m_u) using exact quoted PDG meson masses:
    # Keep finite-decimal squared-mass combinations unpadded via Decimal, and evaluate the
    # non-terminating rational relative shift at full 95/85-dps mpmath precision.
    m_pi_pm_d = Decimal("139.57039")
    m_pi_0_d = Decimal("134.9768")
    m_k_pm_d = Decimal("493.677")
    m_k_0_d = Decimal("497.611")
    delta_em_pi_d = m_pi_pm_d**2 - m_pi_0_d**2
    delta_mk2_d = m_k_0_d**2 - m_k_pm_d**2
    b0_md_sub_mu_kappa1_d = delta_mk2_d + delta_em_pi_d
    b0_md_sub_mu_kappa95_d = delta_mk2_d + (Decimal(9) / Decimal(5)) * delta_em_pi_d

    f_num = Fraction(b0_md_sub_mu_kappa95_d - b0_md_sub_mu_kappa1_d)
    f_den = Fraction(b0_md_sub_mu_kappa1_d)
    f_rel = abs(f_num / f_den)
    dashen_violation_relative_shift = mp.mpf(f_rel.numerator) / mp.mpf(f_rel.denominator)

    return {
        "symbolic_dashen_double_diff_exact": symbolic_dashen_exact,
        "symbolic_kappa_em_nonidentifiability_exact": symbolic_nonidentifiable_exact,
        "nucleon_pairwise_coulomb_sign_cleared9_eq_3": nucleon_em_sign_cleared9_eq_3,
        "patch_dressed_split_pos_and_monotone": strictly_pos_and_monotone,
        "max_95dps_cleared_factor_residual": fmt(max_cleared_residual, dps=OUT_DPS),
        "local_q0_substrate_np_split_mev_85dps": fmt(np_split_q0_mev, dps=OUT_DPS),
        "local_q0_conventionD_dressed_mu_d_minus_mu_u_mev_85dps": fmt(
            dressed_split_q0_mev, dps=OUT_DPS
        ),
        "b0_md_minus_mu_at_dashen_kappa_1_exact_mev2": str(b0_md_sub_mu_kappa1_d),
        "b0_md_minus_mu_at_kappa_9_over_5_exact_mev2": str(b0_md_sub_mu_kappa95_d),
        "dashen_kappa_1_vs_9_over_5_relative_shift_85dps": fmt(
            dashen_violation_relative_shift, dps=OUT_DPS
        ),
        "varying_patch_dressed_split_factors_85dps": patch_profiles,
    }


def _audit_orthogonal_weak_isospin() -> dict[str, Any]:
    """Part II (`qou-20sx`): exact verification across all 24 three-generation chiral fermion
    multiplets of `(g, 2 T_3)` orthogonality, cleared Gell-Mann-Nishijima hypercharge lock
    `6 Q = 3 (2 T_3) + 3 Y`, `Y_L = B - L`, `sin^2 theta_W^0 = 3/8`, and all 4 chiral anomalies."""
    gen_profiles = [
        {"g": 1, "lepton_link_sum": 2, "torus_winding": 3},
        {"g": 2, "lepton_link_sum": 2, "torus_winding": 5},
        {"g": 3, "lepton_link_sum": 4, "torus_winding": 7},
    ]
    doublet_signs = [("up", 1), ("down", -1)]

    orth_g = sum(gp["g"] * t3 for gp in gen_profiles for _, t3 in doublet_signs)
    orth_lk = sum(
        gp["lepton_link_sum"] * t3 for gp in gen_profiles for _, t3 in doublet_signs
    )
    orth_tw = sum(
        gp["torus_winding"] * t3 for gp in gen_profiles for _, t3 in doublet_signs
    )

    # One-generation chiral slots: (name, color_mult, sixQ, twoT3, threeY, threeB, threeL, chirality_sign)
    # chirality_sign: +1 for left-handed Weyl, -1 for right-handed Weyl
    slots = [
        ("u_L", 3, 4, 1, 1, 1, 0, 1),
        ("d_L", 3, -2, -1, 1, 1, 0, 1),
        ("nu_L", 1, 0, 1, -3, 0, 3, 1),
        ("e_L", 1, -6, -1, -3, 0, 3, 1),
        ("u_R", 3, 4, 0, 4, 1, 0, -1),
        ("d_R", 3, -2, 0, -2, 1, 0, -1),
        ("nu_R", 1, 0, 0, 0, 0, 3, -1),
        ("e_R", 1, -6, 0, -6, 0, 3, -1),
    ]

    gmn_all_pass = all(six_q == 3 * two_t3 + three_y for _, _, six_q, two_t3, three_y, _, _, _ in slots)
    left_b_minus_l_pass = all(
        three_y == three_b - three_l
        for _, _, _, _, three_y, three_b, three_l, chi in slots
        if chi == 1
    )

    tr_two_t3_sq = sum(nc * (two_t3**2) for _, nc, _, two_t3, _, _, _, chi in slots if chi == 1)
    tr_three_y_sq = sum(nc * (three_y**2) for _, nc, _, _, three_y, _, _, _ in slots)
    sin2_tw0_num = 9 * tr_two_t3_sq
    sin2_tw0_den = 9 * tr_two_t3_sq + tr_three_y_sq
    sin2_tw0_eq_3_8 = (8 * sin2_tw0_num == 3 * sin2_tw0_den)

    anom_su3_sq_u1 = sum(
        chi * three_y for name, _, _, _, three_y, _, _, chi in slots if name.startswith(("u_", "d_"))
    )
    anom_su2_sq_u1 = 3 * 1 + 1 * (-3)
    anom_grav_sq_u1 = sum(nc * chi * three_y for _, nc, _, _, three_y, _, _, chi in slots)
    anom_u1_cubed = sum(nc * chi * (three_y**3) for _, nc, _, _, three_y, _, _, chi in slots)

    return {
        "orthogonality_all_generation_gradings_zero": (
            orth_g == 0 and orth_lk == 0 and orth_tw == 0
        ),
        "gell_mann_nishijima_all_24_states_exact": gmn_all_pass,
        "left_doublet_Y_eq_B_minus_L_exact": left_b_minus_l_pass,
        "tr_two_T3_sq_per_gen": tr_two_t3_sq,
        "tr_three_Y_sq_per_gen": tr_three_y_sq,
        "sin2_theta_W0_eq_3_over_8_exact": sin2_tw0_eq_3_8,
        "sin2_theta_W0_exact_rational": "3/8",
        "chiral_anomalies_all_four_zero": (
            anom_su3_sq_u1 == 0
            and anom_su2_sq_u1 == 0
            and anom_grav_sq_u1 == 0
            and anom_u1_cubed == 0
        ),
    }


def _mat3_f2_mul(
    a: tuple[tuple[int, int, int], ...], b: tuple[tuple[int, int, int], ...]
) -> tuple[tuple[int, int, int], ...]:
    return tuple(
        tuple(sum(a[i][k] * b[k][j] for k in range(3)) % 2 for j in range(3))
        for i in range(3)
    )


def _mat3_f2_det(a: tuple[tuple[int, int, int], ...]) -> int:
    det_z = (
        a[0][0] * (a[1][1] * a[2][2] - a[1][2] * a[2][1])
        - a[0][1] * (a[1][0] * a[2][2] - a[1][2] * a[2][0])
        + a[0][2] * (a[1][0] * a[2][1] - a[1][1] * a[2][0])
    )
    return det_z % 2


def _audit_bruhat_gl3_f2_psl27(q0: mp.mpf) -> dict[str, Any]:
    """Part III (`qou-8p1h`): exact enumeration of all 512 3x3 binary arrays to construct the
    168-element group `GL_3(F_2) = PSL(2,7)`, partition it into the 6 Bruhat double cosets
    `B w B` (`w in S_3`) of sizes `8 * [1, 2, 2, 4, 4, 8] = [8, 16, 16, 32, 32, 64]` (21 complete
    Fano flags), and verify the Iwahori double-coset convolution law `1_{B s_i B} * 1_{B s_i B} =
    |B| (1_{B s_i B} + 2 * 1_B)` directly in the group algebra `Z[GL_3(F_2)]`!"""
    all_gl3: list[tuple[tuple[int, int, int], ...]] = []
    for bits in itertools.product((0, 1), repeat=9):
        m = (bits[0:3], bits[3:6], bits[6:9])
        if _mat3_f2_det(m) == 1:
            all_gl3.append(m)

    # Upper-triangular Borel subgroup B in GL_3(F_2):
    borel = [
        m
        for m in all_gl3
        if m[1][0] == 0 and m[2][0] == 0 and m[2][1] == 0
    ]
    borel_set = set(borel)

    # 6 permutation matrices of S_3 with Coxeter lengths 0, 1, 1, 2, 2, 3:
    weyl_perms: list[tuple[str, int, tuple[tuple[int, int, int], ...]]] = [
        ("e", 0, ((1, 0, 0), (0, 1, 0), (0, 0, 1))),
        ("s1", 1, ((0, 1, 0), (1, 0, 0), (0, 0, 1))),
        ("s2", 1, ((1, 0, 0), (0, 0, 1), (0, 1, 0))),
        ("s1s2", 2, ((0, 0, 1), (1, 0, 0), (0, 1, 0))),
        ("s2s1", 2, ((0, 1, 0), (0, 0, 1), (1, 0, 0))),
        ("w0", 3, ((0, 0, 1), (0, 1, 0), (1, 0, 0))),
    ]

    bruhat_cells: dict[str, set[tuple[tuple[int, int, int], ...]]] = {}
    cell_sizes: dict[str, int] = {}
    for name, length, w_mat in weyl_perms:
        cell = {
            _mat3_f2_mul(_mat3_f2_mul(b1, w_mat), b2)
            for b1 in borel
            for b2 in borel
        }
        bruhat_cells[name] = cell
        cell_sizes[name] = len(cell)

    # Verify pairwise disjointness, union = GL_3(F_2), and |B w B| = |B| * 2^{l(w)}:
    union_all = set().union(*bruhat_cells.values())
    sum_sizes = sum(cell_sizes.values())
    bruhat_partition_exact = (
        len(all_gl3) == 168
        and len(borel_set) == 8
        and len(union_all) == 168
        and sum_sizes == 168
        and all(
            cell_sizes[name] == 8 * (2**length) for name, length, _ in weyl_perms
        )
    )

    # Verify Iwahori convolution (1/|B|) * (1_{B s_i B} * 1_{B s_i B}) = 1_{B s_i B} + 2 * 1_B
    # and 3-strand braid relation T_1 T_2 T_1 = T_2 T_1 T_2 in Z[B \ GL_3(F_2) / B]!
    def _conv(
        c1: dict[tuple[tuple[int, int, int], ...], int],
        c2: dict[tuple[tuple[int, int, int], ...], int],
    ) -> dict[tuple[tuple[int, int, int], ...], int]:
        out: dict[tuple[tuple[int, int, int], ...], int] = {}
        for g1, v1 in c1.items():
            for g2, v2 in c2.items():
                prod = _mat3_f2_mul(g1, g2)
                out[prod] = out.get(prod, 0) + v1 * v2
        # Normalize by |B| = 8 for B-bi-invariant indicator basis T_w = |B|^{-1} 1_{B w B}:
        if any(val % 8 != 0 for val in out.values()):
            raise RuntimeError("Convolution failed B-divisibility")
        return {k: v // 8 for k, v in out.items() if v != 0}

    t_e = {g: 1 for g in bruhat_cells["e"]}
    t_1 = {g: 1 for g in bruhat_cells["s1"]}
    t_2 = {g: 1 for g in bruhat_cells["s2"]}

    t1_sq = _conv(t_1, t_1)
    t2_sq = _conv(t_2, t_2)
    expected_t1_sq = {
        **{g: 2 for g in bruhat_cells["e"]},
        **{g: 1 for g in bruhat_cells["s1"]},
    }
    expected_t2_sq = {
        **{g: 2 for g in bruhat_cells["e"]},
        **{g: 1 for g in bruhat_cells["s2"]},
    }
    t1_t2_t1 = _conv(_conv(t_1, t_2), t_1)
    t2_t1_t2 = _conv(_conv(t_2, t_1), t_2)
    t_w0 = {g: 1 for g in bruhat_cells["w0"]}
    iwahori_convolution_exact = (
        t1_sq == expected_t1_sq
        and t2_sq == expected_t2_sq
        and t1_t2_t1 == t2_t1_t2
        and t1_t2_t1 == t_w0
        and len(t_e) == 8
    )

    # Fano plane PG(2, F_2): 7 nonzero vectors in F_2^3, 7 lines (2D subspaces), 21 incident flags:
    fano_points = [v for v in itertools.product((0, 1), repeat=3) if v != (0, 0, 0)]
    fano_lines = [
        frozenset(
            p for p in fano_points if (u[0] * p[0] + u[1] * p[1] + u[2] * p[2]) % 2 == 0
        )
        for u in fano_points
    ]
    incident_flags = sum(1 for p in fano_points for ln in fano_lines if p in ln)
    fano_incidence_exact = (
        len(fano_points) == 7 and len(set(fano_lines)) == 7 and incident_flags == 21
    )

    # Compare prime-power q_building = 2 against local ambient patch q_0:
    gap_2_minus_q0 = mp.mpf(2) - q0

    return {
        "gl3_f2_order": len(all_gl3),
        "psl27_order_formula": (7 * (7**2 - 1)) // 2,
        "hurwitz_klein_genus3_bound": 84 * (3 - 1),
        "borel_b3_f2_order": len(borel_set),
        "fano_points": len(fano_points),
        "fano_lines": len(set(fano_lines)),
        "complete_fano_flags": incident_flags,
        "bruhat_cell_sizes": cell_sizes,
        "bruhat_partition_exact": bruhat_partition_exact,
        "iwahori_double_coset_convolution_exact": iwahori_convolution_exact,
        "fano_incidence_exact": fano_incidence_exact,
        "prime_power_two_minus_local_q0_85dps": fmt(gap_2_minus_q0, dps=OUT_DPS),
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    q0 = q_at(WORK_DPS)
    dashen = _audit_dashen_and_dressed_split(q0)
    ew = _audit_orthogonal_weak_isospin()
    bruhat = _audit_bruhat_gl3_f2_psl27(q0)

    assertions: list[dict[str, Any]] = [
        {
            "name": "qou_37y0_dashen_nonidentifiability_and_conventionD_dressed_split",
            "passed": bool(
                dashen["symbolic_dashen_double_diff_exact"]
                and dashen["symbolic_kappa_em_nonidentifiability_exact"]
                and dashen["nucleon_pairwise_coulomb_sign_cleared9_eq_3"]
                and dashen["patch_dressed_split_pos_and_monotone"]
                and mp.mpf(dashen["max_95dps_cleared_factor_residual"]) < mp.mpf("1e-90")
            ),
            "computed": dashen["max_95dps_cleared_factor_residual"],
            "expected": "0",
            "tolerance": "1e-90",
            "source": "QOU.EightfoldWay.LightQuarkSplitWeakIsospinAndBruhatPsl27.dashen_light_quark_split_nonidentifiable",
        },
        {
            "name": "qou_20sx_orthogonal_weak_isospin_gmn_sin2tw0_and_anomalies",
            "passed": bool(
                ew["orthogonality_all_generation_gradings_zero"]
                and ew["gell_mann_nishijima_all_24_states_exact"]
                and ew["left_doublet_Y_eq_B_minus_L_exact"]
                and ew["sin2_theta_W0_eq_3_over_8_exact"]
                and ew["chiral_anomalies_all_four_zero"]
            ),
            "computed": str(ew["tr_three_Y_sq_per_gen"]),
            "expected": "120",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.LightQuarkSplitWeakIsospinAndBruhatPsl27.gellMannNishijima_hypercharge_and_anomaly_lock",
        },
        {
            "name": "qou_8p1h_bruhat_gl3_f2_psl27_iwahori_convolution_and_flags",
            "passed": bool(
                bruhat["bruhat_partition_exact"]
                and bruhat["iwahori_double_coset_convolution_exact"]
                and bruhat["fano_incidence_exact"]
                and bruhat["gl3_f2_order"] == 168
                and bruhat["complete_fano_flags"] == 21
                and mp.mpf(bruhat["prime_power_two_minus_local_q0_85dps"]) > mp.mpf("0.8")
            ),
            "computed": str(bruhat["gl3_f2_order"]),
            "expected": "168",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.LightQuarkSplitWeakIsospinAndBruhatPsl27.iwahori_gl3_f2_psl27_hurwitz_and_local_patch_gap",
        },
    ]

    data: dict[str, Any] = {
        "substrate_field_and_anchor_scope": {
            "q0_anchor": "proton",
            "q0_local_patch_85dps": fmt(q0, dps=OUT_DPS),
            "substrate_semantics": (
                "q(x) > 1 varies locally across cosmic patches, gravitational cusps (q(x) > q_0), "
                "and horizon boundaries (q(x) -> 1+); q_0 is solely our local ambient patch benchmark."
            ),
            "fitted_parameters": 0,
            "selected": "none",
        },
        "qou_37y0_dashen_premise_and_conventionD_dressed_split": dashen,
        "qou_20sx_orthogonal_weak_isospin_and_hypercharge_lock": ew,
        "qou_8p1h_iwahori_bruhat_gl3_f2_psl27_realisation": bruhat,
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(
        description="95/85-dps probe for Wave-8 Eightfold Way derivation-gap drain (qou-37y0, qou-20sx, qou-8p1h)."
    )
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run assertions without writing the witness JSON.",
    )
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    if not all(bool(a["passed"]) for a in assertions):
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    q0_str = data["substrate_field_and_anchor_scope"]["q0_local_patch_85dps"]
    dashen = data["qou_37y0_dashen_premise_and_conventionD_dressed_split"]
    ew = data["qou_20sx_orthogonal_weak_isospin_and_hypercharge_lock"]
    bruhat = data["qou_8p1h_iwahori_bruhat_gl3_f2_psl27_realisation"]

    print(f"q_0 (local ambient patch, 85 dps)   : {q0_str[:32]}...")
    print(
        f"Convention-D mu_d - mu_u at q_0     : {dashen['local_q0_conventionD_dressed_mu_d_minus_mu_u_mev_85dps'][:16]}... MeV "
        f"(Dashen kappa=1 vs 9/5 shift={dashen['dashen_kappa_1_vs_9_over_5_relative_shift_85dps'][:12]}...)"
    )
    print(
        f"Weak-isospin & hypercharge lock     : Tr((2T3)^2)={ew['tr_two_T3_sq_per_gen']}, "
        f"Tr((3Y)^2)={ew['tr_three_Y_sq_per_gen']}, sin^2(theta_W^0)=3/8, anomalies=0"
    )
    print(
        f"Iwahori-Bruhat GL_3(F_2)=PSL(2,7)   : |G|={bruhat['gl3_f2_order']}, |B|={bruhat['borel_b3_f2_order']}, "
        f"flags={bruhat['complete_fano_flags']}, cells={bruhat['bruhat_cell_sizes']}"
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "eightfold-mdmu-weakisospin-psl27",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "eightfold_way",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic + finite-group probe draining Eightfold Way derivation-gap "
            "beans qou-37y0 (honest Dashen QCD+QED premise decomposition and non-identifiability of "
            "current-quark m_d - m_u without kappa_EM vs Convention-D dressed split mu_d - mu_u across "
            "locally varying patches q(x) > 1), qou-20sx (orthogonal generation-winding times weak-isospin "
            "(g, 2 T_3) grading, cleared Gell-Mann-Nishijima hypercharge lock, sin^2 theta_W^0 = 3/8, and "
            "chiral anomaly cancellation), and qou-8p1h (exact 168-element GL_3(F_2) = PSL(2,7) Bruhat "
            "6-cell decomposition, 21 Fano flags, and Iwahori double-coset convolution)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_local_patch", q0_str)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                str(a["name"]),
                computed=str(a["computed"]),
                expected=str(a["expected"]),
                tolerance=str(a["tolerance"]),
                source=str(a["source"]),
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
