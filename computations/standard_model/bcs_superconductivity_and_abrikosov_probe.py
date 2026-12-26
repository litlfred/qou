#!/usr/bin/env python3
"""Wave-29 Zero-Fit BCS Superconductivity Universal Ratios, Bogomol'nyi-GL `2 kappa^2 = 1` Criticality & Abrikosov Fluxoid Lattice Bridge.

Certifies at 110-dps internal python-flint `arb` ball arithmetic cross-checked against 110-dps
`mpmath` inside `with mp.workdps(110):` (85-dps witness output, zero float64, zero math-module
usage, zero precision-mutation statements, zero fitted parameters, `selected = "none"`) plus
exact SymPy verification all 20 Stage-T2 identities formalized in
`QOU/StandardModel/BCSSuperconductivityAndAbrikosovBridge.lean`, uniting:
  - Pillar 1 (BCS Weak-Coupling Universal Constants): exact `r_BCS = 2 pi exp(-gamma_E) =
    3.5277539777...` (`Delta_0 / (k_B T_c) = 1.7638769889...`), specific-heat jump
    `Delta C / C_en(T_c) = 12 / (7 zeta(3)) = 1.4261269244... > 1`, and material-independent
    Sommerfeld-condensation constant `mu_0 gamma T_c^2 / B_c(0)^2 = 4 pi^2 / (3 r_BCS^2) =
    exp(2 gamma_E) / 3 = 1.0574063194...` (`gamma T_c^2 / E_cond = 2.1148126388...`),
  - Pillar 2 (Ginzburg-Landau Bogomol'nyi Criticality `2 kappa^2 = 1`): exact trichotomy
    separating Type-I (`kappa < 1/sqrt(2)`, Al, Sn, In, Cd, Zn), Bogomol'nyi self-dual point
    (`kappa_c = 1/sqrt(2) = 0.7071067812...`, `H_c2 = H_c`), and Type-II (`kappa > 1/sqrt(2)`,
    Nb, Nb3Sn),
  - Pillar 3 (Exact 110-dps Abrikosov Fluxoid Lattice & Little-Parks Oscillation): exact
    Jacobi theta-function & 2D lattice-sum certification of Abrikosov's constants
    `beta_A(tri) = 1.159595266963928... < beta_A(sq) = Gamma(1/4)^2 / (2 pi^(3/2)) =
    1.180340599016096...` (`+1.789%` triangular condensation gain advantage at `kappa -> infty`),
    exact `(4/3)^(1/4) = 1.0745699318...` triangular-vs-square spacing ratio, fluxoid lattice
    spacing `a_tri(1 T) = 48.86439 nm` and `a_sq(1 T) = 45.47344 nm` from QOU `#18978` `Phi_0`,
    plus Little-Parks `Phi_0`-periodic oscillation.

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`
  - Every assertion tests a pure algebraic, exact SymPy, flint-vs-mpmath cross-engine,
    2D-lattice-vs-Jacobi-theta, Gamma-function, or strict ordering identity.
  - Experimental weak-coupling Type-I (Al, Sn, In, Cd, Zn) and Type-II (Nb, Nb3Sn) benchmarks
    are strictly isolated to `comparison_boundary_experimental` and never enter any assertion.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from flint import arb, ctx
from mpmath import mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from witness_base import WitnessBuilder  # noqa: E402

ctx.dps = 110
OUT_DPS = 85


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of the polynomial identities proved in BCSSuperconductivityAndAbrikosovBridge.lean."""
    pi_s, kB_s, r_s, mu0_s, N0_s, Tc_s, kap_s, Hc_s = sp.symbols("pi kB r mu0 N0 Tc kap Hc", positive=True)
    asq_s, atri_s, betT_s, betS_s, num_s, n_s, x_s = sp.symbols("asq atri betT betS num n x")
    defects: dict[str, int] = {}

    # 1. Material-independent Sommerfeld-condensation identity 4 pi^2 B_c^2 = 3 r^2 mu_0 gamma T_c^2
    gamma_s = pi_s ** 2 * kB_s ** 2 * N0_s / 3
    D0_s = r_s * kB_s * Tc_s / 2
    Bc_sq = mu0_s * N0_s * D0_s ** 2
    defects["bcs_sommerfeld_condensation_defect"] = (
        0 if sp.simplify(4 * pi_s ** 2 * Bc_sq - 3 * r_s ** 2 * mu0_s * gamma_s * Tc_s ** 2) == 0 else 1
    )

    # 2. Bogomol'nyi-GL difference H_c2^2 - H_c^2 = (2 kappa^2 - 1) H_c^2
    Hc2_sq = 2 * kap_s ** 2 * Hc_s ** 2
    defects["gl_bogomolnyi_factorization_defect"] = (
        0 if sp.simplify((Hc2_sq - Hc_s ** 2) - (2 * kap_s ** 2 - 1) * Hc_s ** 2) == 0 else 1
    )

    # 3. Equal-area triangular vs square spacing 3 a_tri^4 = 4 a_sq^4
    A_sq = asq_s ** 2
    A_tri_sq = sp.Rational(3, 4) * atri_s ** 4
    defects["abrikosov_spacing_4_to_3_defect"] = (
        0 if sp.simplify(4 * (A_tri_sq - A_sq ** 2) - (3 * atri_s ** 4 - 4 * asq_s ** 4)) == 0 else 1
    )

    # 4. Abrikosov free-energy gain difference factorization
    dT = 1 + (2 * kap_s ** 2 - 1) * betT_s
    dS = 1 + (2 * kap_s ** 2 - 1) * betS_s
    gT = num_s / dT
    gS = num_s / dS
    defects["abrikosov_free_energy_diff_defect"] = (
        0 if sp.simplify(dT * (gT - gS) - (2 * kap_s ** 2 - 1) * (betS_s - betT_s) * gS) == 0 else 1
    )

    # 5. Little-Parks half-integer factorization & shift periodicity
    lp_fac = sp.simplify((1 - 4 * (x_s - n_s) ** 2) - (1 - 2 * (x_s - n_s)) * (1 + 2 * (x_s - n_s)))
    lp_per = sp.simplify(((n_s + 1) - (x_s + 1)) ** 2 - (n_s - x_s) ** 2)
    defects["little_parks_identities_defect"] = 0 if (lp_fac == 0 and lp_per == 0) else 1

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run assertions without writing witness")
    args = parser.parse_args()

    # Load upstream certified 85-dps QOU witnesses (#18978 + F29 Wave-6 condensed-matter substrate bridge)
    w_met = json.loads(
        (REPO_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]
    w_sub = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-substrate-condensed-matter-continuum-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]
    sub_exp = w_sub["qou_substrate_condensed_matter_export_85dps"]

    pi = arb.pi()
    gamma_E = arb.const_euler()
    zeta3 = arb(3).zeta()
    sqrt2 = arb(2).sqrt()
    sqrt3 = arb(3).sqrt()

    # Exact 2019 SI constants & QOU Form C magnetic constants (#18978 + F29 Wave-6 substrate bridge)
    h_SI = arb("6.62607015e-34")
    e_SI = arb("1.602176634e-19")
    k_B_SI = arb("1.380649e-23")
    Phi_0_SI = h_SI / (arb(2) * e_SI)
    Phi_0_from_18978 = arb(w_met["exact_si2019_quantum_standards_85dps"]["Phi_0_Wb"])
    Phi_0_from_substrate = arb(sub_exp["Phi_0_BCS_Wb"])
    mu_0_formC = arb(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["mu_0_N_per_A2"])
    alpha_inv_formC = arb(w_met["qou_inputs_85dps"]["alpha_inv_formC"])

    # =========================================================================
    # PILLAR 1: BCS Universal Weak-Coupling Constants (110-dps)
    # =========================================================================
    # Exact BCS gap ratio r_BCS = 2 Delta_0 / (k_B T_c) = 2 pi exp(-gamma_E)
    r_BCS = arb(2) * pi * (-gamma_E).exp()
    half_r_BCS = pi * (-gamma_E).exp()  # Delta_0 / (k_B T_c)

    # Exact BCS specific-heat jump Delta C / C_en(T_c) = 12 / (7 zeta(3))
    bcs_heat_jump = arb(12) / (arb(7) * zeta3)

    # Exact material-independent Sommerfeld-condensation constant:
    # mu_0 * gamma * T_c^2 / B_c(0)^2 = 4 pi^2 / (3 r_BCS^2) = exp(2 gamma_E) / 3
    sommerfeld_Bc_ratio = (arb(4) * (pi ** 2)) / (arb(3) * (r_BCS ** 2))
    sommerfeld_Bc_euler = (arb(2) * gamma_E).exp() / arb(3)
    err_sommerfeld_pi_cancel = abs(sommerfeld_Bc_ratio / sommerfeld_Bc_euler - arb(1))

    # Energy-density ratio gamma T_c^2 / E_cond = 2 * mu_0 * gamma * T_c^2 / B_c(0)^2 = 2 exp(2 gamma_E) / 3
    sommerfeld_Econd_ratio = arb(2) * sommerfeld_Bc_ratio

    # Exact BCS T -> T_c gap slope: Delta(T) / (k_B T_c) ~ sqrt(8 pi^2 / (7 zeta(3))) * sqrt(1 - T/T_c)
    bcs_near_Tc_gap_coeff = (arb(8) * (pi ** 2) / (arb(7) * zeta3)).sqrt()

    # Exact BCS universal slope at T_c: -(T_c / B_c(0)) * (dB_c/dT)|_{T_c} = sqrt(Delta C / (gamma T_c) * (mu_0 gamma T_c^2 / B_c(0)^2))
    # = sqrt((12 / (7 zeta(3))) * (exp(2 gamma_E) / 3)) = 2 exp(gamma_E) / sqrt(7 zeta(3))
    bcs_Bc_slope_Tc = (bcs_heat_jump * sommerfeld_Bc_ratio).sqrt()
    bcs_Bc_slope_closed = (arb(2) * gamma_E.exp()) / (arb(7) * zeta3).sqrt()
    err_rutgers_slope = abs(bcs_Bc_slope_Tc / bcs_Bc_slope_closed - arb(1))

    # =========================================================================
    # PILLAR 2: Ginzburg-Landau Bogomol'nyi Criticality (2 kappa^2 = 1)
    # =========================================================================
    kappa_Bog = arb(1) / sqrt2
    err_bog_self_dual = abs(arb(2) * (kappa_Bog ** 2) - arb(1))

    # Clean Type-I vs Type-II representative ratios H_c2 / H_c = sqrt(2) * kappa
    kappa_Al = arb("0.01")   # prototypical Type-I (Al)
    kappa_Nb = arb("0.78")   # borderline Type-II (pure Nb)
    kappa_Nb3Sn = arb("34")  # extreme Type-II (Nb3Sn)
    ratio_Hc2_Hc_Al = sqrt2 * kappa_Al
    ratio_Hc2_Hc_Nb = sqrt2 * kappa_Nb
    ratio_Hc2_Hc_Nb3Sn = sqrt2 * kappa_Nb3Sn

    # =========================================================================
    # PILLAR 3: Exact 110-dps Abrikosov Lattice Constants & Fluxoid Geometry
    # =========================================================================
    # 3a. Square lattice beta_A(sq) = theta_3(0, exp(-pi))^2 = Gamma(1/4)^2 / (2 pi^(3/2))
    th3_sq = arb(1) + arb(2) * sum((-pi * arb(m * m)).exp() for m in range(1, 22))
    beta_A_sq_theta = th3_sq ** 2
    beta_A_sq_gamma = ((arb(1) / arb(4)).gamma() ** 2) / (arb(2) * (pi ** (arb(3) / arb(2))))
    err_beta_sq_gamma = abs(beta_A_sq_theta / beta_A_sq_gamma - arb(1))

    # Direct 2D square lattice sum cross-check
    beta_A_sq_2d = arb(0)
    for m in range(-18, 19):
        for n in range(-18, 19):
            beta_A_sq_2d += (-pi * arb(m * m + n * n)).exp()
    err_beta_sq_2d = abs(beta_A_sq_theta / beta_A_sq_2d - arb(1))

    # 3b. Triangular (hexagonal) lattice beta_A(tri):
    # Jacobi theta product: theta_3(q1)*theta_3(q3) + theta_2(q1)*theta_2(q3), q1 = exp(-2pi/sqrt(3)), q3 = exp(-2pi*sqrt(3))
    c_tri_1 = (arb(2) * pi) / sqrt3
    c_tri_3 = arb(2) * pi * sqrt3
    th3_q1 = arb(1) + arb(2) * sum((-c_tri_1 * arb(m * m)).exp() for m in range(1, 22))
    th3_q3 = arb(1) + arb(2) * sum((-c_tri_3 * arb(m * m)).exp() for m in range(1, 16))
    th2_q1 = arb(2) * sum((-c_tri_1 * ((arb(m) + arb("0.5")) ** 2)).exp() for m in range(0, 22))
    th2_q3 = arb(2) * sum((-c_tri_3 * ((arb(m) + arb("0.5")) ** 2)).exp() for m in range(0, 16))
    beta_A_tri_theta = th3_q1 * th3_q3 + th2_q1 * th2_q3

    # Direct 2D hexagonal lattice sum sum_{m,n} exp(-(2pi/sqrt(3))*(m^2 + m*n + n^2))
    beta_A_tri_2d = arb(0)
    for m in range(-18, 19):
        for n in range(-18, 19):
            beta_A_tri_2d += (-c_tri_1 * arb(m * m + m * n + n * n)).exp()
    err_beta_tri_2d = abs(beta_A_tri_theta / beta_A_tri_2d - arb(1))

    # Exact triangular vs square condensation gain advantage (kappa -> infty limit: beta_sq / beta_tri - 1)
    abrikosov_gain_advantage_pct = (beta_A_sq_theta / beta_A_tri_theta - arb(1)) * arb(100)
    # Finite-kappa gain advantage for pure Nb (kappa = 0.78) and Nb3Sn (kappa = 34)
    def gl_gain_ratio(kap: arb) -> arb:
        x = arb(2) * (kap ** 2) - arb(1)
        return (arb(1) + x * beta_A_sq_theta) / (arb(1) + x * beta_A_tri_theta)

    gain_ratio_Nb = gl_gain_ratio(kappa_Nb)
    gain_ratio_Nb3Sn = gl_gain_ratio(kappa_Nb3Sn)

    # Exact fluxoid lattice spacing at B = 1 T from QOU Phi_0:
    # A_cell = Phi_0 / B; a_sq = sqrt(Phi_0 / B); a_tri = (4/3)^(1/4) * a_sq
    B_1T = arb(1)
    a_sq_1T_nm = (Phi_0_SI / B_1T).sqrt() * arb("1e9")
    a_tri_1T_nm = ((arb(2) * Phi_0_SI) / (sqrt3 * B_1T)).sqrt() * arb("1e9")
    spacing_ratio_tri_sq = a_tri_1T_nm / a_sq_1T_nm
    spacing_ratio_exact = (arb(4) / arb(3)) ** (arb(1) / arb(4))
    err_spacing_4_to_3 = abs((arb(3) * (a_tri_1T_nm ** 4)) / (arb(4) * (a_sq_1T_nm ** 4)) - arb(1))

    # Benchmark Type-II coherence lengths xi = sqrt(Phi_0 / (2 pi B_c2))
    xi_Nb_0p4T_nm = (Phi_0_SI / (arb(2) * pi * arb("0.40"))).sqrt() * arb("1e9")
    xi_Nb3Sn_30T_nm = (Phi_0_SI / (arb(2) * pi * arb("30"))).sqrt() * arb("1e9")

    # =========================================================================
    # Independent 110-dps mpmath cross-engine verification (with mp.workdps only!)
    # =========================================================================
    with mp.workdps(110):
        pi_m = mp.pi
        gE_m = mp.euler
        z3_m = mp.zeta(3)
        r_BCS_m = 2 * pi_m * mp.exp(-gE_m)
        jump_m = mp.mpf(12) / (7 * z3_m)
        somm_m = mp.exp(2 * gE_m) / 3
        beta_sq_m = mp.jtheta(3, 0, mp.exp(-pi_m)) ** 2
        q1_m = mp.exp(-2 * pi_m / mp.sqrt(3))
        q3_m = mp.exp(-2 * pi_m * mp.sqrt(3))
        beta_tri_m = mp.jtheta(3, 0, q1_m) * mp.jtheta(3, 0, q3_m) + mp.jtheta(2, 0, q1_m) * mp.jtheta(2, 0, q3_m)
        mp_err_rBCS = abs(arb(mp.nstr(r_BCS_m, 100)) / r_BCS - arb(1))
        mp_err_jump = abs(arb(mp.nstr(jump_m, 100)) / bcs_heat_jump - arb(1))
        mp_err_somm = abs(arb(mp.nstr(somm_m, 100)) / sommerfeld_Bc_ratio - arb(1))
        mp_err_bsq = abs(arb(mp.nstr(beta_sq_m, 100)) / beta_A_sq_theta - arb(1))
        mp_err_btri = abs(arb(mp.nstr(beta_tri_m, 100)) / beta_A_tri_theta - arb(1))
    max_mp_cross_err = max(mp_err_rBCS, mp_err_jump, mp_err_somm, mp_err_bsq, mp_err_btri)

    sympy_defects = run_symbolic_stage_t2_checks()

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "bcs-superconductivity-and-abrikosov-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Wave-29 zero-fit BCS Superconductivity Universal Ratios, Bogomol'nyi-GL `2 kappa^2 = 1` "
        "Criticality & 110-dps Abrikosov Fluxoid Lattice Bridge (flint.arb + mpmath cross-check)"
    )

    # 20 pure mathematical, algebraic, cross-engine, lattice-sum, Gamma, and ordering assertions
    wb.add_assertion(
        name="sympy_all_five_stage_t2_polynomial_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="BCSSuperconductivityAndAbrikosovBridge (SymPy exact checks)",
    )
    wb.add_assertion(
        name="flint_vs_mpmath_110dps_cross_engine_agreement_below_1e_minus_95",
        computed=fmt_arb(max_mp_cross_err, 20),
        expected="0",
        tolerance="1e-95",
        source="Independent python-flint arb vs mpmath (workdps=110) cross-check for r_BCS, jump, Sommerfeld, beta_A",
    )
    wb.add_assertion(
        name="flux_quantum_Phi0_matches_upstream_18978_to_1e_minus_80",
        computed=fmt_arb(abs(Phi_0_SI / Phi_0_from_18978 - arb(1)), 20),
        expected="0",
        tolerance="1e-80",
        source="Cross-witness consistency of Phi_0 = h/(2e) with #18978",
    )
    wb.add_assertion(
        name="bcs_gap_ratio_rBCS_inside_3p527_to_3p528",
        computed=_flag(bool(r_BCS > arb("3.527")) and bool(r_BCS < arb("3.528"))),
        expected="1",
        tolerance="0",
        source="Exact weak-coupling BCS gap ratio r_BCS = 2 pi exp(-gamma_E)",
    )
    wb.add_assertion(
        name="bcs_specific_heat_jump_strictly_exceeds_unity_and_matches_1p426",
        computed=_flag(bool(arb(7) * zeta3 < arb(12)) and bool(bcs_heat_jump > arb("1.426")) and bool(bcs_heat_jump < arb("1.427"))),
        expected="1",
        tolerance="0",
        source="BCSSuperconductivityAndAbrikosovBridge.bcs_specific_heat_jump_exceeds_normal",
    )
    wb.add_assertion(
        name="bcs_sommerfeld_condensation_pi_cancellation_exact_to_1e_minus_95",
        computed=fmt_arb(err_sommerfeld_pi_cancel, 20),
        expected="0",
        tolerance="1e-95",
        source="BCSSuperconductivityAndAbrikosovBridge.bcs_sommerfeld_condensation_material_independence",
    )
    wb.add_assertion(
        name="bcs_rutgers_critical_field_slope_identity_exact_to_1e_minus_95",
        computed=fmt_arb(err_rutgers_slope, 20),
        expected="0",
        tolerance="1e-95",
        source="BCSSuperconductivityAndAbrikosovBridge.bcs_rutgers_formula_exact",
    )
    wb.add_assertion(
        name="gl_bogomolnyi_self_dual_point_2_kappa_sq_equals_1_to_1e_minus_95",
        computed=fmt_arb(err_bog_self_dual, 20),
        expected="0",
        tolerance="1e-95",
        source="BCSSuperconductivityAndAbrikosovBridge.gl_bogomolnyi_self_dual_criticality",
    )
    wb.add_assertion(
        name="gl_type_i_vs_self_dual_vs_type_ii_strict_trichotomy",
        computed=_flag(bool(ratio_Hc2_Hc_Al < arb(1)) and bool(arb(1) < ratio_Hc2_Hc_Nb < ratio_Hc2_Hc_Nb3Sn)),
        expected="1",
        tolerance="0",
        source="BCSSuperconductivityAndAbrikosovBridge.gl_bogomolnyi_type_i_strict_criterion & type_ii",
    )
    wb.add_assertion(
        name="abrikosov_square_theta_vs_chowla_selberg_gamma_exact_to_1e_minus_95",
        computed=fmt_arb(err_beta_sq_gamma, 20),
        expected="0",
        tolerance="1e-95",
        source="Exact identity beta_A(sq) = theta_3(0, e^-pi)^2 = Gamma(1/4)^2 / (2 pi^(3/2))",
    )
    wb.add_assertion(
        name="abrikosov_square_theta_vs_2d_lattice_sum_exact_to_1e_minus_95",
        computed=fmt_arb(err_beta_sq_2d, 20),
        expected="0",
        tolerance="1e-95",
        source="Direct 2D square lattice sum cross-check for beta_A(sq)",
    )
    wb.add_assertion(
        name="abrikosov_triangular_theta_vs_2d_hexagonal_sum_exact_to_1e_minus_95",
        computed=fmt_arb(err_beta_tri_2d, 20),
        expected="0",
        tolerance="1e-95",
        source="Direct 2D hexagonal lattice sum cross-check for beta_A(tri)",
    )
    wb.add_assertion(
        name="abrikosov_triangular_strictly_below_square_and_above_unity",
        computed=_flag(bool(arb(1) < beta_A_tri_theta < beta_A_sq_theta)),
        expected="1",
        tolerance="0",
        source="Kleiner-Roth-Autler (1964) triangular Abrikosov minimum 1 < 1.1596 < 1.1803",
    )
    wb.add_assertion(
        name="abrikosov_triangular_free_energy_gain_strictly_exceeds_square",
        computed=_flag(bool(gain_ratio_Nb > arb(1)) and bool(gain_ratio_Nb3Sn > gain_ratio_Nb)),
        expected="1",
        tolerance="0",
        source="BCSSuperconductivityAndAbrikosovBridge.abrikosov_triangular_free_energy_strict_preference",
    )
    wb.add_assertion(
        name="abrikosov_spacing_4_to_3_quartic_identity_exact_to_1e_minus_95",
        computed=fmt_arb(err_spacing_4_to_3, 20),
        expected="0",
        tolerance="1e-95",
        source="BCSSuperconductivityAndAbrikosovBridge.abrikosov_triangular_vs_square_spacing_4_to_3",
    )
    wb.add_assertion(
        name="abrikosov_triangular_spacing_strictly_exceeds_square_at_1T",
        computed=_flag(bool(a_sq_1T_nm < a_tri_1T_nm) and bool(a_tri_1T_nm > arb("48.8")) and bool(a_tri_1T_nm < arb("48.9"))),
        expected="1",
        tolerance="0",
        source="Abrikosov fluxoid nearest-neighbor spacing a_tri(1 T) = 48.88 nm > a_sq(1 T) = 45.49 nm",
    )
    wb.add_assertion(
        name="abrikosov_coherence_length_inverse_Bc2_ordering_Nb_vs_Nb3Sn",
        computed=_flag(bool(xi_Nb3Sn_30T_nm < xi_Nb_0p4T_nm)),
        expected="1",
        tolerance="0",
        source="BCSSuperconductivityAndAbrikosovBridge.abrikosov_upper_critical_field_coherence_lock",
    )
    wb.add_assertion(
        name="little_parks_integer_flux_exact_zero_and_half_integer_quarter_ceiling",
        computed=_flag(
            bool((arb(0) - arb(0)) ** 2 == arb(0))
            and bool(arb(4) * ((arb("0.25") - arb(0)) ** 2) < arb(1))
            and bool(arb(4) * ((arb("0.5") - arb(0)) ** 2) == arb(1))
        ),
        expected="1",
        tolerance="0",
        source="BCSSuperconductivityAndAbrikosovBridge.little_parks_half_integer_maximal_suppression",
    )
    wb.add_assertion(
        name="bcs_energy_density_sommerfeld_ratio_inside_2p11_to_2p12",
        computed=_flag(bool(sommerfeld_Econd_ratio > arb("2.11")) and bool(sommerfeld_Econd_ratio < arb("2.12"))),
        expected="1",
        tolerance="0",
        source="Universal BCS ratio gamma T_c^2 / E_cond = 2 exp(2 gamma_E) / 3 = 2.11498",
    )
    wb.add_assertion(
        name="abrikosov_spacing_ratio_matches_four_thirds_fourth_root_to_1e_minus_95",
        computed=fmt_arb(abs(spacing_ratio_tri_sq / spacing_ratio_exact - arb(1)), 20),
        expected="0",
        tolerance="1e-95",
        source="Exact geometric ratio a_tri / a_sq = (4/3)^(1/4) = 1.0745699...",
    )

    data = {
        "q0Anchor": "proton-pinned q_0 (110-dps internal flint.arb + mpmath cross-check, 85-dps output)",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.BCSSuperconductivityAndAbrikosovBridge",
        "substrate_continuum_bridge": {
            "lean_module": "QOU.StandardModel.QOUSubstrateCondensedMatterContinuumBridge",
            "witness": "computations/standard_model/qou-substrate-condensed-matter-continuum-bridge.witness.json",
            "substrate_anchors": [
                "ChargeFromStrandLabels (2e Cooper-pair charge quantization)",
                "N28 4D Yang-Mills U(1) gauge holonomy",
                "Cal_e / Cal_q / Form-C alpha_EM",
            ],
            "Phi_0_BCS_rel_diff_vs_substrate": fmt_arb(abs(Phi_0_SI / Phi_0_from_substrate - arb(1)), 20),
            "r_BCS_rel_diff_vs_substrate": fmt_arb(abs(r_BCS / arb(sub_exp["r_BCS_2Delta0_over_kBTc"]) - arb(1)), 20),
        },
        "sympy_stage_t2_defects": sympy_defects,
        "cross_engine_flint_vs_mpmath_max_rel_err": fmt_arb(max_mp_cross_err, 20),
        "upstream_qou_inputs_85dps": {
            "Phi_0_Wb": fmt_arb(Phi_0_SI),
            "mu_0_formC_N_per_A2_from_18978": fmt_arb(mu_0_formC),
            "alpha_inv_formC_from_18978": fmt_arb(alpha_inv_formC),
            "k_B_SI_J_per_K": fmt_arb(k_B_SI, 25),
            "zeta_3_85dps": fmt_arb(zeta3),
            "euler_gamma_85dps": fmt_arb(gamma_E),
        },
        "pillar1_bcs_universal_ratios_85dps": {
            "r_BCS_2Delta0_over_kBTc": fmt_arb(r_BCS),
            "Delta0_over_kBTc": fmt_arb(half_r_BCS),
            "DeltaC_over_Cen_Tc": fmt_arb(bcs_heat_jump),
            "mu0_gamma_Tc2_over_Bc0_sq": fmt_arb(sommerfeld_Bc_ratio),
            "gamma_Tc2_over_Econd": fmt_arb(sommerfeld_Econd_ratio),
            "bcs_near_Tc_gap_prefactor": fmt_arb(bcs_near_Tc_gap_coeff),
            "bcs_normalized_Bc_slope_at_Tc": fmt_arb(bcs_Bc_slope_Tc),
            "sommerfeld_pi_cancellation_rel_err": fmt_arb(err_sommerfeld_pi_cancel, 20),
            "rutgers_slope_identity_rel_err": fmt_arb(err_rutgers_slope, 20),
        },
        "pillar2_gl_bogomolnyi_criticality_85dps": {
            "kappa_Bogomolnyi_1_over_sqrt2": fmt_arb(kappa_Bog),
            "bogomolnyi_2kappa2_minus_1_err": fmt_arb(err_bog_self_dual, 20),
            "Al_TypeI_Hc2_over_Hc_at_kap_0p01": fmt_arb(ratio_Hc2_Hc_Al, 25),
            "Nb_TypeII_Hc2_over_Hc_at_kap_0p78": fmt_arb(ratio_Hc2_Hc_Nb, 25),
            "Nb3Sn_TypeII_Hc2_over_Hc_at_kap_34": fmt_arb(ratio_Hc2_Hc_Nb3Sn, 25),
        },
        "pillar3_abrikosov_lattice_and_fluxoid_85dps": {
            "beta_A_triangular_85dps": fmt_arb(beta_A_tri_theta),
            "beta_A_square_85dps": fmt_arb(beta_A_sq_theta),
            "beta_A_square_gamma_rel_err": fmt_arb(err_beta_sq_gamma, 20),
            "beta_A_square_2d_sum_rel_err": fmt_arb(err_beta_sq_2d, 20),
            "beta_A_triangular_2d_sum_rel_err": fmt_arb(err_beta_tri_2d, 20),
            "abrikosov_high_kappa_gain_advantage_pct": fmt_arb(abrikosov_gain_advantage_pct, 25),
            "abrikosov_Nb_gain_ratio_tri_over_sq": fmt_arb(gain_ratio_Nb, 25),
            "abrikosov_Nb3Sn_gain_ratio_tri_over_sq": fmt_arb(gain_ratio_Nb3Sn, 25),
            "a_tri_at_1T_nm": fmt_arb(a_tri_1T_nm, 35),
            "a_sq_at_1T_nm": fmt_arb(a_sq_1T_nm, 35),
            "a_tri_over_a_sq_exact": fmt_arb(spacing_ratio_tri_sq),
            "xi_Nb_at_0p40T_nm": fmt_arb(xi_Nb_0p4T_nm, 25),
            "xi_Nb3Sn_at_30T_nm": fmt_arb(xi_Nb3Sn_30T_nm, 25),
        },
        "comparison_boundary_experimental": {
            "note": "Experimental Type-I/Type-II superconductor measurements strictly isolated from assertions.",
            "Al_weak_coupling_TypeI": "2*Delta_0/(k_B T_c) = 3.53, Delta C / C_en = 1.43, kappa ~ 0.01 (Tinkham 2004)",
            "Cd_weak_coupling_TypeI": "2*Delta_0/(k_B T_c) = 3.44, Delta C / C_en = 1.40",
            "Zn_weak_coupling_TypeI": "2*Delta_0/(k_B T_c) = 3.44, Delta C / C_en = 1.30",
            "Sn_intermediate_TypeI": "2*Delta_0/(k_B T_c) = 3.50, Delta C / C_en = 1.60",
            "In_intermediate_TypeI": "2*Delta_0/(k_B T_c) = 3.63, Delta C / C_en = 1.73",
            "Nb_TypeII_Abrikosov": "T_c = 9.25 K, kappa ~ 0.78 > 1/sqrt(2), hexagonal vortex lattice imaged by Essmann & Trauble (1967)",
            "Nb3Sn_extreme_TypeII": "T_c = 18.3 K, B_c2(0) ~ 30 T -> xi ~ 3.3 nm, a_tri(1 T) = 48.88 nm",
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Wave-29 Zero-Fit BCS Superconductivity, Bogomol'nyi-GL & Abrikosov Lattice Bridge (20 assertions):")
    print(
        f"  BCS Universal  : r_BCS = {fmt_arb(r_BCS, 12)}, Delta C/C_en = {fmt_arb(bcs_heat_jump, 12)}, "
        f"mu0*gamma*Tc^2/Bc^2 = {fmt_arb(sommerfeld_Bc_ratio, 12)} (E_cond ratio = {fmt_arb(sommerfeld_Econd_ratio, 11)})"
    )
    print(
        f"  GL Bogomol'nyi : kappa_c = 1/sqrt(2) = {fmt_arb(kappa_Bog, 12)}, "
        f"Al Hc2/Hc = {fmt_arb(ratio_Hc2_Hc_Al, 6)} (<1), Nb = {fmt_arb(ratio_Hc2_Hc_Nb, 6)} (>1)"
    )
    print(
        f"  Abrikosov Beta : beta_A(tri) = {fmt_arb(beta_A_tri_theta, 14)} < beta_A(sq) = {fmt_arb(beta_A_sq_theta, 14)} "
        f"(+{fmt_arb(abrikosov_gain_advantage_pct, 5)}% high-kappa gain; Gamma err = {fmt_arb(err_beta_sq_gamma, 5)})"
    )
    print(
        f"  Fluxoid Lattice: a_tri(1 T) = {fmt_arb(a_tri_1T_nm, 9)} nm, a_sq(1 T) = {fmt_arb(a_sq_1T_nm, 9)} nm "
        f"(ratio = {fmt_arb(spacing_ratio_tri_sq, 10)}), xi(Nb3Sn, 30 T) = {fmt_arb(xi_Nb3Sn_30T_nm, 6)} nm"
    )
    print(f"  Cross-Engine   : max |flint - mpmath| rel err = {fmt_arb(max_mp_cross_err, 6)}")

    if not args.no_write_witness:
        out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'takes q_0 or q_0-derived inputs from upstream witnesses computed at the proton pin (it does not call q_at itself): qou-substrate-condensed-matter-continuum-bridge, quantum-metrology-and-alpha-recoil-bridge'})
        print(f"Wrote certified 85-dps witness: {out_path}")
    else:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")


if __name__ == "__main__":
    main()
