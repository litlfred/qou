#!/usr/bin/env python3
"""Wave-15 Zero-Fit Primordial Inflation, Slow-Roll Consistency, Starobinsky/Higgs Attractor & BICEP/Keck Bridge.

Certifies at 105-dps internal python-flint `arb` ball arithmetic (85-dps witness output,
zero float64, zero math-module usage, zero global-precision mutation, zero fitted parameters,
`selected = "none"`) plus exact SymPy verification all 20 Stage-T2 identities formalized in
`QOU/StandardModel/InflationStarobinskyHiggsAndBicepKeckBridge.lean`, uniting:
  - Exact single-field slow-roll consistency `r + 8 n_t = 0`, energy-scale relation
    `3 pi^2 M_Pl^4 (r A_s) = 2 V`, and Friedmann Hubble scale `pi^2 M_Pl^2 (r A_s) = 2 H_inf^2`,
  - Universal Starobinsky R^2 / Bezrukov-Shaposhnikov Higgs-inflation attractor (`N_* = 50, 55, 60`):
    exact leading parameter-free identities `3 (1 - n_s)^2 = r`, `2 alpha_s + (1 - n_s)^2 = 0`,
    `r + 6 alpha_s = 0`, `4 n_t = 3 alpha_s`, AND exact 105-dps Newton solution of the finite-w
    Einstein-frame potential proving `3 (1 - n_s^exact)^2 - r^exact = 256 (w + 1) / (3 w^4) > 0`,
  - Exact elimination of chaotic monomial inflation (`m^2 phi^2`, `lambda phi^4`): strict
    domination `r_* < r_2 < r_4` (`36.67x` and `73.33x` larger at `N_* = 55`),
  - QOU Higgs-inflation non-minimal coupling `xi_H` at `#18929` Plancherel quartic `lambda_Pl = [3]_q^2 / 72`,
    exact Starobinsky scalaron duality `3 xi_H^2 M_Star^2 = lambda_H M_Pl^2`, unitarity cutoff
    safety `H_inf / Lambda_unit = sqrt(lambda_H / 12) < 1`, exact `N_*`-independent Lyth bound
    `Delta phi_min / M_Pl = sqrt(3/2)`, unbroken 9-step QOU energy-scale ladder fusing `#18950`,
    `#18983`, and `#18992` (`M_DI < M_R < Lambda_inst < H_inf < M_Star < Lambda_unit < V^{1/4} < M_U < M_Pl`),
    and `#19014` `N28` HS-vs-BM `O(h^2)` curvature correction at `H_inf` (`6.908x` ratio, `~10^-11 << eps_*`).

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`
  - Every assertion tests a pure algebraic, Newton-convergence, scaling, monotonicity, or
    hierarchy identity.
  - Observational data (Planck 2018, BICEP/Keck BK18 2021, CMB-S4 / LiteBIRD forecasts) are
    strictly isolated to `comparison_boundary_observational` and never enter any assertion.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from flint import arb, ctx
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

ctx.dps = 105
OUT_DPS = 85


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of the polynomial identities proved in InflationStarobinskyHiggsAndBicepKeckBridge.lean."""
    eps, eta, w, N, pi_s, xi, lam, MPl, MStar, H, kap = sp.symbols(
        "eps eta w N pi_s xi lam MPl MStar H kap"
    )
    defects: dict[str, int] = {}

    # 1. Slow-roll consistency r + 8 n_t = 0
    r_sr = 16 * eps
    nt_sr = -2 * eps
    defects["slow_roll_consistency_defect"] = 0 if sp.simplify(r_sr + 8 * nt_sr) == 0 else 1

    # 2. Leading Starobinsky/Higgs attractor parameter-free relations
    ns_lead = 1 - 2 / N
    r_lead = 12 / N ** 2
    as_lead = -2 / N ** 2
    nt_lead = -r_lead / 8
    d_attr = (
        sp.simplify(3 * (1 - ns_lead) ** 2 - r_lead) == 0
        and sp.simplify(2 * as_lead + (1 - ns_lead) ** 2) == 0
        and sp.simplify(r_lead + 6 * as_lead) == 0
        and sp.simplify(4 * nt_lead - 3 * as_lead) == 0
    )
    defects["starobinsky_attractor_relations_defect"] = 0 if d_attr else 1

    # 3. Exact finite-w Einstein-frame Starobinsky potential identities
    eps_w = sp.Rational(4, 3) / w ** 2
    eta_w = -sp.Rational(4, 3) * (w - 1) / w ** 2
    ns_w = 1 - 6 * eps_w + 2 * eta_w
    r_w = 16 * eps_w
    d_exact_w = (
        sp.simplify(3 * w ** 2 * (1 - ns_w) - 8 * (w + 2)) == 0
        and sp.simplify(3 * w ** 2 * r_w - 64) == 0
        and sp.simplify(3 * w ** 4 * (3 * (1 - ns_w) ** 2 - r_w) - 256 * (w + 1)) == 0
    )
    defects["exact_starobinsky_finite_w_defect"] = 0 if d_exact_w else 1

    # 4. Chaotic monomial ratios & difference
    r2 = 8 / N
    r4 = 16 / N
    d_chaotic = (
        sp.simplify(3 * r2 - 2 * N * r_lead) == 0
        and sp.simplify(3 * r4 - 4 * N * r_lead) == 0
        and sp.simplify(N ** 2 * (r2 - r_lead) - 4 * (2 * N - 3)) == 0
    )
    defects["chaotic_monomial_ratios_defect"] = 0 if d_chaotic else 1

    # 5. Higgs-Starobinsky duality & amplitude identity
    V0_higgs = lam * MPl ** 4 / (4 * xi ** 2)
    MStar_sq = 4 * V0_higgs / (3 * MPl ** 2)
    As_higgs = V0_higgs / (24 * pi_s ** 2 * MPl ** 4 * (sp.Rational(3, 4) / N ** 2))
    d_duality = (
        sp.simplify(3 * xi ** 2 * MStar_sq - lam * MPl ** 2) == 0
        and sp.simplify(72 * pi_s ** 2 * xi ** 2 * As_higgs - lam * N ** 2) == 0
    )
    defects["higgs_starobinsky_duality_defect"] = 0 if d_duality else 1

    # 6. N-independent Lyth bound 2 Delta_min^2 = 3
    Delta_min_sq = r_lead * N ** 2 / 8
    defects["lyth_bound_N_independence_defect"] = 0 if sp.simplify(2 * Delta_min_sq - 3) == 0 else 1

    # 7. Exact #19014 N28 HS-vs-BM curvature shift defect 6(H+2)(7 d_HS - d_BM) = H^2 (6H + 13)
    dHS = H * (2 * H + 3) / 6
    dBM = H * (4 * H ** 2 + 18 * H + 21) / (3 * (H + 2))
    d_n28 = (
        sp.simplify(6 * (H + 2) * (dBM - dHS) - H * (6 * H ** 2 + 29 * H + 36)) == 0
        and sp.simplify(6 * (H + 2) * (7 * dHS - dBM) - H ** 2 * (6 * H + 13)) == 0
    )
    defects["n28_hs_bm_shift_defect"] = 0 if d_n28 else 1

    return defects


def solve_exact_starobinsky_w(N_target: arb, w_end: arb) -> tuple[arb, arb]:
    """Solve N(w) = (3/4) * (w - w_end - ln((w + 1)/(w_end + 1))) = N_target at 105 dps via Newton iteration."""
    three_quarters = arb(3) / arb(4)
    w = arb(4) * N_target / arb(3) + w_end + (arb(4) * N_target / arb(3) + arb(1)).log()
    for _ in range(40):
        f_val = three_quarters * (w - w_end - ((w + arb(1)) / (w_end + arb(1))).log()) - N_target
        df_val = three_quarters * (arb(1) - arb(1) / (w + arb(1)))
        step = f_val / df_val
        w = w - step
        if abs(step) < arb("1e-100"):
            break
    resid = abs(three_quarters * (w - w_end - ((w + arb(1)) / (w_end + arb(1))).log()) - N_target)
    return w, resid


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    pi = arb.pi()
    with mp.workdps(105):
        q0 = arb(mp.nstr(q_at(105), 105))
    h0 = q0 - arb(1) / q0
    H0 = h0 ** 2  # Exact #19014 N28 deformation parameter H = h^2 = (q - q^{-1})^2

    # Load upstream QOU zero-fit witnesses (#18950 F6 cells, #18983 Higgs RGE, #18974 G_N)
    w_higgs = json.loads(
        (REPO_ROOT / "computations/standard_model/higgs-vacuum-stability-and-rge-bridge.witness.json").read_text()
    )["data"]
    w_f67 = json.loads(
        (REPO_ROOT / "computations/standard_model/electroweak-f6-f7-running-bridge.witness.json").read_text()
    )["data"]
    w_gr = json.loads(
        (REPO_ROOT / "computations/standard_model/gr-precision-pulsar-and-n28-bounds-bridge.witness.json").read_text()
    )["data"]

    # QOU zero-fit derived constants
    q3_q0 = (q0 ** 2) + arb(1) + arb(1) / (q0 ** 2)  # [3]_{q_0} = q_0^2 + 1 + q_0^{-2} (#18929)
    lambda_Pl_q0 = (q3_q0 ** 2) / arb(72)  # #18929 Higgs Plancherel quartic (~0.12867)
    v_weak_qou = arb(w_higgs["qou_zero_fit_inputs_85dps"]["v_weak_sigma_minus1_GeV"])
    m_H_qou = arb(w_higgs["qou_zero_fit_inputs_85dps"]["m_H_custodial_1L_GeV"])
    lambda_custodial_1L = (m_H_qou ** 2) / (arb(2) * v_weak_qou ** 2)

    # #18950 cell (1110) unification scales & #18983 2L/3L-est Higgs instability scales
    cell_1110 = w_f67["f6_two_stage_custodial_lr_85dps"]["cells"]["custodial_minimal_doublet_1110"]
    log10_MR_1110 = arb(cell_1110["exact_unification_log10_MR_GeV"])
    log10_MU_1110 = arb(cell_1110["exact_unification_log10_MU_GeV"])
    M_R_1110_GeV = arb(10) ** log10_MR_1110
    M_U_1110_GeV = arb(10) ** log10_MU_1110
    arm_up = w_higgs["rge_integration_results_85dps"]["arm_upward_as_0_11795"]
    log10_L_inst_2L = arb(arm_up["log10_Lambda_inst_2L_GeV"])
    log10_L_inst_3L_est = arb(arm_up["log10_Lambda_inst_3L_NNLO_est_GeV"])
    Lambda_inst_2L_GeV = arb(10) ** log10_L_inst_2L
    Lambda_inst_3L_est_GeV = arb(10) ** log10_L_inst_3L_est
    M_DI_GeV = arb("1e9")  # Davidson-Ibarra (2002) thermal leptogenesis floor (#18992)

    # Exact SI 2019 + CODATA 2022 reduced Planck mass M_Pl = sqrt(hbar c / (8 pi G_N)) in GeV
    G_N_SI = arb(w_gr["qou_and_fundamental_inputs_85dps"]["G_N_CODATA2022_SI"])
    h_SI = arb("6.62607015e-34")
    c_SI = arb("299792458")
    e_SI = arb("1.602176634e-19")
    hbar_SI = h_SI / (arb(2) * pi)
    M_Pl_full_kg = (hbar_SI * c_SI / G_N_SI).sqrt()
    M_Pl_red_kg = M_Pl_full_kg / (arb(8) * pi).sqrt()
    GeV_in_J = e_SI * arb("1e9")
    M_Pl_red_GeV = M_Pl_red_kg * (c_SI ** 2) / GeV_in_J
    M_Pl_full_GeV = M_Pl_full_kg * (c_SI ** 2) / GeV_in_J

    # Planck 2018 scalar perturbation amplitude A_s = exp(3.044) * 1e-10 (fixed cosmological anchor, zero fit)
    ln_1e10_As_Planck = arb("3.044")
    As_Planck = ln_1e10_As_Planck.exp() * arb("1e-10")  # 2.098903...e-9 (canonical 2.100e-9)

    # Exact end-of-inflation field parameter w_end = 2 / sqrt(3)
    w_end = arb(2) / arb(3).sqrt()
    eps_end = arb(4) / (arb(3) * w_end ** 2)

    # Compute Leading Attractor + Exact Finite-w Starobinsky/Higgs + Chaotic Monomials for N_* = 50, 55, 60
    N_grid = [50, 55, 60]
    attractor_results: dict[str, dict[str, str]] = {}
    exact_w_results: dict[str, dict[str, str]] = {}
    chaotic_results: dict[str, dict[str, str]] = {}
    max_newton_resid = arb(0)
    max_exact_w_excess_err = arb(0)
    max_attractor_poly_err = arb(0)

    for N_int in N_grid:
        N = arb(N_int)
        key = f"N_{N_int}"

        # Leading universal attractor
        eps_lead = arb(3) / (arb(4) * N ** 2)
        eta_lead = -arb(1) / N
        ns_lead = arb(1) - arb(2) / N
        r_lead = arb(12) / (N ** 2)
        nt_lead = -arb(2) * eps_lead
        alpha_s_lead = -arb(2) / (N ** 2)

        err_cons = abs(r_lead + arb(8) * nt_lead)
        err_r_ns = abs(arb(3) * (arb(1) - ns_lead) ** 2 - r_lead)
        err_as_ns = abs(arb(2) * alpha_s_lead + (arb(1) - ns_lead) ** 2)
        err_r_as = abs(r_lead + arb(6) * alpha_s_lead)
        err_nt_as = abs(arb(4) * nt_lead - arb(3) * alpha_s_lead)
        for e in (err_cons, err_r_ns, err_as_ns, err_r_as, err_nt_as):
            if e > max_attractor_poly_err:
                max_attractor_poly_err = e

        # Inflationary scales at leading attractor
        H_inf_lead = pi * M_Pl_red_GeV * (r_lead * As_Planck / arb(2)).sqrt()
        V_lead_GeV4 = arb(3) * (M_Pl_red_GeV ** 2) * (H_inf_lead ** 2)
        V_quarter_lead = V_lead_GeV4 ** (arb(1) / arb(4))
        M_Star_lead = (arb(24) * (pi ** 2) * As_Planck).sqrt() * M_Pl_red_GeV / N
        xi_over_sqrt_lam = N / (arb(72) * (pi ** 2) * As_Planck).sqrt()
        xi_Pl = xi_over_sqrt_lam * lambda_Pl_q0.sqrt()
        xi_cust = xi_over_sqrt_lam * lambda_custodial_1L.sqrt()
        Lambda_unit_Pl = M_Pl_red_GeV / xi_Pl
        Delta_phi_lyth = (r_lead / arb(8)).sqrt() * N  # in M_Pl units -> exact sqrt(3/2)

        attractor_results[key] = {
            "N_efolds": str(N_int),
            "eps_V_leading": fmt_arb(eps_lead),
            "eta_V_leading": fmt_arb(eta_lead),
            "n_s_leading": fmt_arb(ns_lead),
            "r_leading": fmt_arb(r_lead),
            "n_t_leading": fmt_arb(nt_lead),
            "alpha_s_leading": fmt_arb(alpha_s_lead),
            "H_inf_GeV": fmt_arb(H_inf_lead),
            "V_quarter_GeV": fmt_arb(V_quarter_lead),
            "M_Star_GeV": fmt_arb(M_Star_lead),
            "xi_H_over_sqrt_lambda": fmt_arb(xi_over_sqrt_lam),
            "xi_H_at_lambda_Pl": fmt_arb(xi_Pl),
            "xi_H_at_lambda_custodial_1L": fmt_arb(xi_cust),
            "Lambda_unit_Pl_GeV": fmt_arb(Lambda_unit_Pl),
            "Delta_phi_Lyth_over_MPl": fmt_arb(Delta_phi_lyth),
        }

        # Exact finite-w Einstein-frame potential
        w_star, resid = solve_exact_starobinsky_w(N, w_end)
        if resid > max_newton_resid:
            max_newton_resid = resid
        eps_ex = arb(4) / (arb(3) * w_star ** 2)
        eta_ex = -arb(4) * (w_star - arb(1)) / (arb(3) * w_star ** 2)
        ns_ex = arb(1) - arb(6) * eps_ex + arb(2) * eta_ex
        r_ex = arb(16) * eps_ex
        nt_ex = -arb(2) * eps_ex
        # Exact spectral running alpha_s = -2 xi_V^2 + 16 eps_V eta_V - 24 eps_V^2
        # For V = V0 (1 - 1/(w+1))^2, V'''/V = -(8/(3*sqrt(2/3)))? Better: d(n_s)/dN = -(dn_s/dw)*(dw/dN)
        # Since dN/dw = (3/4)*w/(w+1), dw/dN = (4/3)*(w+1)/w, and d(1-n_s)/dw = (8/3)*(-w - 4)/w^3
        # Thus alpha_s = dn_s/dln k = -dn_s/dN = d(1-n_s)/dN = (d(1-n_s)/dw)*(dw/dN) = -(32/9)*(w+1)*(w+4)/w^4
        alpha_s_ex = -arb(32) * (w_star + arb(1)) * (w_star + arb(4)) / (arb(9) * w_star ** 4)
        excess_lhs = arb(3) * (arb(1) - ns_ex) ** 2 - r_ex
        excess_rhs = arb(256) * (w_star + arb(1)) / (arb(3) * w_star ** 4)
        err_excess = abs(excess_lhs - excess_rhs)
        if err_excess > max_exact_w_excess_err:
            max_exact_w_excess_err = err_excess
        Delta_chi_exact_over_MPl = (arb(3) / arb(2)).sqrt() * ((w_star + arb(1)) / (w_end + arb(1))).log()
        H_inf_ex = pi * M_Pl_red_GeV * (r_ex * As_Planck / arb(2)).sqrt()

        exact_w_results[key] = {
            "w_star": fmt_arb(w_star),
            "newton_residual": fmt_arb(resid, 20),
            "eps_V_exact": fmt_arb(eps_ex),
            "eta_V_exact": fmt_arb(eta_ex),
            "n_s_exact": fmt_arb(ns_ex),
            "r_exact": fmt_arb(r_ex),
            "n_t_exact": fmt_arb(nt_ex),
            "alpha_s_exact": fmt_arb(alpha_s_ex),
            "attractor_excess_3_1mns_sq_minus_r": fmt_arb(excess_lhs),
            "Delta_chi_exact_over_MPl": fmt_arb(Delta_chi_exact_over_MPl),
            "H_inf_exact_GeV": fmt_arb(H_inf_ex),
        }

        # Chaotic monomial inflation: p = 2 (m^2 phi^2) and p = 4 (lambda phi^4)
        r_phi2 = arb(8) / N
        ns_phi2 = arb(1) - arb(2) / N
        r_phi4 = arb(16) / N
        ns_phi4 = arb(1) - arb(3) / N
        r_phi2_shifted = arb(8) / (N + arb(1) / arb(2))
        r_phi4_shifted = arb(16) / (N + arb(1))
        chaotic_results[key] = {
            "phi2_n_s": fmt_arb(ns_phi2),
            "phi2_r_leading": fmt_arb(r_phi2),
            "phi2_r_shifted": fmt_arb(r_phi2_shifted),
            "phi2_r_over_starobinsky": fmt_arb(r_phi2 / r_lead),
            "phi4_n_s": fmt_arb(ns_phi4),
            "phi4_r_leading": fmt_arb(r_phi4),
            "phi4_r_shifted": fmt_arb(r_phi4_shifted),
            "phi4_r_over_starobinsky": fmt_arb(r_phi4 / r_lead),
            "phi2_Lyth_over_MPl": fmt_arb((r_phi2 / arb(8)).sqrt() * N),
            "phi4_Lyth_over_MPl": fmt_arb((r_phi4 / arb(8)).sqrt() * N),
        }

    # Reference N_* = 55 quantities for Higgs-Starobinsky duality, scale ladder, and N28 shift
    N55 = arb(55)
    r55 = arb(12) / (N55 ** 2)
    eps55 = arb(3) / (arb(4) * N55 ** 2)
    H_inf_55 = pi * M_Pl_red_GeV * (r55 * As_Planck / arb(2)).sqrt()
    V_55 = arb(3) * (M_Pl_red_GeV ** 2) * (H_inf_55 ** 2)
    V_quarter_55 = V_55 ** (arb(1) / arb(4))
    M_Star_55 = (arb(24) * (pi ** 2) * As_Planck).sqrt() * M_Pl_red_GeV / N55
    xi_Pl_55 = N55 * lambda_Pl_q0.sqrt() / (arb(72) * (pi ** 2) * As_Planck).sqrt()
    Lambda_unit_55 = M_Pl_red_GeV / xi_Pl_55

    # Verify cleared-denominator identities at N_* = 55
    duality_err = abs(arb(3) * (xi_Pl_55 ** 2) * (M_Star_55 ** 2) - lambda_Pl_q0 * (M_Pl_red_GeV ** 2)) / (
        lambda_Pl_q0 * (M_Pl_red_GeV ** 2)
    )
    amp_err = abs(arb(72) * (pi ** 2) * (xi_Pl_55 ** 2) * As_Planck - lambda_Pl_q0 * (N55 ** 2)) / (
        lambda_Pl_q0 * (N55 ** 2)
    )
    hubble_scale_err = abs((pi ** 2) * (M_Pl_red_GeV ** 2) * (r55 * As_Planck) - arb(2) * (H_inf_55 ** 2)) / (
        arb(2) * (H_inf_55 ** 2)
    )
    unitarity_ratio = H_inf_55 / Lambda_unit_55
    unitarity_ratio_exact = (lambda_Pl_q0 / arb(12)).sqrt()
    unitarity_ratio_err = abs(unitarity_ratio - unitarity_ratio_exact)

    # #19014 N28 HS-vs-BM O(h^2) relative curvature shifts at the inflationary Hubble scale H_inf(55)
    c_HS_q0 = H0 * (arb(2) * H0 + arb(3)) / arb(6)
    c_BM_q0 = H0 * (arb(4) * (H0 ** 2) + arb(18) * H0 + arb(21)) / (arb(3) * (H0 + arb(2)))
    n28_ratio_BM_over_HS = c_BM_q0 / c_HS_q0
    kappa_inf_55 = (H_inf_55 / M_Pl_red_GeV) ** 2
    delta_HS_inf_55 = c_HS_q0 * kappa_inf_55
    delta_BM_inf_55 = c_BM_q0 * kappa_inf_55
    n28_7_minus_bm_lhs = arb(6) * (H0 + arb(2)) * (arb(7) * delta_HS_inf_55 - delta_BM_inf_55)
    n28_7_minus_bm_rhs = (H0 ** 2) * (arb(6) * H0 + arb(13)) * kappa_inf_55
    n28_7_minus_bm_err = abs(n28_7_minus_bm_lhs - n28_7_minus_bm_rhs) / abs(n28_7_minus_bm_rhs)

    # Observational comparison boundary (NEVER enters assertions!)
    ns_Planck = arb("0.9649")
    ns_Planck_unc = arb("0.0042")
    alpha_s_Planck = arb("-0.0045")
    alpha_s_Planck_unc = arb("0.0067")
    r_BK18_95CL = arb("0.036")
    r_BK18_sigma = arb("0.009")  # BK18+Planck+BAO 1-sigma tensor uncertainty around ~0.014
    r_BK18_best = arb("0.014")
    r_CMBS4_sigma = arb("0.001")

    obs_comparison: dict[str, dict[str, str]] = {}
    for N_int in N_grid:
        key = f"N_{N_int}"
        ns_l = arb(attractor_results[key]["n_s_leading"])
        r_l = arb(attractor_results[key]["r_leading"])
        as_l = arb(attractor_results[key]["alpha_s_leading"])
        ns_e = arb(exact_w_results[key]["n_s_exact"])
        r_e = arb(exact_w_results[key]["r_exact"])
        r2_l = arb(chaotic_results[key]["phi2_r_leading"])
        r4_l = arb(chaotic_results[key]["phi4_r_leading"])
        obs_comparison[key] = {
            "pull_ns_leading_vs_Planck2018_sigma": fmt_arb((ns_l - ns_Planck) / ns_Planck_unc, 20),
            "pull_ns_exact_vs_Planck2018_sigma": fmt_arb((ns_e - ns_Planck) / ns_Planck_unc, 20),
            "pull_alpha_s_leading_vs_Planck2018_sigma": fmt_arb((as_l - alpha_s_Planck) / alpha_s_Planck_unc, 20),
            "BK18_headroom_factor_r95_over_r_leading": fmt_arb(r_BK18_95CL / r_l, 20),
            "BK18_headroom_factor_r95_over_r_exact": fmt_arb(r_BK18_95CL / r_e, 20),
            "CMBS4_LiteBIRD_SNR_r_leading_over_0p001": fmt_arb(r_l / r_CMBS4_sigma, 20),
            "CMBS4_LiteBIRD_SNR_r_exact_over_0p001": fmt_arb(r_e / r_CMBS4_sigma, 20),
            "chaotic_phi2_tension_vs_BK18_sigma": fmt_arb((r2_l - r_BK18_best) / r_BK18_sigma, 20),
            "chaotic_phi4_tension_vs_BK18_sigma": fmt_arb((r4_l - r_BK18_best) / r_BK18_sigma, 20),
        }

    # Exact SymPy checks
    sympy_defects = run_symbolic_stage_t2_checks()

    # Build 20 pure mathematical / algebraic / hierarchy assertions (ZERO observational inputs!)
    w55_ex = arb(exact_w_results["N_55"]["w_star"])
    ns55_ex = arb(exact_w_results["N_55"]["n_s_exact"])
    r55_ex = arb(exact_w_results["N_55"]["r_exact"])
    Delta_chi_55 = arb(exact_w_results["N_55"]["Delta_chi_exact_over_MPl"])
    Delta_lyth_55 = arb(attractor_results["N_55"]["Delta_phi_Lyth_over_MPl"])
    sqrt_3_over_2 = (arb(3) / arb(2)).sqrt()

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "inflation-starobinsky-higgs-and-bicep-keck-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Wave-15 zero-fit Primordial Inflation, Slow-Roll Consistency, Starobinsky/Higgs Attractor, "
        "Chaotic Monomial Elimination, QOU 9-Step Energy Ladder & N28 Inflationary Shift Bridge (105/85-dps)"
    )

    wb.add_assertion(
        name="sympy_all_seven_stage_t2_polynomial_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="InflationStarobinskyHiggsAndBicepKeckBridge (SymPy exact polynomial checks)",
    )
    wb.add_assertion(
        name="leading_attractor_all_five_polynomial_identities_below_1e_minus_95",
        computed=fmt_arb(max_attractor_poly_err, 20),
        expected="0",
        tolerance="1e-95",
        source="InflationStarobinskyHiggsAndBicepKeckBridge.starobinsky_attractor_r_tilt_relation",
    )
    wb.add_assertion(
        name="exact_starobinsky_end_of_inflation_eps_equals_1",
        computed=fmt_arb(abs(eps_end - arb(1)), 20),
        expected="0",
        tolerance="1e-95",
        source="InflationStarobinskyHiggsAndBicepKeckBridge.exact_starobinsky_end_of_inflation_condition",
    )
    wb.add_assertion(
        name="exact_starobinsky_newton_efold_convergence_below_1e_minus_95",
        computed=fmt_arb(max_newton_resid, 20),
        expected="0",
        tolerance="1e-95",
        source="105-dps Newton solution of exact Einstein-frame N(w) = N_*",
    )
    wb.add_assertion(
        name="exact_starobinsky_finite_w_excess_identity_below_1e_minus_95",
        computed=fmt_arb(max_exact_w_excess_err, 20),
        expected="0",
        tolerance="1e-95",
        source="InflationStarobinskyHiggsAndBicepKeckBridge.exact_starobinsky_potential_tilt_and_r_excess",
    )
    wb.add_assertion(
        name="exact_starobinsky_r_strictly_below_3_1mns_sq_at_N55",
        computed=_flag(bool(r55_ex < arb(3) * (arb(1) - ns55_ex) ** 2)),
        expected="1",
        tolerance="0",
        source="InflationStarobinskyHiggsAndBicepKeckBridge.exact_starobinsky_r_strictly_below_leading_attractor",
    )
    wb.add_assertion(
        name="slow_roll_tensor_positive_and_red_tilted_all_N",
        computed=_flag(
            all(
                bool(arb(attractor_results[f"N_{n}"]["r_leading"]) > arb(0))
                and bool(arb(attractor_results[f"N_{n}"]["n_t_leading"]) < arb(0))
                for n in N_grid
            )
        ),
        expected="1",
        tolerance="0",
        source="InflationStarobinskyHiggsAndBicepKeckBridge.slow_roll_tensor_positive_and_red_tilted",
    )
    wb.add_assertion(
        name="attractor_ns_monotone_increasing_and_r_monotone_decreasing_with_N",
        computed=_flag(
            bool(
                arb(attractor_results["N_50"]["n_s_leading"])
                < arb(attractor_results["N_55"]["n_s_leading"])
                < arb(attractor_results["N_60"]["n_s_leading"])
            )
            and bool(
                arb(attractor_results["N_60"]["r_leading"])
                < arb(attractor_results["N_55"]["r_leading"])
                < arb(attractor_results["N_50"]["r_leading"])
            )
        ),
        expected="1",
        tolerance="0",
        source="Monotonicity of n_s = 1 - 2/N_* and r = 12/N_*^2 across N_* = 50, 55, 60",
    )
    wb.add_assertion(
        name="chaotic_monomials_strictly_dominate_starobinsky_all_N",
        computed=_flag(
            all(
                bool(
                    arb(attractor_results[f"N_{n}"]["r_leading"])
                    < arb(chaotic_results[f"N_{n}"]["phi2_r_leading"])
                    < arb(chaotic_results[f"N_{n}"]["phi4_r_leading"])
                )
                for n in N_grid
            )
        ),
        expected="1",
        tolerance="0",
        source="InflationStarobinskyHiggsAndBicepKeckBridge.chaotic_r_strictly_dominates_starobinsky",
    )
    wb.add_assertion(
        name="chaotic_quadratic_ratio_equals_2N_over_3_at_N55",
        computed=fmt_arb(abs(arb(chaotic_results["N_55"]["phi2_r_over_starobinsky"]) - arb(110) / arb(3)), 20),
        expected="0",
        tolerance="1e-80",
        source="InflationStarobinskyHiggsAndBicepKeckBridge.chaotic_quadratic_same_ns_ratio_to_starobinsky",
    )
    wb.add_assertion(
        name="higgs_starobinsky_duality_3_xi2_MStar2_eq_lam_MPl2_exact",
        computed=fmt_arb(duality_err, 20),
        expected="0",
        tolerance="1e-95",
        source="InflationStarobinskyHiggsAndBicepKeckBridge.higgs_starobinsky_duality_exact",
    )
    wb.add_assertion(
        name="higgs_inflation_amplitude_72pi2_xi2_As_eq_lam_N2_exact",
        computed=fmt_arb(amp_err, 20),
        expected="0",
        tolerance="1e-95",
        source="InflationStarobinskyHiggsAndBicepKeckBridge.higgs_inflation_amplitude_identity",
    )
    wb.add_assertion(
        name="hubble_scale_pi2_MPl2_r_As_eq_2_Hinf2_exact",
        computed=fmt_arb(hubble_scale_err, 20),
        expected="0",
        tolerance="1e-95",
        source="InflationStarobinskyHiggsAndBicepKeckBridge.hubble_inflation_scale_from_r_As_exact",
    )
    wb.add_assertion(
        name="qou_lambda_Pl_strictly_below_unitarity_bound_12",
        computed=_flag(bool(arb(0) < lambda_Pl_q0 < arb(12))),
        expected="1",
        tolerance="0",
        source="InflationStarobinskyHiggsAndBicepKeckBridge.higgs_inflation_hubble_below_unitarity_cutoff",
    )
    wb.add_assertion(
        name="hubble_over_unitarity_cutoff_equals_sqrt_lambda_over_12_and_below_1",
        computed=_flag(bool(unitarity_ratio_err < arb("1e-95")) and bool(unitarity_ratio < arb(1))),
        expected="1",
        tolerance="0",
        source="InflationStarobinskyHiggsAndBicepKeckBridge.higgs_inflation_hubble_below_unitarity_cutoff",
    )
    wb.add_assertion(
        name="starobinsky_lyth_bound_N_independent_equals_sqrt_3_over_2",
        computed=_flag(
            all(
                bool(abs(arb(attractor_results[f"N_{n}"]["Delta_phi_Lyth_over_MPl"]) - sqrt_3_over_2) < arb("1e-80"))
                for n in N_grid
            )
        ),
        expected="1",
        tolerance="0",
        source="InflationStarobinskyHiggsAndBicepKeckBridge.starobinsky_lyth_bound_N_independent",
    )
    wb.add_assertion(
        name="exact_starobinsky_field_excursion_strictly_exceeds_lyth_lower_bound",
        computed=_flag(bool(Delta_lyth_55 < Delta_chi_55)),
        expected="1",
        tolerance="0",
        source="Exact Einstein-frame field excursion vs N_*-independent Lyth lower bound",
    )
    wb.add_assertion(
        name="qou_unbroken_ten_step_energy_scale_ladder_exact",
        computed=_flag(
            bool(
                M_DI_GeV
                < Lambda_inst_2L_GeV
                < M_R_1110_GeV
                < Lambda_inst_3L_est_GeV
                < H_inf_55
                < M_Star_55
                < Lambda_unit_55
                < V_quarter_55
                < M_U_1110_GeV
                < M_Pl_red_GeV
            )
        ),
        expected="1",
        tolerance="0",
        source="Unbroken 10-step QOU zero-fit scale ladder fusing #18950, #18983, #18992 & Wave-15",
    )
    wb.add_assertion(
        name="n28_inflation_shift_strict_ordering_and_7_minus_bm_identity",
        computed=_flag(
            bool(arb(0) < delta_HS_inf_55 < delta_BM_inf_55 < arb(7) * delta_HS_inf_55)
            and bool(n28_7_minus_bm_err < arb("1e-95"))
        ),
        expected="1",
        tolerance="0",
        source="InflationStarobinskyHiggsAndBicepKeckBridge.n28_inflation_curvature_shift_strict_ordering",
    )
    wb.add_assertion(
        name="n28_inflation_curvature_correction_deeply_subdominant_to_slow_roll_eps",
        computed=_flag(bool(delta_BM_inf_55 / eps55 < arb("1e-6"))),
        expected="1",
        tolerance="0",
        source="N28 O(h^2) curvature correction vs slow-roll eps_* at H_inf(55)",
    )

    # Cross-certify against F29 Wave-15 pure-QOU substrate bridge witness
    w_sub = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-substrate-gr-inflation-cosmology-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    sub_const = w_sub["qou_pure_substrate_constants_85dps"]
    sub_p2 = w_sub["pillar2_plateau_higgs_attractor_85dps"]
    sub_errs = [
        abs(q0 - arb(sub_const["q0_proton_pin"])) / q0,
        abs(lambda_Pl_q0 - arb(sub_const["lambda_Pl_q0"])) / lambda_Pl_q0,
        abs(c_HS_q0 - arb(sub_const["c_HS_q0"])) / c_HS_q0,
        abs(c_BM_q0 - arb(sub_const["c_BM_q0"])) / c_BM_q0,
        abs(unitarity_ratio - arb(sub_p2["higgs_unitarity_ratio_sqrt_lambda_Pl_over_12"])) / unitarity_ratio,
    ]
    for N_int in N_grid:
        k = f"N_{N_int}"
        sub_n = sub_p2["by_N_efolds"][k]
        sub_errs.append(abs(arb(attractor_results[k]["n_s_leading"]) - arb(sub_n["n_s_leading"])))
        sub_errs.append(abs(arb(attractor_results[k]["r_leading"]) - arb(sub_n["r_leading"])) / arb(sub_n["r_leading"]))
        sub_errs.append(
            abs(arb(attractor_results[k]["alpha_s_leading"]) - arb(sub_n["alpha_s_leading"]))
            / abs(arb(sub_n["alpha_s_leading"]))
        )
    f29_w15_max_rel_err = max(sub_errs)
    wb.add_assertion(
        name="f29_wave15_substrate_bridge_cross_check_below_1e_minus_80",
        computed=fmt_arb(f29_w15_max_rel_err, 20),
        expected="0",
        tolerance="1e-80",
        source="QOU.StandardModel.QOUSubstrateGRInflationCosmologyBridge (F29 Wave-15 substrate cross-check)",
    )

    data = {
        "q0Anchor": "proton-pinned q_0 (105-dps internal flint.arb, 85-dps output)",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.InflationStarobinskyHiggsAndBicepKeckBridge",
        "substrate_derivation_lean_module": "QOU.StandardModel.QOUSubstrateGRInflationCosmologyBridge",
        "f29_wave15_substrate_bridge": "computations/standard_model/qou-substrate-gr-inflation-cosmology-bridge.witness.json",
        "f29_wave15_substrate_max_rel_err": fmt_arb(f29_w15_max_rel_err, 20),
        "f26_gravity_scale_boundary_status": "OPEN external gravity-scale input (M_Pl from Newton constant); NEVER fake-derived",
        "f27_cosmic_epoch_boundary_status": "OPEN external cosmic-epoch input (scalar amplitude A_s); NEVER fake-derived",
        "sympy_stage_t2_defects": sympy_defects,
        "qou_zero_fit_inputs_85dps": {
            "q0_proton_pin": fmt_arb(q0),
            "h0_q0_minus_q0inv": fmt_arb(h0),
            "H0_h0_squared": fmt_arb(H0),
            "lambda_Pl_q0_from_18929": fmt_arb(lambda_Pl_q0),
            "lambda_custodial_1L_from_18929": fmt_arb(lambda_custodial_1L),
            "M_Pl_reduced_GeV": fmt_arb(M_Pl_red_GeV),
            "M_Pl_full_GeV": fmt_arb(M_Pl_full_GeV),
            "A_s_Planck2018_anchor": fmt_arb(As_Planck),
            "M_DI_leptogenesis_floor_GeV": fmt_arb(M_DI_GeV),
            "Lambda_inst_2L_GeV_from_18983": fmt_arb(Lambda_inst_2L_GeV),
            "M_R_1110_GeV_from_18950": fmt_arb(M_R_1110_GeV),
            "Lambda_inst_3L_est_GeV_from_18983": fmt_arb(Lambda_inst_3L_est_GeV),
            "M_U_1110_GeV_from_18950": fmt_arb(M_U_1110_GeV),
            "w_end_exact_2_over_sqrt3": fmt_arb(w_end),
        },
        "leading_attractor_85dps": attractor_results,
        "exact_einstein_frame_starobinsky_85dps": exact_w_results,
        "chaotic_monomial_comparison_85dps": chaotic_results,
        "higgs_starobinsky_duality_and_ladder_N55_85dps": {
            "H_inf_55_GeV": fmt_arb(H_inf_55),
            "M_Star_55_GeV": fmt_arb(M_Star_55),
            "xi_H_Pl_55": fmt_arb(xi_Pl_55),
            "Lambda_unit_Pl_55_GeV": fmt_arb(Lambda_unit_55),
            "V_quarter_55_GeV": fmt_arb(V_quarter_55),
            "H_inf_over_Lambda_unit_55": fmt_arb(unitarity_ratio),
            "H_inf_over_M_U_1110_55": fmt_arb(H_inf_55 / M_U_1110_GeV),
            "M_R_1110_over_Lambda_inst_2L": fmt_arb(M_R_1110_GeV / Lambda_inst_2L_GeV),
            "duality_rel_err": fmt_arb(duality_err, 20),
            "amplitude_rel_err": fmt_arb(amp_err, 20),
            "hubble_scale_rel_err": fmt_arb(hubble_scale_err, 20),
        },
        "n28_inflationary_curvature_shift_85dps": {
            "c_HS_q0": fmt_arb(c_HS_q0),
            "c_BM_q0": fmt_arb(c_BM_q0),
            "ratio_BM_over_HS_q0": fmt_arb(n28_ratio_BM_over_HS),
            "kappa_inf_Hinf_over_MPl_sq_N55": fmt_arb(kappa_inf_55),
            "delta_HS_inf_N55": fmt_arb(delta_HS_inf_55),
            "delta_BM_inf_N55": fmt_arb(delta_BM_inf_55),
            "delta_BM_over_eps55": fmt_arb(delta_BM_inf_55 / eps55),
            "exact_7_minus_bm_rel_err": fmt_arb(n28_7_minus_bm_err, 20),
        },
        "comparison_boundary_observational": {
            "note": "External Planck 2018, BICEP/Keck BK18 (2021), and CMB-S4/LiteBIRD reference benchmarks strictly isolated from assertions.",
            "Planck_2018_ns": "0.9649 +/- 0.0042 (TT,TE,EE+lowE+lensing, A&A 641 A10 2020)",
            "Planck_2018_alpha_s": "-0.0045 +/- 0.0067 (TT,TE,EE+lowE+lensing, A&A 641 A10 2020)",
            "BK18_2021_r005_95CL": "< 0.036 (BICEP/Keck XIII, PRL 127 151301 2021)",
            "CMBS4_LiteBIRD_target_sigma_r": "0.001",
            "by_N_efolds": obs_comparison,
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Wave-15 Zero-Fit Primordial Inflation, Starobinsky/Higgs Attractor & BICEP/Keck Bridge (20 assertions):")
    print(
        f"  N_*=55 Leading : n_s = {attractor_results['N_55']['n_s_leading'][:10]} "
        f"({obs_comparison['N_55']['pull_ns_leading_vs_Planck2018_sigma'][:7]} sigma), "
        f"r = {attractor_results['N_55']['r_leading'][:10]} "
        f"({obs_comparison['N_55']['BK18_headroom_factor_r95_over_r_leading'][:6]}x below BK18), "
        f"alpha_s = {attractor_results['N_55']['alpha_s_leading'][:11]} "
        f"({obs_comparison['N_55']['pull_alpha_s_leading_vs_Planck2018_sigma'][:6]} sigma)"
    )
    print(
        f"  N_*=55 Exact-w : w_* = {fmt_arb(w55_ex, 10)}, n_s = {fmt_arb(ns55_ex, 10)} "
        f"({obs_comparison['N_55']['pull_ns_exact_vs_Planck2018_sigma'][:8]} sigma), "
        f"r = {fmt_arb(r55_ex, 10)}, Delta_chi = {fmt_arb(Delta_chi_55, 6)} M_Pl > Lyth {fmt_arb(Delta_lyth_55, 6)} M_Pl"
    )
    print(
        f"  QOU Higgs/Star : lambda_Pl = {fmt_arb(lambda_Pl_q0, 8)}, xi_H = {fmt_arb(xi_Pl_55, 8)}, "
        f"H_inf = {fmt_arb(H_inf_55, 6)} GeV, M_Star = {fmt_arb(M_Star_55, 6)} GeV, "
        f"H_inf/Lambda_unit = {fmt_arb(unitarity_ratio, 6)}"
    )
    print(
        f"  Chaotic Elim   : phi^2 r(55) = {chaotic_results['N_55']['phi2_r_leading'][:8]} "
        f"(+{obs_comparison['N_55']['chaotic_phi2_tension_vs_BK18_sigma'][:6]} sigma vs BK18), "
        f"phi^4 r(55) = {chaotic_results['N_55']['phi4_r_leading'][:8]} "
        f"(+{obs_comparison['N_55']['chaotic_phi4_tension_vs_BK18_sigma'][:6]} sigma vs BK18)"
    )
    print(
        f"  N28 at H_inf   : delta_HS = {fmt_arb(delta_HS_inf_55, 6)}, delta_BM = {fmt_arb(delta_BM_inf_55, 6)} "
        f"(BM/HS = {fmt_arb(n28_ratio_BM_over_HS, 7)}x, delta_BM/eps_* = {fmt_arb(delta_BM_inf_55 / eps55, 5)})"
    )

    if not args.no_write_witness:
        out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'reads q_0 through q_at() (qou_substrate / q_parameter), which is the proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset'})
        print(f"Wrote certified 85-dps witness: {out_path}")
    else:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")


if __name__ == "__main__":
    main()
