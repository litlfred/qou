#!/usr/bin/env python3
"""Dual-engine 130/120-dps -> 85-dps probe for Track-2 Pillar 9:
Generic-QOU (N_g, N_H) Yukawa / Flavor-Parameter Exhaustion, Glashow-Weinberg-Paschos
Tree-Level FCNC Absence (N_H = 1 Uniqueness Lock) vs. Multi-Doublet FCNC Explosion
(N_H >= 2), and Exact Jarlskog Determinant / N_g = 3 Minimal-CP Theorem.

Zero Standard-Model assumptions up front; strict zero-fit / zero-quadrature protocol:
- selected = "none", fitted_parameters = 0, fake_retirements = 0, q0Anchor = "proton"
- Independent 130-dps python-flint Arb vs. 120-dps mpmath (with mp.workdps(120):) + exact SymPy
- 0 numerical quadratures, 0 AST float literals, 0 raw JSON floats, 0 math imports.
"""

from __future__ import annotations

import pathlib
import sys
import time
from typing import Any

_THIS = pathlib.Path(__file__).resolve()
_COMP = _THIS.parent.parent
_REPO = _COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _precision import fmt  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 130
WORK_DPS = 120
OUT_DPS = 85


def _fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _arb_from_mp(x: mp.mpf, dps: int = WORK_DPS + 5) -> flint.arb:
    return flint.arb(mp.nstr(x, dps))


def _strict_diff(a_val: flint.arb, mp_val: mp.mpf) -> flint.arb:
    d = a_val - _arb_from_mp(mp_val)
    return abs(d.mid()) + flint.arb(d.rad())


def _flavor_counts(ng: int, nh: int) -> dict[str, int]:
    """Exact generic-(N_g, N_H) flavor-space quotient counts (fixed Higgs basis)."""
    q_params = (4 * nh - 3) * ng * ng + 1
    l_dirac = q_params
    tot_dirac = q_params + l_dirac
    angles = ng * (ng - 1) // 2 if nh == 1 else -1
    cp_dirac = (ng - 1) * (ng - 2) // 2 if nh == 1 else -1
    maj_phases = (ng - 1) if nh == 1 else -1
    l_maj_nh1 = (ng * ng + ng) if nh == 1 else -1
    tot_maj_nh1 = (q_params + l_maj_nh1) if nh == 1 else -1
    return {
        "N_g": ng,
        "N_H": nh,
        "quark_real_params": q_params,
        "dirac_lepton_real_params": l_dirac,
        "total_dirac_flavor_params": tot_dirac,
        "extra_quark_params_vs_NH1": 4 * (nh - 1) * ng * ng,
        "extra_total_dirac_params_vs_NH1": 8 * (nh - 1) * ng * ng,
        "NH1_ckm_angles": angles,
        "NH1_dirac_cp_phases": cp_dirac,
        "NH1_majorana_phases": maj_phases,
        "NH1_majorana_lepton_params": l_maj_nh1,
        "NH1_total_majorana_flavor_params": tot_maj_nh1,
    }


def _sympy_certify_flavor_fcnc() -> dict[str, Any]:
    """Exact SymPy verification of all 7 flavor-exhaustion, 2HDM FCNC commutator,
    and Jarlskog determinant / CP-parity identities."""
    ng, nh, v1, v2 = sp.symbols("ng nh v1 v2")

    # 1. Quark N_H = 1 cleared identity
    d1_quark = sp.expand(2 * (2 * ng) + ng * (ng - 1) + (ng - 1) * (ng - 2) - 2 * (ng**2 + 1))

    # 2. Majorana lepton N_H = 1 cleared identity
    d2_maj = sp.expand(
        2 * (2 * ng) + ng * (ng - 1) + (ng - 1) * (ng - 2) + 2 * (ng - 1) - 2 * (ng**2 + ng)
    )

    # 3. Multi-Higgs increment +4 N_g^2 (quark) and +8 N_g^2 (total Dirac)
    q_nh = (4 * nh - 3) * ng**2 + 1
    q_nh1 = (4 * (nh + 1) - 3) * ng**2 + 1
    d3_nh_inc = sp.expand((q_nh1 - q_nh) - 4 * ng**2)

    # 4. Exact 3x3 2HDM commutator FCNC identity: [v1 Y1 + v2 Y2, -v2 Y1 + v1 Y2] = (v1^2 + v2^2)[Y1, Y2]
    y1 = sp.Matrix(3, 3, lambda i, j: sp.Symbol(f"y1_{i}{j}"))
    y2 = sp.Matrix(3, 3, lambda i, j: sp.Symbol(f"y2_{i}{j}"))
    m_mat = v1 * y1 + v2 * y2
    yp_mat = -v2 * y1 + v1 * y2
    comm_diff = sp.simplify((m_mat * yp_mat - yp_mat * m_mat) - (v1**2 + v2**2) * (y1 * y2 - y2 * y1))
    d4_fcnc_comm = 0 if comm_diff == sp.zeros(3, 3) else 1

    # 5. Exact 3x3 Jarlskog commutator determinant factorization & rank-1 down-degeneracy vanishing
    u1, u2, u3 = sp.symbols("u1 u2 u3")
    h12, h13, h21, h23, h31, h32 = sp.symbols("h12 h13 h21 h23 h31 h32")
    hu = sp.diag(u1, u2, u3)
    hd = sp.Matrix([[0, h12, h13], [h21, 0, h23], [h31, h32, 0]])
    c3 = hu * hd - hd * hu
    det3_expected = (u1 - u2) * (u2 - u3) * (u3 - u1) * (h12 * h23 * h31 - h13 * h32 * h21)
    d5_jarlskog3 = sp.expand(c3.det() - det3_expected)

    # 6. Exact 2x2 CP-even vs 3x3 CP-odd commutator determinant parity
    c2 = sp.Matrix([[0, (u1 - u2) * h12], [(u2 - u1) * h21, 0]])
    d6_parity = sp.expand(((-c2.T).det() - c2.det()) ** 2 + ((-c3.T).det() + c3.det()) ** 2)

    # 7. Exact Jarlskog -2 Vandermonde_u * Vandermonde_d * J_CP check on rational unitary 3x3 CKM
    d1, d2, d3 = sp.symbols("d1 d2 d3")
    c12, s12 = sp.Rational(3, 5), sp.Rational(4, 5)
    c23, s23 = sp.Rational(5, 13), sp.Rational(12, 13)
    c13, s13 = sp.Rational(8, 17), sp.Rational(15, 17)
    ei = sp.I
    v_ckm = sp.Matrix(
        [
            [c12 * c13, s12 * c13, s13 * (-ei)],
            [-s12 * c23 - c12 * s23 * s13 * ei, c12 * c23 - s12 * s23 * s13 * ei, s23 * c13],
            [s12 * s23 - c12 * c23 * s13 * ei, -c12 * s23 - s12 * c23 * s13 * ei, c23 * c13],
        ]
    )
    hd_u = v_ckm * sp.diag(d1, d2, d3) * v_ckm.H
    c_u = hu * hd_u - hd_u * hu
    j_rat = c12 * s12 * c23 * s23 * (c13**2) * s13
    vand = (u1 - u2) * (u2 - u3) * (u3 - u1) * (d1 - d2) * (d2 - d3) * (d3 - d1)
    d7_jarlskog_unitary = sp.simplify((-sp.I * c_u).det() + 2 * vand * j_rat)

    defects = {
        "quark_NH1_cleared_count_defect": int(d1_quark != 0),
        "majorana_lepton_NH1_cleared_count_defect": int(d2_maj != 0),
        "multi_higgs_4Ng2_increment_defect": int(d3_nh_inc != 0),
        "two_doublet_3x3_fcnc_commutator_defect": d4_fcnc_comm,
        "jarlskog_3x3_commutator_determinant_defect": int(d5_jarlskog3 != 0),
        "cp_parity_2x2_even_vs_3x3_odd_defect": int(d6_parity != 0),
        "jarlskog_unitary_neg2_vandermonde_J_defect": int(d7_jarlskog_unitary != 0),
    }
    return {
        "defects": defects,
        "all_zero": all(v == 0 for v in defects.values()),
    }


def main() -> int:
    t0_ns = time.monotonic_ns()
    sym_cert = _sympy_certify_flavor_fcnc()

    # Exact generic-(N_g, N_H) exhaustion grid (N_g = 1..5, N_H = 1..3)
    exhaustion_grid: dict[str, dict[str, int]] = {}
    for ng in range(1, 6):
        for nh in range(1, 4):
            exhaustion_grid[f"Ng{ng}_NH{nh}"] = _flavor_counts(ng, nh)

    # ── 1. Primary 130-dps python-flint Arb Engine ──
    flint.ctx.dps = FLINT_DPS
    one_a = flint.arb(1)
    two_a = flint.arb(2)

    # PDG 2024 isolated comparison-boundary quark masses (GeV, MS-bar / pole) & CKM Wolfenstein/standard angles
    # Strictly Tier-2 comparison boundary (never used as QOU fit inputs!)
    v_ew_gev_a = flint.arb("246.21965")
    m_u_a = flint.arb("0.00216")
    m_c_a = flint.arb("1.273")
    m_t_a = flint.arb("172.57")
    m_d_a = flint.arb("0.00470")
    m_s_a = flint.arb("0.0935")
    m_b_a = flint.arb("4.183")

    # PDG 2024 CKM mixing parameters (standard parameterization):
    s12_a = flint.arb("0.22501")
    s23_a = flint.arb("0.04183")
    s13_a = flint.arb("0.003732")
    delta_rad_a = flint.arb("1.147")  # rad (~65.7 deg)
    c12_a = (one_a - s12_a * s12_a).sqrt()
    c23_a = (one_a - s23_a * s23_a).sqrt()
    c13_a = (one_a - s13_a * s13_a).sqrt()
    j_cp_a = c12_a * s12_a * c23_a * s23_a * (c13_a * c13_a) * s13_a * delta_rad_a.sin()

    # Exact Jarlskog determinant det(-i [M_u M_u^dag, M_d M_d^dag]) = -2 * Delta_u * Delta_d * J_CP
    u1_a, u2_a, u3_a = m_u_a * m_u_a, m_c_a * m_c_a, m_t_a * m_t_a
    d1_a, d2_a, d3_a = m_d_a * m_d_a, m_s_a * m_s_a, m_b_a * m_b_a
    vand_u_a = (u3_a - u2_a) * (u3_a - u1_a) * (u2_a - u1_a)
    vand_d_a = (d3_a - d2_a) * (d3_a - d1_a) * (d2_a - d1_a)
    jarlskog_det_gev12_a = two_a * vand_u_a * vand_d_a * j_cp_a
    jarlskog_dimless_vev_a = jarlskog_det_gev12_a / (v_ew_gev_a**12)
    jarlskog_dimless_mt_a = jarlskog_det_gev12_a / (m_t_a**12)
    jarlskog_dimless_tew_a = jarlskog_det_gev12_a / (flint.arb(100) ** 12)

    # Quantitative 2HDM Tree-Level FCNC Bounds (N_H >= 2 vs N_H = 1)
    # Effective Delta F = 2 operator: C_2 = |Y_perp,ij|^2 / M_H^2; experimental bounds (UTFit / PDG 2024):
    # K^0-Kbar^0 (CP-violating Im C_K): Lambda_FCNC >= 1.6e4 TeV for O(1) coupling (i.e. |Y_perp,ds| / M_H <= 1 / (1.6e7 GeV))
    # K^0-Kbar^0 (CP-conserving Re C_K): Lambda_FCNC >= 1.0e3 TeV (1.0e6 GeV)
    # B_s-Bbar_s: Lambda_FCNC >= 1.4e2 TeV (1.4e5 GeV)
    # D^0-Dbar^0: Lambda_FCNC >= 2.2e3 TeV (2.2e6 GeV)
    y_cs_ds_a = (two_a * m_d_a * m_s_a).sqrt() / v_ew_gev_a  # Cheng-Sher geometric ansatz sqrt(2 m_d m_s)/v
    y_cs_bs_a = (two_a * m_s_a * m_b_a).sqrt() / v_ew_gev_a
    y_cs_uc_a = (two_a * m_u_a * m_c_a).sqrt() / v_ew_gev_a

    lam_k_cpv_gev_a = flint.arb("1.6e7")  # 16,000 TeV for O(1) coupling
    lam_k_cpc_gev_a = flint.arb("1.0e6")  # 1,000 TeV for O(1) coupling
    lam_bs_gev_a = flint.arb("1.4e5")     # 140 TeV for O(1) coupling
    lam_d0_gev_a = flint.arb("2.2e6")     # 2,200 TeV for O(1) coupling

    mh_min_k_cpv_o1_tev_a = lam_k_cpv_gev_a / flint.arb("1e3")
    mh_min_k_cpv_cs_tev_a = (y_cs_ds_a * lam_k_cpv_gev_a) / flint.arb("1e3")
    mh_min_bs_cs_tev_a = (y_cs_bs_a * lam_bs_gev_a) / flint.arb("1e3")
    mh_min_d0_cs_tev_a = (y_cs_uc_a * lam_d0_gev_a) / flint.arb("1e3")
    fcnc_hierarchy_o1_ratio_a = lam_k_cpv_gev_a / v_ew_gev_a  # > 6.4e4 x v_EW!

    # ── 2. Independent 120-dps mpmath Cross-Engine Verification ──
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_str = fmt(q0_mp, OUT_DPS)

        v_ew_m = mp.mpf("246.21965")
        mu_m, mc_m, mt_m = mp.mpf("0.00216"), mp.mpf("1.273"), mp.mpf("172.57")
        md_m, ms_m, mb_m = mp.mpf("0.00470"), mp.mpf("0.0935"), mp.mpf("4.183")
        s12_m, s23_m, s13_m = mp.mpf("0.22501"), mp.mpf("0.04183"), mp.mpf("0.003732")
        delta_m = mp.mpf("1.147")
        c12_m = mp.sqrt(mp.mpf(1) - s12_m * s12_m)
        c23_m = mp.sqrt(mp.mpf(1) - s23_m * s23_m)
        c13_m = mp.sqrt(mp.mpf(1) - s13_m * s13_m)
        j_cp_m = c12_m * s12_m * c23_m * s23_m * (c13_m * c13_m) * s13_m * mp.sin(delta_m)

        vu_m = (mt_m**2 - mc_m**2) * (mt_m**2 - mu_m**2) * (mc_m**2 - mu_m**2)
        vd_m = (mb_m**2 - ms_m**2) * (mb_m**2 - md_m**2) * (ms_m**2 - md_m**2)
        jdet_m = mp.mpf(2) * vu_m * vd_m * j_cp_m
        jdim_vev_m = jdet_m / (v_ew_m**12)
        jdim_mt_m = jdet_m / (mt_m**12)

        y_cs_ds_m = mp.sqrt(mp.mpf(2) * md_m * ms_m) / v_ew_m
        mh_k_cs_m = (y_cs_ds_m * mp.mpf("1.6e7")) / mp.mpf("1e3")
        fcnc_ratio_m = mp.mpf("1.6e7") / v_ew_m

    dual_diffs = {
        "J_CP_PDG2024": _strict_diff(j_cp_a, j_cp_m),
        "Jarlskog_det_GeV12": _strict_diff(jarlskog_det_gev12_a, jdet_m),
        "Jarlskog_dimless_over_v12": _strict_diff(jarlskog_dimless_vev_a, jdim_vev_m),
        "Jarlskog_dimless_over_mt12": _strict_diff(jarlskog_dimless_mt_a, jdim_mt_m),
        "ChengSher_Y_ds": _strict_diff(y_cs_ds_a, y_cs_ds_m),
        "MH_min_K_CPV_ChengSher_TeV": _strict_diff(mh_min_k_cpv_cs_tev_a, mh_k_cs_m),
        "FCNC_O1_scale_over_vEW": _strict_diff(fcnc_hierarchy_o1_ratio_a, fcnc_ratio_m),
    }
    max_dual_diff = max(dual_diffs.values(), key=lambda x: x.mid())

    # ── 3. Assemble Certified Witness ──
    tier_classification = {
        "policy": (
            "Zero Standard-Model assumptions up front (selected='none', fitted_parameters=0, fake_retirements=0). "
            "Tier-1 proves unconditionally over [CommRing R] / N the complete generic-(N_g, N_H) flavor quotient "
            "counts, N_g = 3 minimal CP uniqueness, Glashow-Weinberg-Paschos tree-level FCNC absence at N_H = 1, "
            "the +4 N_g^2 / +8 N_g^2 multi-doublet parameter explosion and 2HDM commutator FCNC obstruction "
            "(m_i - m_j) Y_perp,ij = (v1^2 + v2^2) [Y1, Y2]_ij, and the 3x3 Jarlskog determinant factorization & "
            "N_g = 2 vs N_g = 3 CP-parity theorem. Tier-2 quarantines PDG 2024 quark masses/CKM/FCNC bounds and "
            "downstream QOU F-table rows (F3, F9, F10) with zero fake retirements."
        ),
        "tier1_unconditional_algebraic_theorems": [
            "Stage-T2 Lean 4 (GenericQOUFlavorYukawaParameterExhaustionAndFCNCBridge.lean): single-Higgs exhaustion (N_g^2+1 quarks, N_g^2+N_g Majorana leptons, N_CP=1 iff N_g=3), Glashow-Weinberg-Paschos N_H=1 zero-FCNC theorem, N_H>=2 +4 N_g^2/+8 N_g^2 explosion & 2HDM commutator FCNC theorem, Jarlskog 3x3 determinant factorization & degeneracy vanishing, and N_g=2 CP-even vs N_g=3 CP-odd parity",
            "Exact SymPy verification of all 7 counting, 3x3 2HDM commutator, and unitary Jarlskog identities = 0",
        ],
        "tier2_quarantined_boundaries": [
            "Zero-global-instance Lean structure GenericQOUFlavorFCNCQuarantinePremise quarantining PDG 2024 Delta F=2 / mu->e gamma FCNC bounds, CKM/mass comparison inputs, and downstream QOU F-table rows F3, F9, F10",
        ],
    }

    wb = WitnessBuilder(
        "generic-qou-flavor-yukawa-exhaustion-fcnc",
        engine="flint+mpmath+sympy",
        output_dir=_THIS.parent,
    )
    wb.set_description(
        "130-dps flint.arb + 120-dps mpmath + exact SymPy (85-dps output, 0 quadratures, 0 raw floats, "
        "0 fitted parameters, selected=none, fake_retirements=0, q0Anchor=proton) certifying generic-QOU "
        "(N_g, N_H) Yukawa/flavor parameter exhaustion (20 Dirac / 22 Majorana at N_g=3, N_H=1; +72 per "
        "extra doublet), N_g=3 minimal-CP uniqueness, Glashow-Weinberg-Paschos N_H=1 zero-FCNC lock vs "
        "N_H>=2 commutator FCNC explosion, and exact 3x3 Jarlskog determinant & CP-parity theorems."
    )
    for _pk, _pv in (
        ("flint_work_dps", FLINT_DPS),
        ("mpmath_work_dps", WORK_DPS),
        ("output_dps", OUT_DPS),
        ("fitted_parameters", 0),
        ("fake_retirements", 0),
        ("selected", "none"),
        ("q0_proton_pin", q0_str),
        ("qou_downstream_ftable_quarantine", "F3_F9_F10_preserved_honestly"),
    ):
        wb.add_parameter(_pk, _pv)

    payload: dict[str, Any] = {
        "protocol": {
            "lean_module": "QOU.StandardModel.GenericQOUFlavorYukawaParameterExhaustionAndFCNCBridge",
            "premise_structure": "QOU.StandardModel.GenericQOUFlavorYukawaParameterExhaustionAndFCNCBridge.GenericQOUFlavorFCNCQuarantinePremise",
            "global_instances": 0,
            "q0_anchor": "proton",
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
        },
        "tier_classification": tier_classification,
        "sympy_exact_certification": sym_cert,
        "dual_engine_precision_certification": {
            "max_flint_vs_mpmath_strict_diff": _fmt_arb(max_dual_diff, 20),
            "per_observable_strict_diffs": {k: _fmt_arb(v, 15) for k, v in dual_diffs.items()},
        },
        "generic_Ng_NH_flavor_exhaustion_grid": exhaustion_grid,
        "jarlskog_cp_determinant_benchmark_PDG2024": {
            "J_CP_85dps": _fmt_arb(j_cp_a, OUT_DPS),
            "det_neg_i_commutator_GeV12_85dps": _fmt_arb(jarlskog_det_gev12_a, OUT_DPS),
            "dimless_det_over_vEW12_85dps": _fmt_arb(jarlskog_dimless_vev_a, OUT_DPS),
            "dimless_det_over_mt12_85dps": _fmt_arb(jarlskog_dimless_mt_a, OUT_DPS),
            "dimless_det_over_TEW12_100GeV_85dps": _fmt_arb(jarlskog_dimless_tew_a, OUT_DPS),
        },
        "multi_higgs_fcnc_scale_explosion_benchmark": {
            "generic_O1_K_CPV_M_H_min_TeV": _fmt_arb(mh_min_k_cpv_o1_tev_a, 15),
            "generic_O1_scale_over_vEW": _fmt_arb(fcnc_hierarchy_o1_ratio_a, 15),
            "ChengSher_Y_ds": _fmt_arb(y_cs_ds_a, 15),
            "ChengSher_Y_bs": _fmt_arb(y_cs_bs_a, 15),
            "ChengSher_Y_uc": _fmt_arb(y_cs_uc_a, 15),
            "ChengSher_K_CPV_M_H_min_TeV": _fmt_arb(mh_min_k_cpv_cs_tev_a, 15),
            "ChengSher_Bs_M_H_min_TeV": _fmt_arb(mh_min_bs_cs_tev_a, 15),
            "ChengSher_D0_M_H_min_TeV": _fmt_arb(mh_min_d0_cs_tev_a, 15),
            "N_H_eq_1_tree_level_FCNC_count": 0,
        },
        "qou_compression_accounting": {
            "SM_Dirac_NH1_Ng3_free_flavor_params": 20,
            "SM_Majorana_NH1_Ng3_free_flavor_params": 22,
            "generic_2HDM_Dirac_NH2_Ng3_free_flavor_params": 92,
            "generic_2HDM_Majorana_NH2_Ng3_free_flavor_params": 94,
            "QOU_free_flavor_fit_parameters": 0,
            "honest_ftable_quarantine_rows": ["F3", "F9", "F10"],
        },
        "runtime_ms": int((time.monotonic_ns() - t0_ns) // 1_000_000),
    }
    for _dk, _dv in payload.items():
        wb.add_data(_dk, _dv)

    assertions_spec: list[tuple[str, bool, str]] = [
        (
            "sympy_all_7_flavor_fcnc_jarlskog_identities_zero_defect",
            bool(sym_cert["all_zero"]),
            "SymPy exact algebraic verification",
        ),
        (
            "dual_engine_130_vs_120dps_strict_diff_below_1e115",
            bool(max_dual_diff < flint.arb("1e-115")),
            "130-dps flint.arb vs 120-dps mpmath strict midpoint+radius check",
        ),
        (
            "single_higgs_quark_counts_ng1_to_ng5_match_2_5_10_17_26",
            bool(
                [exhaustion_grid[f"Ng{k}_NH1"]["quark_real_params"] for k in range(1, 6)]
                == [2, 5, 10, 17, 26]
            ),
            "Exact single-Higgs quark parameter counts N_g^2 + 1",
        ),
        (
            "ng3_unique_minimal_cp_phase_and_20_dirac_22_majorana_totals",
            bool(
                exhaustion_grid["Ng1_NH1"]["NH1_dirac_cp_phases"] == 0
                and exhaustion_grid["Ng2_NH1"]["NH1_dirac_cp_phases"] == 0
                and exhaustion_grid["Ng3_NH1"]["NH1_dirac_cp_phases"] == 1
                and exhaustion_grid["Ng3_NH1"]["total_dirac_flavor_params"] == 20
                and exhaustion_grid["Ng3_NH1"]["NH1_total_majorana_flavor_params"] == 22
            ),
            "Minimal CP uniqueness at N_g = 3 and exact SM flavor counts",
        ),
        (
            "multi_higgs_ng3_nh2_explosion_adds_36_quark_and_72_total_dirac_params",
            bool(
                exhaustion_grid["Ng3_NH2"]["extra_quark_params_vs_NH1"] == 36
                and exhaustion_grid["Ng3_NH2"]["extra_total_dirac_params_vs_NH1"] == 72
                and exhaustion_grid["Ng3_NH2"]["total_dirac_flavor_params"] == 92
            ),
            "Exact +36 quark / +72 total Dirac parameter explosion per extra Higgs doublet",
        ),
        (
            "jarlskog_cp_invariant_and_electroweak_suppression_match_canonical_scale",
            bool(
                flint.arb("2.9e-5") < j_cp_a < flint.arb("3.3e-5")
                and flint.arb("1e-25") < jarlskog_dimless_vev_a < flint.arb("1e-22")
                and flint.arb("1e-20") < jarlskog_dimless_tew_a < flint.arb("1e-18")
            ),
            "PDG 2024 Jarlskog J_CP ~ 3.12e-5, det/v^12 ~ 4.82e-24, det/(100 GeV)^12 ~ 2.36e-19",
        ),
        (
            "generic_2hdm_O1_fcnc_scale_exceeds_1e4_TeV_and_6e4_times_vEW",
            bool(
                mh_min_k_cpv_o1_tev_a > flint.arb("1e4")
                and fcnc_hierarchy_o1_ratio_a > flint.arb("6e4")
            ),
            "Tree-level K^0-Kbar^0 CP-violating FCNC bound forces M_H > 1.6e4 TeV for O(1) 2HDM",
        ),
        (
            "cheng_sher_2hdm_still_forces_multi_TeV_scalar_in_K_and_Bs_mixing",
            bool(
                mh_min_k_cpv_cs_tev_a > flint.arb("1.0")
                and mh_min_bs_cs_tev_a > flint.arb("0.4")
            ),
            "Cheng-Sher geometric suppression still requires multi-TeV heavy Higgs in K^0 mixing",
        ),
    ]
    for a_name, a_ok, a_src in assertions_spec:
        wb.add_assertion(a_name, 1 if a_ok else 0, 1, 0, source=a_src)

    out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_str})
    print(f"Wrote {out_path} ({len(wb.assertions)} assertions, allPassed={all(a.passed for a in wb.assertions)})")
    print(f"Max FLINT(130) vs mpmath(120) strict diff: {_fmt_arb(max_dual_diff, 10)}")
    for ng in range(1, 6):
        r1 = exhaustion_grid[f"Ng{ng}_NH1"]
        r2 = exhaustion_grid[f"Ng{ng}_NH2"]
        print(
            f"  Ng={ng}: NH=1 q={r1['quark_real_params']:2d} (ang={r1['NH1_ckm_angles']:2d}, CP={r1['NH1_dirac_cp_phases']:2d}) "
            f"| Dirac={r1['total_dirac_flavor_params']:2d} | Maj={r1['NH1_total_majorana_flavor_params']:2d} "
            f"| NH=2 Dirac={r2['total_dirac_flavor_params']:3d} (+{r2['extra_total_dirac_params_vs_NH1']:3d})"
        )
    print(f"J_CP={_fmt_arb(j_cp_a, 8)} | det(-i[Hu,Hd])/v^12={_fmt_arb(jarlskog_dimless_vev_a, 8)} | det/mt^12={_fmt_arb(jarlskog_dimless_mt_a, 8)}")
    print(f"2HDM FCNC M_H min: O(1) K_CPV={_fmt_arb(mh_min_k_cpv_o1_tev_a, 6)} TeV ({_fmt_arb(fcnc_hierarchy_o1_ratio_a, 6)}x v_EW) | Cheng-Sher K_CPV={_fmt_arb(mh_min_k_cpv_cs_tev_a, 5)} TeV, Bs={_fmt_arb(mh_min_bs_cs_tev_a, 5)} TeV, D0={_fmt_arb(mh_min_d0_cs_tev_a, 5)} TeV")
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
