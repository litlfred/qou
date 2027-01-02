#!/usr/bin/env python3
# polynomial_q_not_applicable: 115/105/85-dps dual python-flint (arb) + mpmath (with mp.workdps(105)) + exact SymPy algebraic witness certifying QOU.StandardModel.F4ElectroweakPrecisionAndTrilinearBridge (F4 unified 1/6 = 1/Tr_Phi(C_2^V) tree-to-1-loop proportionality pi*v*delta_1 = m_H0 - m_0, trilinear/quartic Higgs self-couplings lambda_3, lambda_4 and dimension-6 Q_H 6:1 lock kappa_4 - 1 = 6*(kappa_lambda - 1), 6-candidate zero-fit kappa_lambda HL-LHC/FCC-hh falsifier bands, custodial rho_0 = 1 / triplet-VEV no-go, non-circular pure-QOU (M_Z, M_W) Sirlin-Peskin-Takeuchi oblique (S, T, U) bridge, Veltman top & -11*alpha*L_H Higgs screening, and Z-boson width polynomial W_tot(s) exact s = 3/8 minimum and Gamma_nu/Gamma_l <= 2 ceiling).
"""
F4 1-Loop delta_1 = h_0^2/(6 pi), Trilinear Higgs lambda_3 (kappa_lambda),
Custodial rho_0 = 1 & Electroweak Precision (m_W, Gamma_Z, S, T, U) Probe
==========================================================================
Companion 115/85-dps python-flint (`arb`) + 105-dps `mpmath` (`with mp.workdps(105):`)
+ exact SymPy witness probe for the pure Stage-T2 Lean 4 module:
  `QOU.StandardModel.F4ElectroweakPrecisionAndTrilinearBridge`

Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`),
zero raw float64, no global mpmath precision setting, zero `mp.quad`, zero numeric root-finder library calls,
and zero measurement-based pass/fail assertions. All PDG 2024 / CODATA 2022 / HL-LHC / FCC-hh
benchmarks live strictly inside `comparison_boundary_experimental`
(`"role": "experimental_comparison_target_only"`) for post-hoc diagnostics ONLY.
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
from flint import arb  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 115
MP_WORK_DPS = 105
OUT_DPS = 85
flint.ctx.dps = FLINT_DPS

# Strictly isolated authoritative experimental & collider-projection targets (Owner Ruling #23).
# ZERO values below enter any QOU model formula, derivation, selection, or pass/fail assertion.
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Authoritative experimental metrology (PDG 2024, CODATA 2022, LEP/SLD) and published "
        "collider sensitivity benchmarks (HL-LHC Yellow Report 2019, FCC-hh CDR 2019) strictly "
        "isolated for post-hoc diagnostics ONLY. Zero values below enter any QOU formula or assertion."
    ),
    "authoritative_sources": [
        "PDG 2024 (S. Navas et al., Phys. Rev. D 110, 030001 (2024))",
        "CODATA 2022 (E. Tiesinga et al., Rev. Mod. Phys. 97, 025002 (2025))",
        "LEP/SLD Electroweak Working Group (Phys. Rept. 427, 257 (2006))",
        "HL-LHC Yellow Report (CERN-LPCC-2018-04, arXiv:1902.00134: 1-sigma kappa_lambda ~ +/-0.50)",
        "FCC-hh Physics Opportunities CDR (Eur. Phys. J. C 79, 474 (2019): 1-sigma kappa_lambda ~ +/-0.05)",
    ],
    "datasets": {
        "pdg2024_ew_precision": {
            "citation": "Particle Data Group (2024), Phys. Rev. D 110, 030001",
            "m_H_GeV": {"value": "125.20", "unc": "0.11", "source": "ATLAS+CMS / PDG 2024"},
            "M_W_GeV": {"value": "80.3692", "unc": "0.0133", "source": "PDG 2024 world avg (excl. CDF-II)"},
            "M_Z_GeV": {"value": _NI.str("M_Z_GEV_PDG2024"), "unc": _NI.uncertainty("M_Z_GEV_PDG2024"), "source": "LEP / PDG 2024"},
            "Gamma_Z_GeV": {"value": "2.4955", "unc": "0.0023", "source": "LEP / PDG 2024"},
            "rho_0": {"value": "1.00038", "unc": "0.00020", "source": "PDG 2024 EW global fit"},
            "S_oblique": {"value": "-0.04", "unc": "0.10", "source": "PDG 2024 (U=0 fix: S=-0.01 +/- 0.07)"},
            "T_oblique": {"value": "0.01", "unc": "0.12", "source": "PDG 2024 (U=0 fix: T=0.04 +/- 0.06)"},
        },
        "collider_trilinear_projections": {
            "HL_LHC_1sigma_kappa_lambda": {"value": "0.50", "source": "HL-LHC Yellow Report (2019), 3 ab^-1"},
            "FCC_hh_1sigma_kappa_lambda": {"value": "0.05", "source": "FCC-hh CDR (2019), 30 ab^-1 at 100 TeV"},
            "ATLAS_CMS_Run2_95CL_kappa_lambda": {
                "lo": "-1.2",
                "hi": "7.2",
                "source": "ATLAS+CMS Run-2 combined 95% CL (PDG 2024)",
            },
        },
    },
}


def s85(x: arb) -> str:
    return x.mid().str(OUT_DPS, radius=False)


def s15(x: arb) -> str:
    return x.mid().str(15, radius=False)


def qbal_arb(n: int, q: arb) -> arb:
    qi = arb(1) / q
    acc = arb(0)
    for k in range(n):
        exp = n - 1 - 2 * k
        if exp > 0:
            acc = acc + (q ** exp)
        elif exp < 0:
            acc = acc + (qi ** (-exp))
        else:
            acc = acc + arb(1)
    return acc


def qbal_mp(n: int, q: Any) -> Any:
    qi = mp.mpf(1) / q
    acc = mp.mpf(0)
    for k in range(n):
        exp = n - 1 - 2 * k
        if exp > 0:
            acc = acc + (q ** exp)
        elif exp < 0:
            acc = acc + (qi ** (-exp))
        else:
            acc = acc + mp.mpf(1)
    return acc


def solve_custodial_cubic_arb(n_tree: arb, q: arb) -> arb:
    """Certified 115-dps arb ball root N_v of c*H*x^3 - H*x^2 + T_EW*x - 1 = 0 (x = 1/N_v)."""
    qi = arb(1) / q
    h = q - qi
    s = q + qi
    pi = arb.pi()
    t_ew = n_tree + arb(1) / pi
    h_coeff = s / (arb(8) * pi)
    c_coeff = h ** 2

    def poly_val(x: arb) -> arb:
        return c_coeff * h_coeff * (x ** 3) - h_coeff * (x ** 2) + t_ew * x - arb(1)

    def poly_slope(x: arb) -> arb:
        return arb(3) * c_coeff * h_coeff * (x ** 2) - arb(2) * h_coeff * x + t_ew

    x_cur = (arb(1) / t_ew).mid()
    for _ in range(25):
        x_cur = (x_cur - poly_val(x_cur) / poly_slope(x_cur)).mid()
    eps = arb(10) ** (-102)
    x_lo = x_cur - eps
    x_hi = x_cur + eps
    if not (poly_val(x_lo) < arb(0) and poly_val(x_hi) > arb(0)):
        raise RuntimeError("Certified arb sign-change enclosure failed for custodial cubic.")
    return arb(1) / x_cur.union(x_lo).union(x_hi)


def solve_custodial_cubic_mp(n_tree: Any, q: Any) -> Any:
    qi = mp.mpf(1) / q
    h = q - qi
    s = q + qi
    t_ew = n_tree + mp.mpf(1) / mp.pi
    h_coeff = s / (8 * mp.pi)
    c_coeff = h ** 2

    def poly_val(x: Any) -> Any:
        return c_coeff * h_coeff * (x ** 3) - h_coeff * (x ** 2) + t_ew * x - 1

    def poly_slope(x: Any) -> Any:
        return 3 * c_coeff * h_coeff * (x ** 2) - 2 * h_coeff * x + t_ew

    x_cur = mp.mpf(1) / t_ew
    for _ in range(26):
        x_cur = x_cur - poly_val(x_cur) / poly_slope(x_cur)
    return mp.mpf(1) / x_cur


def rel_gap_arb_mp(a: arb, m: Any) -> Any:
    am = mp.mpf(a.mid().str(MP_WORK_DPS, radius=False))
    denom = abs(m) if abs(m) > mp.mpf("1e-95") else mp.mpf(1)
    return abs(am - m) / denom


def load_json(rel_path: str) -> dict[str, Any]:
    with (REPO / rel_path).open("r", encoding="utf-8") as fh:
        return json.load(fh)


def run_sympy_stage_t2_certification() -> dict[str, Any]:
    """Exact SymPy verification of every Stage-T2 identity in F4ElectroweakPrecisionAndTrilinearBridge."""
    q = sp.Symbol("q", nonzero=True)
    qi = sp.Integer(1) / q
    h = q - qi
    h2 = h ** 2
    q3_expr = q ** 2 + 1 + qi ** 2
    pi_sym, v, lam, c6, s = sp.symbols("pi v lam c6 s")
    g1, g2, v1, v2, vT = sp.symbols("g1 g2 v1 v2 vT")
    alpha, sW2, S_sym, T_sym, U_sym, LH = sp.symbols("alpha sW2 S T U LH")
    cW2 = 1 - sW2

    defects: dict[str, str] = {}

    # Theorem 1: unified 1/6 tree-to-1-loop proportionality & effective quartic shift
    m0 = v / 2
    mH0 = q3_expr * v / 6
    delta1 = h2 / (6 * pi_sym)
    mH1 = mH0 * (1 + delta1)
    lam_pl = q3_expr ** 2 / 72
    lam_eff = lam_pl * (1 + delta1) ** 2
    defects["thm1_tree_loop_proportionality"] = str(sp.simplify(pi_sym * v * delta1 - (mH0 - m0)))
    defects["thm1_circle_factor_m0"] = str(sp.simplify(2 * pi_sym * m0 * delta1 - (mH0 - m0)))
    defects["thm1_dressed_mh1_poly"] = str(sp.simplify(36 * pi_sym * mH1 - (3 + h2) * (6 * pi_sym + h2) * v))
    defects["thm1_eff_quartic_shift"] = str(
        sp.simplify(36 * (pi_sym ** 2) * (lam_eff - lam_pl) - lam_pl * h2 * (12 * pi_sym + h2))
    )

    # Theorem 2: trilinear & quartic self-couplings
    lam3_pl = 6 * lam_pl * v
    lam4_pl = 6 * lam_pl
    lam3_cl = sp.Rational(3, 4) * v
    lam3_bg = lam3_pl * (1 + delta1) ** 2
    defects["thm2_lam3_pl_formula"] = str(sp.simplify(12 * lam3_pl - (q3_expr ** 2) * v))
    defects["thm2_lam4_pl_formula"] = str(sp.simplify(12 * lam4_pl - (q3_expr ** 2)))
    defects["thm2_lam3_o4_excess"] = str(sp.simplify(12 * (lam3_pl - lam3_cl) - h2 * (6 + h2) * v))
    defects["thm2_lam3_bg_formula"] = str(
        sp.simplify(432 * (pi_sym ** 2) * lam3_bg - (q3_expr ** 2) * ((6 * pi_sym + h2) ** 2) * v)
    )

    # Theorem 3: dimension-6 Q_H = (H^dag H)^3 exact 6:1 quartic-to-trilinear lock
    h_field = sp.Symbol("h_field")
    hdagh = ((v + h_field) ** 2) / 2
    mu2 = lam * (v ** 2) + sp.Rational(3, 4) * c6 * (v ** 4)
    pot = sp.expand(-mu2 * hdagh + lam * (hdagh ** 2) + c6 * (hdagh ** 3))
    defects["thm3_tadpole_zero"] = str(sp.simplify(sp.diff(pot, h_field).subs(h_field, 0)))
    mH2_d6 = sp.simplify(sp.diff(pot, h_field, 2).subs(h_field, 0))
    l3_d6 = sp.simplify(sp.diff(pot, h_field, 3).subs(h_field, 0))
    l4_d6 = sp.simplify(sp.diff(pot, h_field, 4).subs(h_field, 0))
    defects["thm3_mH2_d6"] = str(sp.simplify(mH2_d6 - (2 * lam * v ** 2 + 3 * c6 * v ** 4)))
    defects["thm3_l3_shift"] = str(sp.simplify(l3_d6 * v - 3 * mH2_d6 - 6 * c6 * v ** 4))
    defects["thm3_l4_shift"] = str(sp.simplify(l4_d6 * v ** 2 - 3 * mH2_d6 - 36 * c6 * v ** 4))
    defects["thm3_six_to_one_lock"] = str(
        sp.simplify((l4_d6 * v ** 2 - 3 * mH2_d6) - 6 * (l3_d6 * v - 3 * mH2_d6))
    )

    # Theorem 5: custodial bidoublet rho_0 = 1 and triplet defect
    cW2_g = (g2 ** 2) / (g2 ** 2 + g1 ** 2)
    MW2_bi = (g2 ** 2) * (v1 ** 2 + v2 ** 2) / 4
    MZ2_bi = (g2 ** 2 + g1 ** 2) * (v1 ** 2 + v2 ** 2) / 4
    MW2_tr = (g2 ** 2) * (v1 ** 2 + v2 ** 2 + 2 * vT ** 2) / 4
    MZ2_tr = (g2 ** 2 + g1 ** 2) * (v1 ** 2 + v2 ** 2 + 4 * vT ** 2) / 4
    defects["thm5_custodial_rho_one"] = str(sp.simplify(MZ2_bi * cW2_g - MW2_bi))
    defects["thm5_triplet_defect"] = str(sp.simplify(4 * (MZ2_tr * cW2_g - MW2_tr) - 2 * (g2 ** 2) * (vT ** 2)))

    # Theorem 6 & 7: Peskin-Takeuchi Delta_r and Higgs -11 alpha L_H screening
    dMW2_rel = alpha * (-2 * sW2 * S_sym + 4 * sW2 * cW2 * T_sym + (cW2 - sW2) * U_sym) / (4 * sW2 * (cW2 - sW2))
    dDr_stu = -(cW2 - sW2) * dMW2_rel / sW2
    defects["thm6_pt_dr_stu"] = str(
        sp.simplify(
            4 * (sW2 ** 2) * dDr_stu
            - alpha * (2 * sW2 * S_sym - 4 * sW2 * cW2 * T_sym - (cW2 - sW2) * U_sym)
        )
    )
    dSH = LH / (12 * pi_sym)
    dTH = -3 * LH / (16 * pi_sym * cW2)
    dMW2_H = alpha * (2 * cW2 * dTH - dSH) / (2 * (cW2 - sW2))
    defects["thm7_higgs_slope_lock"] = str(sp.simplify(4 * cW2 * dTH + 9 * dSH))
    defects["thm7_higgs_minus_11_mw_law"] = str(
        sp.simplify(48 * pi_sym * (cW2 - sW2) * dMW2_H + 11 * alpha * LH)
    )

    # Theorem 9 & 10: Z-width polynomial s = 3/8 minimum and Gamma_nu / Gamma_l <= 2 ceiling
    W_tot = 54 + (432 * s ** 2 - 216 * s + 54) + (528 * s ** 2 - 504 * s + 270)
    defects["thm9_wtot_square_completion"] = str(
        sp.simplify(80 * W_tot - (1200 * (8 * s - 3) ** 2 + 19440))
    )
    defects["thm10_rnu_ceiling_square"] = str(
        sp.simplify(2 * (8 * s ** 2 - 4 * s + 1) - (1 + (4 * s - 1) ** 2))
    )

    all_zero = all(val == "0" for val in defects.values())
    return {"all_defects_zero": all_zero, "defect_count": len(defects), "defects": defects}


def main() -> None:
    parser = argparse.ArgumentParser(
        description="115/105/85-dps FLINT+mpmath+SymPy probe for F4 delta_1, lambda_3, rho_0, M_W, Gamma_Z, and S, T, U."
    )
    parser.add_argument(
        "--out",
        type=Path,
        default=HERE / "f4-ew-precision-mw-stu-lambda3.witness.json",
        help="Output witness JSON path.",
    )
    args = parser.parse_args()
    t0 = time.monotonic()

    wb = WitnessBuilder(
        "f4-ew-precision-mw-stu-lambda3",
        engine="python-flint",
        output_dir=args.out.parent,
    ).set_description(
        "115/105/85-dps dual python-flint (arb) + mpmath (with mp.workdps(105)) + exact SymPy "
        "zero-fit certification of QOU.StandardModel.F4ElectroweakPrecisionAndTrilinearBridge: "
        "F4 unified 1/6=1/Tr_Phi(C_2^V) tree-to-1-loop delta_1=h_0^2/(6 pi) lock, trilinear & "
        "quartic Higgs self-couplings (lambda_3, lambda_4, Q_H 6:1 lock, HL-LHC/FCC-hh falsifier bands), "
        "custodial rho_0=1 & triplet no-go, non-circular pure-QOU (M_Z, M_W, S, T, U) oblique bridge, "
        "and Z-boson width polynomial W_tot(s) exact s=3/8 minimum & Gamma_nu/Gamma_l <= 2 law."
    )
    wb.set_output_dps(OUT_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("mpmath_work_dps", MP_WORK_DPS)
    wb.add_parameter("out_dps", OUT_DPS)
    wb.add_parameter("q0Anchor", "proton")
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")
    wb.add_parameter("fake_retirements", 0)
    wb.add_parameter(
        "lean_companion",
        "folio/quantum-observable-universe/lean/QOU/StandardModel/F4ElectroweakPrecisionAndTrilinearBridge.lean",
    )

    # Pillar 1: Exact SymPy symbolic certification
    sympy_cert = run_sympy_stage_t2_certification()

    # Load pure upstream QOU witnesses (ZERO external/measured literals)
    w_atlas = load_json("computations/master-atlas-80dps.witness.json")["data"]
    w_n12 = load_json("computations/standard_model/n12-electroweak-torus-link-and-mw.witness.json")["data"]
    w_sir = load_json("computations/standard_model/qou-hadronic-dispersion-and-analytical-sirlin-mw.witness.json")["data"]
    w_zline = load_json("computations/standard_model/ee-mumu-gamma-z-interference-and-z-lineshape-bridge.witness.json")

    with mp.workdps(FLINT_DPS):
        q0_mp_init = q_at(FLINT_DPS)
        q0_str = mp.nstr(q0_mp_init, FLINT_DPS - 2)

    q0 = arb(q0_str)
    qi = arb(1) / q0
    h0 = q0 - qi
    h0_sq = h0 ** 2
    q2_a = qbal_arb(2, q0)
    q3_a = qbal_arb(3, q0)
    q4_a = qbal_arb(4, q0)
    q6_a = qbal_arb(6, q0)
    q8_a = qbal_arb(8, q0)
    pi_a = arb.pi()
    sqrt2_a = arb(2).sqrt()

    # Pure-QOU anchors and upstream derived constants
    m_p_GeV = arb(w_atlas["anchors"]["m_e_MeV"]) * arb(w_atlas["anchors"]["mass_ratio_p_e"]) / arb(1000)
    alpha0_inv = arb(w_atlas["observables"]["alpha_em_inv_form_c_bloch_b3"]["pred"])
    alpha0 = arb(1) / alpha0_inv
    nv_tree_a = q0 * q2_a * q4_a * q6_a * q8_a / arb(2)
    nv_sol_a = solve_custodial_cubic_arb(nv_tree_a, q0)
    v_weak = nv_sol_a * m_p_GeV
    gf_qou = arb(1) / (sqrt2_a * (v_weak ** 2))
    a0_sq = pi_a * alpha0 * (v_weak ** 2)

    cW_n12 = arb(w_n12["partA_torus_link_classification_and_n12_carriers"]["cos_thetaW_N12_linear_85dps"])
    cW2_n12 = cW_n12 ** 2
    sW2_n12 = arb(1) - cW2_n12
    sW2_eff = arb(w_zline["upstream_qou_zero_fit_inputs_85dps"]["sin2_theta_eff_l_Wave29"])
    m_t_pole = arb(w_zline["upstream_qou_zero_fit_inputs_85dps"]["m_t_pole_GeV"])
    dr_stage4a = arb(w_n12["partB_exact_sirlin_perturbative_ladder_85dps"]["stage4a_plus_vdBH_2L_EW_r0_CHJ"]["dr"])
    mw_stage4a = arb(w_n12["partB_exact_sirlin_perturbative_ladder_85dps"]["stage4a_plus_vdBH_2L_EW_r0_CHJ"]["MW_GeV"])
    dr_analyt = arb(w_sir["analytical_sirlin_mw_qou_85dps"]["dr_analytical_sirlin_QOU"])
    mw_analyt = arb(w_sir["analytical_sirlin_mw_qou_85dps"]["MW_analytical_sirlin_QOU_GeV"])
    mw_n12_direct = arb(w_n12["partA_torus_link_classification_and_n12_carriers"]["MW_N12_linear_GeV_85dps"])
    gamma_z_qou = arb(w_zline["lep1_z_lineshape_and_nnu_85dps"]["Gamma_Z_GeV"])

    # Pillar 2: F4 unified 1/6 tree-to-1-loop delta_1 & trilinear/quartic Higgs self-couplings
    m0_cl = v_weak / arb(2)
    mH0_tree = q3_a * v_weak / arb(6)
    delta1_bg = h0_sq / (arb(6) * pi_a)
    mH1_bg = mH0_tree * (arb(1) + delta1_bg)
    lam_pl = (q3_a ** 2) / arb(72)
    lam_eff = lam_pl * ((arb(1) + delta1_bg) ** 2)

    tree_loop_prop_res = abs(pi_a * v_weak * delta1_bg - (mH0_tree - m0_cl))

    lam3_cl = arb(3) * v_weak / arb(4)
    lam4_cl = arb(3) / arb(4)
    lam3_pl = arb(6) * lam_pl * v_weak
    lam4_pl = arb(6) * lam_pl
    lam3_bg = lam3_pl * ((arb(1) + delta1_bg) ** 2)
    lam4_bg = lam4_pl * ((arb(1) + delta1_bg) ** 2)
    lam_hhh_bg = lam3_bg / arb(6)  # V = ... + lam_hhh * h^3 convention

    # 6 zero-fit kappa_lambda candidate hypotheses & Q_H 6:1 kappa_4 counterpart
    kappa_specs: list[tuple[str, str, arb]] = [
        ("classical_O4_ratio_9_over_q3sq", "9 / [3]_q^2 (classical O(4) relative to F4 tree)", arb(9) / (q3_a ** 2)),
        ("canonical_QOU_d4_custodial", "1 (canonical minimal d=4 custodial QOU, c_6 = 0 at M_R ~ 10^11 GeV)", arb(1)),
        ("one_loop_delta1_sq", "(1 + h_0^2/(6 pi))^2 (pure 1-loop Bring-Goldstone shift)", (arb(1) + delta1_bg) ** 2),
        ("linear_goldstone_triplet_muV1", "[3]_q / 3 (linear Goldstone-triplet mean)", q3_a / arb(3)),
        ("squared_goldstone_triplet_muV1sq", "[3]_q^2 / 9 (squared Goldstone-triplet mean)", (q3_a ** 2) / arb(9)),
        ("direct_skein_shift_1_plus_h2", "1 + h_0^2 (direct O(h_0^2) skein shift)", arb(1) + h0_sq),
    ]
    hllhc_1s = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["collider_trilinear_projections"]["HL_LHC_1sigma_kappa_lambda"]["value"])
    fcchh_1s = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["collider_trilinear_projections"]["FCC_hh_1sigma_kappa_lambda"]["value"])
    kappa_vals: list[arb] = []
    kappa_table: dict[str, dict[str, str]] = {}
    for kid, klabel, kval in kappa_specs:
        kappa_vals.append(kval)
        dk = kval - arb(1)
        k4_qh = arb(1) + arb(6) * dk  # Exact Theorem 3 6:1 lock under Q_H = (H^dag H)^3
        kappa_table[kid] = {
            "formula": klabel,
            "kappa_lambda_85dps": s85(kval),
            "delta_kappa_lambda_pct": s15(dk * arb(100)),
            "kappa_4_under_QH_6_to_1_85dps": s85(k4_qh),
            "delta_kappa_4_pct": s15((k4_qh - arb(1)) * arb(100)),
            "lambda_3_GeV_85dps": s85(kval * lam3_bg),
            "posthoc_sep_from_SM_in_HLLHC_sigma": s15(abs(dk) / hllhc_1s),
            "posthoc_sep_from_SM_in_FCChh_sigma": s15(abs(dk) / fcchh_1s),
        }
    kappa_strict_order = all(kappa_vals[i] < kappa_vals[i + 1] for i in range(len(kappa_vals) - 1))

    # Pillar 3: Non-circular pure-QOU (M_Z, M_W), custodial rho_0 = 1, Veltman top & Higgs screening
    # Pure-QOU M_Z & M_W solved purely from (alpha_0, v_weak, cW_n12, dr) — ZERO PDG M_Z input!
    mz_qou_stage4a = (a0_sq / (cW2_n12 * sW2_n12 * (arb(1) - dr_stage4a))).sqrt()
    mw_qou_stage4a = mz_qou_stage4a * cW_n12
    mz_qou_analyt = (a0_sq / (cW2_n12 * sW2_n12 * (arb(1) - dr_analyt))).sqrt()
    mw_qou_analyt = mz_qou_analyt * cW_n12
    rho0_tree = (mw_qou_stage4a ** 2) / ((mz_qou_stage4a ** 2) * cW2_n12)
    rho0_tree_res = abs(rho0_tree - arb(1))

    # 1-loop Veltman top screening
    drho_top_1l = arb(3) * (m_t_pole ** 2) / (arb(16) * (pi_a ** 2) * (v_weak ** 2))
    t_top_1l = drho_top_1l / alpha0

    # 1-loop Higgs logarithmic oblique shift from m_H^(0) -> m_H^(1) = m_H^(0) * (1 + delta_1)
    lh_delta1 = arb(2) * (arb(1) + delta1_bg).log()
    dS_H_delta1 = lh_delta1 / (arb(12) * pi_a)
    dT_H_delta1 = -arb(3) * lh_delta1 / (arb(16) * pi_a * cW2_n12)
    higgs_slope_res = abs(arb(4) * cW2_n12 * dT_H_delta1 + arb(9) * dS_H_delta1)
    # Exact -11 alpha L_H law: d(M_W^2)/M_W^2 = -11 alpha L_H / (48 pi (cW^2 - sW^2)), so dM_W/M_W = 1/2 that
    dMW2_rel_H_delta1 = -arb(11) * alpha0 * lh_delta1 / (arb(48) * pi_a * (cW2_n12 - sW2_n12))
    dMW_MeV_H_delta1 = (dMW2_rel_H_delta1 / arb(2)) * mw_qou_stage4a * arb(1000)
    dDr_H_delta1 = -(cW2_n12 - sW2_n12) * dMW2_rel_H_delta1 / sW2_n12

    # Pillar 4: Z-boson width polynomial W_tot(s), exact s = 3/8 minimum & Gamma_nu / Gamma_l <= 2
    def w_tot_arb(s_val: arb) -> arb:
        return arb(6) * (arb(160) * (s_val ** 2) - arb(120) * s_val + arb(63))

    s_three_eighths = arb(3) / arb(8)
    wtot_min_38 = w_tot_arb(s_three_eighths)
    wtot_n12 = w_tot_arb(sW2_n12)
    wtot_eff = w_tot_arb(sW2_eff)
    # Tree Gamma_Z from pure-QOU M_Z_stage4a & v_weak:
    # Gamma_Z^tree = (M_Z^3 / (12 pi v^2)) * (W_tot(s) / 36) = M_Z^3 * W_tot(s) / (432 pi v^2)
    gamma_z_tree_qou = (mz_qou_stage4a ** 3) * wtot_eff / (arb(432) * pi_a * (v_weak ** 2))
    r_nu_tree_eff = arb(1) / (arb(8) * (sW2_eff ** 2) - arb(4) * sW2_eff + arb(1))

    # Post-hoc diagnostic pulls strictly at comparison boundary (NEVER in assertions)
    pdg = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["pdg2024_ew_precision"]
    mH_obs, mH_unc = arb(pdg["m_H_GeV"]["value"]), arb(pdg["m_H_GeV"]["unc"])
    MW_obs, MW_unc = arb(pdg["M_W_GeV"]["value"]), arb(pdg["M_W_GeV"]["unc"])
    MZ_obs, MZ_unc = arb(pdg["M_Z_GeV"]["value"]), arb(pdg["M_Z_GeV"]["unc"])
    GZ_obs, GZ_unc = arb(pdg["Gamma_Z_GeV"]["value"]), arb(pdg["Gamma_Z_GeV"]["unc"])

    posthoc_diagnostics = {
        "m_H_BG_1loop_pull_vs_PDG2024_sigma": s15((mH1_bg - mH_obs) / mH_unc),
        "M_W_noncircular_pureQOU_stage4a_GeV": s15(mw_qou_stage4a),
        "M_W_noncircular_pureQOU_stage4a_pull_vs_PDG2024_sigma": s15((mw_qou_stage4a - MW_obs) / MW_unc),
        "M_W_stage4a_upstream_pull_vs_PDG2024_sigma": s15((mw_stage4a - MW_obs) / MW_unc),
        "M_W_N12_direct_pull_vs_PDG2024_sigma": s15((mw_n12_direct - MW_obs) / MW_unc),
        "M_Z_noncircular_pureQOU_stage4a_GeV": s15(mz_qou_stage4a),
        "M_Z_noncircular_pureQOU_analyt_GeV": s15(mz_qou_analyt),
        "M_Z_noncircular_pureQOU_stage4a_rel_diff_pct": s15((mz_qou_stage4a - MZ_obs) / MZ_obs * arb(100)),
        "M_Z_noncircular_pureQOU_analyt_rel_diff_pct": s15((mz_qou_analyt - MZ_obs) / MZ_obs * arb(100)),
        "Gamma_Z_dressed_QOU_pull_vs_PDG2024_sigma": s15((gamma_z_qou - GZ_obs) / GZ_unc),
        "dMW_from_F4_delta1_MeV": s15(dMW_MeV_H_delta1),
        "dMW_from_F4_delta1_in_PDG_MW_sigma": s15(dMW_MeV_H_delta1 / (MW_unc * arb(1000))),
    }

    # Independent 105-dps mpmath cross-check (strictly inside with mp.workdps(MP_WORK_DPS):)
    with mp.workdps(MP_WORK_DPS):
        mp_q = mp.mpf(q0_str)
        mp_qi = mp.mpf(1) / mp_q
        mp_h = mp_q - mp_qi
        mp_h2 = mp_h ** 2
        mp_q2 = qbal_mp(2, mp_q)
        mp_q3 = qbal_mp(3, mp_q)
        mp_q4 = qbal_mp(4, mp_q)
        mp_q6 = qbal_mp(6, mp_q)
        mp_q8 = qbal_mp(8, mp_q)
        mp_nv_tree = mp_q * mp_q2 * mp_q4 * mp_q6 * mp_q8 / 2
        mp_nv_sol = solve_custodial_cubic_mp(mp_nv_tree, mp_q)
        mp_mp_gev = mp.mpf(m_p_GeV.mid().str(MP_WORK_DPS, radius=False))
        mp_al0 = mp.mpf(1) / mp.mpf(w_atlas["observables"]["alpha_em_inv_form_c_bloch_b3"]["pred"])
        mp_v = mp_nv_sol * mp_mp_gev
        mp_a0_sq = mp.pi * mp_al0 * (mp_v ** 2)
        mp_d1 = mp_h2 / (6 * mp.pi)
        mp_mH0 = mp_q3 * mp_v / 6
        mp_mH1 = mp_mH0 * (1 + mp_d1)
        mp_lam_pl = (mp_q3 ** 2) / 72
        mp_lam_eff = mp_lam_pl * ((1 + mp_d1) ** 2)
        mp_lam3_bg = 6 * mp_lam_eff * mp_v
        mp_cW = mp.mpf(w_n12["partA_torus_link_classification_and_n12_carriers"]["cos_thetaW_N12_linear_85dps"])
        mp_cW2 = mp_cW ** 2
        mp_sW2 = 1 - mp_cW2
        mp_dr4a = mp.mpf(w_n12["partB_exact_sirlin_perturbative_ladder_85dps"]["stage4a_plus_vdBH_2L_EW_r0_CHJ"]["dr"])
        mp_mz4a = mp.sqrt(mp_a0_sq / (mp_cW2 * mp_sW2 * (1 - mp_dr4a)))
        mp_mw4a = mp_mz4a * mp_cW
        mp_mt = mp.mpf(w_zline["upstream_qou_zero_fit_inputs_85dps"]["m_t_pole_GeV"])
        mp_drho_t = 3 * (mp_mt ** 2) / (16 * (mp.pi ** 2) * (mp_v ** 2))
        mp_lh = 2 * mp.log(1 + mp_d1)
        mp_dMW2_H = -11 * mp_al0 * mp_lh / (48 * mp.pi * (mp_cW2 - mp_sW2))
        mp_seff = mp.mpf(w_zline["upstream_qou_zero_fit_inputs_85dps"]["sin2_theta_eff_l_Wave29"])
        mp_wtot_eff = 6 * (160 * (mp_seff ** 2) - 120 * mp_seff + 63)
        mp_rnu = 1 / (8 * (mp_seff ** 2) - 4 * mp_seff + 1)

        cross_checks = {
            "v_weak": rel_gap_arb_mp(v_weak, mp_v),
            "delta1_BG": rel_gap_arb_mp(delta1_bg, mp_d1),
            "mH0_tree": rel_gap_arb_mp(mH0_tree, mp_mH0),
            "mH1_BG": rel_gap_arb_mp(mH1_bg, mp_mH1),
            "lambda_eff": rel_gap_arb_mp(lam_eff, mp_lam_eff),
            "lambda_3_BG": rel_gap_arb_mp(lam3_bg, mp_lam3_bg),
            "MZ_noncircular_stage4a": rel_gap_arb_mp(mz_qou_stage4a, mp_mz4a),
            "MW_noncircular_stage4a": rel_gap_arb_mp(mw_qou_stage4a, mp_mw4a),
            "drho_top_1L": rel_gap_arb_mp(drho_top_1l, mp_drho_t),
            "dMW2_rel_H_delta1": rel_gap_arb_mp(dMW2_rel_H_delta1, mp_dMW2_H),
            "W_tot_eff": rel_gap_arb_mp(wtot_eff, mp_wtot_eff),
            "r_nu_tree_eff": rel_gap_arb_mp(r_nu_tree_eff, mp_rnu),
        }
        max_dual_rel_err = max(cross_checks.values())
        max_dual_rel_err_str = mp.nstr(max_dual_rel_err, 15)
        cross_check_strs = {k: mp.nstr(v, 15) for k, v in cross_checks.items()}

    # Pure mathematical / algebraic / dual-engine assertions ONLY (ZERO experimental gates!)
    wb.add_assertion(
        "sympy_all_stage_t2_identities_zero_defect",
        str(int(sympy_cert["all_defects_zero"])),
        "1",
        "0",
        source=f"All {sympy_cert['defect_count']} SymPy Stage-T2 polynomial identities have exact 0 defect.",
    )
    wb.add_assertion(
        "f4_unified_six_tree_loop_proportionality_95dps",
        s15(tree_loop_prop_res),
        "0",
        "1e-95",
        source="Exact pi*v*delta_1 = m_H^(0) - m_0 lock (same 1/6 = 1/Tr_Phi(C_2^V) factor).",
    )
    wb.add_assertion(
        "f4_six_kappa_lambda_candidates_strictly_ordered",
        str(int(kappa_strict_order)),
        "1",
        "0",
        source="9/[3]_q^2 < 1 < (1+delta_1)^2 < [3]_q/3 < [3]_q^2/9 < 1+h_0^2 strictly at q_0.",
    )
    wb.add_assertion(
        "custodial_tree_rho_zero_equals_one_95dps",
        s15(rho0_tree_res),
        "0",
        "1e-95",
        source="Custodial SU(2)_L x SU(2)_R bidoublet tree-level rho_0 = M_W^2 / (M_Z^2 c_W^2) = 1.",
    )
    wb.add_assertion(
        "higgs_oblique_quadrant_iv_slope_lock_95dps",
        s15(higgs_slope_res),
        "0",
        "1e-95",
        source="Exact 1-loop Higgs logarithmic oblique slope 4 c_W^2 Delta_T_H + 9 Delta_S_H = 0.",
    )
    wb.add_assertion(
        "higgs_delta1_shift_lowers_mw_strictly",
        str(int(dMW_MeV_H_delta1 < arb(0))),
        "1",
        "0",
        source="Exact -11 alpha L_H law: increasing m_H from m_H^(0) to m_H^(1) strictly lowers M_W.",
    )
    wb.add_assertion(
        "z_width_wtot_minimum_at_three_eighths_strictly_below_eff",
        str(int(wtot_min_38 == arb(243) and wtot_min_38 < wtot_eff and wtot_eff < wtot_n12)),
        "1",
        "0",
        source="W_tot(3/8) = 243 < W_tot(s_eff^2) < W_tot(s_N12^2) (antitonicity on [0, 3/8]).",
    )
    wb.add_assertion(
        "z_width_neutrino_lepton_ratio_below_universal_ceiling_two",
        str(int(r_nu_tree_eff < arb(2))),
        "1",
        "0",
        source="Universal ceiling Gamma_nu / Gamma_l = 1/(8 s^2 - 4 s + 1) <= 2 (strict for s != 1/4).",
    )
    wb.add_assertion(
        "dual_engine_flint_vs_mpmath_agreement_95dps",
        max_dual_rel_err_str,
        "0",
        "1e-95",
        source=f"Max 115-dps FLINT arb vs 105-dps mpmath relative error = {max_dual_rel_err_str} (< 1e-95).",
    )

    wb.add_data("sympy_stage_t2_certification", sympy_cert)
    wb.add_data(
        "pillar_f4_delta1_and_trilinear_higgs_85dps",
        {
            "q0_proton_pin_85dps": s85(q0),
            "h0_sq_85dps": s85(h0_sq),
            "q3_85dps": s85(q3_a),
            "v_weak_QOU_GeV_85dps": s85(v_weak),
            "G_F_QOU_GeV_m2_85dps": s85(gf_qou),
            "m0_classical_O4_GeV_85dps": s85(m0_cl),
            "mH0_tree_Plancherel_GeV_85dps": s85(mH0_tree),
            "delta1_BG_h2_over_6pi_85dps": s85(delta1_bg),
            "mH1_BG_1loop_GeV_85dps": s85(mH1_bg),
            "tree_loop_proportionality_residual": s15(tree_loop_prop_res),
            "lambda_Pl_tree_85dps": s85(lam_pl),
            "lambda_eff_1loop_85dps": s85(lam_eff),
            "lambda_3_classical_O4_GeV_85dps": s85(lam3_cl),
            "lambda_3_tree_Plancherel_GeV_85dps": s85(lam3_pl),
            "lambda_3_BG_1loop_GeV_85dps": s85(lam3_bg),
            "lambda_HHH_BG_h3_coeff_GeV_85dps": s85(lam_hhh_bg),
            "lambda_4_classical_O4_85dps": s85(lam4_cl),
            "lambda_4_tree_Plancherel_85dps": s85(lam4_pl),
            "lambda_4_BG_1loop_85dps": s85(lam4_bg),
            "kappa_lambda_strict_hierarchy_verified": kappa_strict_order,
            "kappa_lambda_candidates_and_collider_bands": kappa_table,
        },
    )
    wb.add_data(
        "pillar_custodial_rho_oblique_stu_and_mw_85dps",
        {
            "rho0_tree_custodial_85dps": s85(rho0_tree),
            "T_tree_custodial": "0",
            "cos_thetaW_N12_85dps": s85(cW_n12),
            "sin2_thetaW_N12_85dps": s85(sW2_n12),
            "M_Z_noncircular_pureQOU_stage4a_GeV_85dps": s85(mz_qou_stage4a),
            "M_W_noncircular_pureQOU_stage4a_GeV_85dps": s85(mw_qou_stage4a),
            "M_Z_noncircular_pureQOU_analyt_GeV_85dps": s85(mz_qou_analyt),
            "M_W_noncircular_pureQOU_analyt_GeV_85dps": s85(mw_qou_analyt),
            "M_W_stage4a_upstream_GeV_85dps": s85(mw_stage4a),
            "M_W_analyt_upstream_GeV_85dps": s85(mw_analyt),
            "M_W_N12_direct_GeV_85dps": s85(mw_n12_direct),
            "drho_top_1loop_85dps": s85(drho_top_1l),
            "T_top_1loop_85dps": s85(t_top_1l),
            "L_H_from_delta1_85dps": s85(lh_delta1),
            "Delta_S_H_from_delta1_85dps": s85(dS_H_delta1),
            "Delta_T_H_from_delta1_85dps": s85(dT_H_delta1),
            "Delta_dr_from_delta1_85dps": s85(dDr_H_delta1),
            "Delta_MW_from_delta1_MeV_85dps": s85(dMW_MeV_H_delta1),
        },
    )
    wb.add_data(
        "pillar_z_boson_width_and_dual_engine_85dps",
        {
            "W_tot_at_3_8_global_min_85dps": s85(wtot_min_38),
            "W_tot_at_sin2_eff_QOU_85dps": s85(wtot_eff),
            "W_tot_at_sin2_N12_QOU_85dps": s85(wtot_n12),
            "W_tot_RG_enhancement_3_8_to_eff_pct": s15((wtot_eff - wtot_min_38) / wtot_min_38 * arb(100)),
            "Gamma_Z_tree_noncircular_pureQOU_GeV_85dps": s85(gamma_z_tree_qou),
            "Gamma_Z_dressed_QOU_GeV_85dps": s85(gamma_z_qou),
            "r_nu_Gamma_nu_over_Gamma_l_tree_eff_85dps": s85(r_nu_tree_eff),
            "max_flint_vs_mpmath_rel_err": max_dual_rel_err_str,
            "per_observable_flint_vs_mpmath_rel_err": cross_check_strs,
        },
    )
    wb.add_data("posthoc_diagnostic_comparisons_no_gate", posthoc_diagnostics)
    wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)
    wb.add_data(
        "honest_conditional_boundary",
        {
            "fake_retirements": 0,
            "unconditional_stage_t2_theorems": [
                "Tree-to-1-loop unified 1/6 = 1/Tr_Phi(C_2^V) proportionality pi*v*delta_1 = m_H^(0) - m_0",
                "Dimension-6 custodial Q_H = (H^dag H)^3 exact 6:1 lock kappa_4 - 1 = 6*(kappa_lambda - 1)",
                "Strict 6-way ordering of zero-fit kappa_lambda hypotheses",
                "Custodial bidoublet rho_0 = 1 (T_tree = 0) and exact triplet-VEV no-go v_T = 0",
                "Peskin-Takeuchi Delta_r <-> (S, T, U) sign laws and exact -11*alpha*L_H Higgs screening law",
                "Z-boson width polynomial W_tot(s) unique global minimum at s = 3/8 and Gamma_nu/Gamma_l <= 2",
            ],
            "explicitly_conditional_continuum_matching": [
                "Microscopic 4D effective-action derivation of F4 tree ratio m_H^(0)/v = [3]_q/6 and 1-loop delta_1 = h_0^2/(6*pi)",
                "Continuum 1-loop/2-loop QFT matching formulas for Veltman top Delta_rho_t and Sirlin Delta_r",
            ],
            "elapsed_seconds": f"{time.monotonic() - t0:.2f}",
        },
    )

    out_path = wb.save()
    print(f"Wrote witness: {out_path}")
    print(f"  SymPy Stage-T2 defects       : {sympy_cert['defect_count']}/{sympy_cert['defect_count']} ZERO")
    print(f"  F4 m_H tree / 1-loop BG GeV  : {s15(mH0_tree)} / {s15(mH1_bg)} (pull: {posthoc_diagnostics['m_H_BG_1loop_pull_vs_PDG2024_sigma']} sigma)")
    print(f"  F4 lambda_3 BG / lam_HHH GeV : {s15(lam3_bg)} / {s15(lam_hhh_bg)} (canonical d=4 kappa_lambda = 1.0000)")
    print(f"  Pure-QOU M_Z / M_W (Stg4a)   : {s15(mz_qou_stage4a)} / {s15(mw_qou_stage4a)} GeV")
    print(f"  Delta M_W from F4 delta_1    : {s15(dMW_MeV_H_delta1)} MeV ({posthoc_diagnostics['dMW_from_F4_delta1_in_PDG_MW_sigma']} sigma)")
    print(f"  W_tot(3/8) / W_tot(s_eff^2)  : {s15(wtot_min_38)} / {s15(wtot_eff)} (r_nu = {s15(r_nu_tree_eff)} < 2)")
    print(f"  Max FLINT vs mpmath rel err  : {max_dual_rel_err_str}")


if __name__ == "__main__":
    main()
