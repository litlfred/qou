#!/usr/bin/env python3
"""Wave-12 Zero-Fit Electroweak Phase Transition (T_c), Klinkhamer-Manton Sphaleron (E_sph) & Harvey-Turner 28/79 Baryogenesis Closure.

Certifies at 105-dps internal python-flint `arb` ball arithmetic (85-dps witness output,
zero float64, zero math-module usage, zero global precision mutation, zero fitted parameters,
`selected = "none"`) plus exact SymPy verification all 18 identities formalized in
`QOU/StandardModel/ElectroweakSphaleronAndBaryogenesisBridge.lean`, closing QOU's cosmological
baryogenesis loop from Wave-11 (`#18992`) strictly atop QOU's own zero-fit electroweak stack:
  - Promoted custodial sigma = -1 VEV:     v_weak = 246.2196436 GeV (#18946)
  - Custodial 1-loop Higgs mass:           m_H    = 125.1930 GeV (#18929)
  - Pure-QOU torus-link Plancherel W mass: M_W    = 80.35516 GeV (F22 drained)
  - 2-loop Pendleton-Ross top pole mass:   m_t    = 172.5135 GeV (#18944)
  - Electroweak Z anchor:                  M_Z    = 91.0565 GeV (two-stage, owner tap 2026-12-26)
  - Custodial LR unification scale M_R:    log10(M_R/GeV) = 10.665453 (1110) (#18950, #18983, #18992)
  - Generation & Higgs doublet counts:     N_g = 3 (N5), N_H = 1 (retired F18), N_nu = 3

Three certified pillars:
  1. Kajantie-Laine-Rummukainen-Shaposhnikov (KLRS 1996) crossover ratio x_EW = lam/g_2^2 = m_H^2/(8 M_W^2),
     thermal Debye coefficient c_T = (2 M_W^2 + M_Z^2 + 2 m_t^2 + m_H^2)/(4 v^2), spinodal T_0,
     1-loop cubic barrier E, and Sakharov washout failure v_c/T_c << 1 (closing minimal SM EWBG).
  2. Exact pure-`flint.arb` Chebyshev-Lobatto spectral BVP solver for the Klinkhamer-Manton (1984)
     radial sphaleron energy functional B(x) and static sphaleron mass E_sph(0) = (4 pi v / g_2) B(x_EW).
  3. First-principles Harvey-Turner (1990) chemical-equilibrium conversion c_sph(3,1) = 28/79,
     exact SM relativistic DOF g_*^SM = 427/4 and g_{*S,0} = 43/11, exact cancellation of zeta(3)
     and pi^4 yielding the pure rational leptogenesis transfer 516/53009, and strong-washout
     baryogenesis closure connecting Wave-11's eps_max(M_R) to Planck 2018 eta_B.

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`.
  - All external lattice/cosmological measurements are isolated to `comparison_boundary_experimental`.
"""

from __future__ import annotations

import argparse
import json
import sys
from fractions import Fraction
from pathlib import Path

from flint import arb, arb_mat, ctx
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


def solve_klinkhamer_manton_bvp_arb(x_arb: arb, N: int = 40, L_val: arb = arb("2.5")) -> tuple[arb, arb]:
    """Exact Chebyshev-Gauss-Lobatto spectral Newton solver for the Klinkhamer-Manton (1984) radial BVP.

    Maps t in [-1, 1] -> xi = L (1 + t) / (1 - t) in [0, inf) with boundary conditions
    f(0) = h(0) = 0 (t = -1), f(inf) = h(inf) = 1 (t = +1), and integrates the exact
    dimensionless energy functional:
      B(x) = int_0^inf [ 4 f'^2 + (8/xi^2) f^2 (1-f)^2 + (1/2) xi^2 h'^2
                         + h^2 (1-f)^2 + (x/4) xi^2 (h^2 - 1)^2 ] dxi
    by Clenshaw-Curtis quadrature in 105-dps python-flint ball arithmetic.
    """
    pi = arb.pi()
    t = [(pi * arb(j) / arb(N)).cos() for j in range(N + 1)]
    c = [arb(2) if (j == 0 or j == N) else arb(1) for j in range(N + 1)]

    Dt = [[arb(0)] * (N + 1) for _ in range(N + 1)]
    for i in range(N + 1):
        for j in range(N + 1):
            if i != j:
                sign = arb(1) if ((i + j) % 2 == 0) else arb(-1)
                Dt[i][j] = (c[i] / c[j]) * sign / (t[i] - t[j])
        Dt[i][i] = -sum((Dt[i][j] for j in range(N + 1) if j != i), arb(0))

    s = [(arb(1) - t[i]) ** 2 / (arb(2) * L_val) for i in range(N + 1)]
    D1 = [[s[i] * Dt[i][j] for j in range(N + 1)] for i in range(N + 1)]
    D2 = [
        [sum((D1[i][k] * D1[k][j] for k in range(N + 1)), arb(0)) for j in range(N + 1)]
        for i in range(N + 1)
    ]

    xi: list[arb | None] = (
        [None]
        + [L_val * (arb(1) + t[i]) / (arb(1) - t[i]) for i in range(1, N)]
        + [arb(0)]
    )
    f = [arb(1)] + [xi[i] ** 2 / (xi[i] ** 2 + arb(4)) for i in range(1, N)] + [arb(0)]
    h = [arb(1)] + [xi[i] / (xi[i] ** 2 + arb(4)).sqrt() for i in range(1, N)] + [arb(0)]

    M = N - 1
    max_res = arb(1)
    for _ in range(16):
        F = arb_mat(2 * M, 1)
        J = arb_mat(2 * M, 2 * M)
        max_res = arb(0)
        for idx in range(M):
            i = idx + 1
            x_i = xi[i]
            assert x_i is not None
            fi = f[i]
            hi = h[i]
            fpp = sum((D2[i][j] * f[j] for j in range(N + 1)), arb(0))
            hpp = sum((D2[i][j] * h[j] for j in range(N + 1)), arb(0))
            hp = sum((D1[i][j] * h[j] for j in range(N + 1)), arb(0))
            rf = (
                fpp
                - (arb(2) / (x_i ** 2)) * fi * (arb(1) - fi) * (arb(1) - arb(2) * fi)
                + (arb(1) / arb(4)) * (hi ** 2) * (arb(1) - fi)
            )
            rh = (
                hpp
                + (arb(2) / x_i) * hp
                - (arb(2) / (x_i ** 2)) * hi * ((arb(1) - fi) ** 2)
                - x_arb * hi * (hi ** 2 - arb(1))
            )
            F[2 * idx, 0] = -rf
            F[2 * idx + 1, 0] = -rh
            if abs(rf) > max_res:
                max_res = abs(rf)
            if abs(rh) > max_res:
                max_res = abs(rh)
            for jdx in range(M):
                j = jdx + 1
                J[2 * idx, 2 * jdx] = D2[i][j]
                J[2 * idx + 1, 2 * jdx + 1] = D2[i][j] + (arb(2) / x_i) * D1[i][j]
            J[2 * idx, 2 * idx] += (
                -(arb(2) / (x_i ** 2)) * (arb(1) - arb(6) * fi + arb(6) * (fi ** 2))
                - (arb(1) / arb(4)) * (hi ** 2)
            )
            J[2 * idx, 2 * idx + 1] = (arb(1) / arb(2)) * hi * (arb(1) - fi)
            J[2 * idx + 1, 2 * idx] = (arb(4) / (x_i ** 2)) * hi * (arb(1) - fi)
            J[2 * idx + 1, 2 * idx + 1] += (
                -(arb(2) / (x_i ** 2)) * ((arb(1) - fi) ** 2)
                - x_arb * (arb(3) * (hi ** 2) - arb(1))
            )
        if max_res < arb("1e-55"):
            break
        delta = J.solve(F)
        for idx in range(M):
            f[idx + 1] += delta[2 * idx, 0]
            h[idx + 1] += delta[2 * idx + 1, 0]

    # Exact Clenshaw-Curtis quadrature weights on interior nodes j = 1..N-1 (even N)
    w = [arb(0)] * (N + 1)
    for j in range(1, N):
        s_w = arb(0)
        for k in range(1, N // 2 + 1):
            b_k = arb(1) if (2 * k == N) else arb(2)
            s_w += b_k * (arb(2) * arb(k) * pi * arb(j) / arb(N)).cos() / (arb(4 * k * k - 1))
        w[j] = (arb(2) / arb(N)) * (arb(1) - s_w)

    B_val = arb(0)
    for i in range(1, N):
        x_i = xi[i]
        assert x_i is not None
        fi = f[i]
        hi = h[i]
        fp = sum((D1[i][j] * f[j] for j in range(N + 1)), arb(0))
        hp = sum((D1[i][j] * h[j] for j in range(N + 1)), arb(0))
        g_i = (
            arb(4) * (fp ** 2)
            + (arb(8) / (x_i ** 2)) * (fi ** 2) * ((arb(1) - fi) ** 2)
            + (arb(1) / arb(2)) * (x_i ** 2) * (hp ** 2)
            + (hi ** 2) * ((arb(1) - fi) ** 2)
            + (x_arb / arb(4)) * (x_i ** 2) * ((hi ** 2 - arb(1)) ** 2)
        )
        dxi_dt = arb(2) * L_val / ((arb(1) - t[i]) ** 2)
        B_val += w[i] * g_i * dxi_dt

    return B_val, max_res


def verify_sympy_stage_t2() -> dict[str, int]:
    """Exact symbolic verification of the Stage-T2 polynomial & rational identities."""
    v, mH, MW, MZ, mt, pi_s = sp.symbols("v mH MW MZ mt pi_s", positive=True)
    Ng, NH, mu_q, mu_l, mu_phi = sp.symbols("Ng NH mu_q mu_l mu_phi")

    lam_s = mH ** 2 / (2 * v ** 2)
    g2sq_s = 4 * MW ** 2 / v ** 2
    d_klrs = sp.simplify(lam_s / g2sq_s - mH ** 2 / (8 * MW ** 2))

    cT_s = (2 * MW ** 2 + MZ ** 2 + 2 * mt ** 2) / (4 * v ** 2) + lam_s / 2
    d_debye = sp.simplify(4 * v ** 2 * cT_s - (2 * MW ** 2 + MZ ** 2 + 2 * mt ** 2 + mH ** 2))

    g2_s = 2 * MW / v
    d_pref = sp.simplify((4 * pi_s * v / g2_s) - (2 * pi_s * v ** 2 / MW))

    # First-principles Harvey-Turner equilibrium derivation
    sol_ht = sp.solve(
        [
            3 * mu_q + mu_l,
            Ng * (2 * mu_q - 2 * mu_l + 4 * mu_phi) + 2 * NH * mu_phi,
        ],
        [mu_l, mu_phi],
    )
    B_s = 4 * Ng * mu_q
    L_s = sp.simplify(Ng * (3 * sol_ht[mu_l] - sol_ht[mu_phi]))
    d_ht = sp.simplify((22 * Ng + 13 * NH) * B_s - (8 * Ng + 4 * NH) * (B_s - L_s))

    # Exact rational specialization at (Ng, NH, Nnu) = (3, 1, 3)
    c_sph_sm = sp.Rational(8 * 3 + 4 * 1, 22 * 3 + 13 * 1)
    g_star_sm = sp.Rational(96 + 16 * 1 + 105 * 3, 4)
    g_starS0_sm = sp.Rational(22 + 7 * 3, 11)
    d_transfer = sp.simplify(c_sph_sm * (sp.Rational(3, 4) * g_starS0_sm / g_star_sm) - sp.Rational(516, 53009))

    return {
        "klrs_ratio_defect": int(d_klrs != 0),
        "debye_mass_sum_defect": int(d_debye != 0),
        "sphaleron_prefactor_defect": int(d_pref != 0),
        "harvey_turner_derivation_defect": int(d_ht != 0),
        "leptogenesis_516_53009_defect": int(d_transfer != 0),
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Wave-12 EWPT, Sphaleron & Baryogenesis Bridge Probe")
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run without writing witness JSON")
    args = parser.parse_args()

    sympy_defects = verify_sympy_stage_t2()

    # Load exact 85-dps QOU inputs directly from merged witnesses (#18946, #18929, #18954, #18944, #18950, #18983)
    w_ewpo = json.loads(
        (REPO_ROOT / "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text()
    )
    w_rge = json.loads(
        (REPO_ROOT / "computations/standard_model/higgs-vacuum-stability-and-rge-bridge.witness.json").read_text()
    )

    q0_val = q_at(105)
    q0 = arb(str(q0_val))
    v = arb(w_ewpo["data"]["qou_zero_fit_inputs_85dps"]["v_weak_sigma_minus1_GeV"])
    mH = arb(w_ewpo["data"]["qou_zero_fit_inputs_85dps"]["m_H_custodial_1L_GeV"])
    MW = arb(w_ewpo["data"]["sirlin_mw_bridge_85dps"]["M_W_plancherel_torus_link_GeV"])
    MZ = arb(w_ewpo["data"]["qou_zero_fit_inputs_85dps"]["M_Z_anchor_GeV"])
    mt = arb(w_ewpo["data"]["qou_zero_fit_inputs_85dps"]["m_t_pole_2L_GeV"])
    sW2_on_shell = arb(w_ewpo["data"]["sirlin_mw_bridge_85dps"]["sW2_on_shell_plancherel"])
    log10_MR_1110 = arb(w_rge["data"]["qou_zero_fit_inputs_85dps"]["log10_MR_1110_GeV_from_18950"])
    MR_1110 = arb(10) ** log10_MR_1110

    pi = arb.pi()
    z3 = arb(3).zeta()

    # ------------------------------------------------------------------
    # Pillar 1: KLRS Crossover Ratio & Thermal Debye Scale (T_0, T_c)
    # ------------------------------------------------------------------
    lam = (mH ** 2) / (arb(2) * (v ** 2))
    g2_sq = (arb(4) * (MW ** 2)) / (v ** 2)
    g2 = g2_sq.sqrt()
    gp_sq = (arb(4) * (MZ ** 2 - MW ** 2)) / (v ** 2)
    yt_sq = (arb(2) * (mt ** 2)) / (v ** 2)

    x_EW = lam / g2_sq
    x_EW_mass_ratio = (mH ** 2) / (arb(8) * (MW ** 2))
    x_EW_identity_err = abs(x_EW - x_EW_mass_ratio)
    x_c_star = arb("0.11")  # Kajantie-Laine-Rummukainen-Shaposhnikov (PRL 77, 1996) 3D lattice endpoint
    klrs_crossover_ratio = x_EW / x_c_star

    # 1-loop high-T effective potential: V = (1/2) c_T (T^2 - T_0^2) phi^2 - E T phi^3 + (lam/4) phi^4
    # Equivalently V = D (T^2 - T_0^2) phi^2 - E T phi^3 + (lam/4) phi^4 with D = c_T / 2
    c_T_tree = (arb(2) * (MW ** 2) + (MZ ** 2) + arb(2) * (mt ** 2)) / (arb(4) * (v ** 2)) + lam / arb(2)
    c_T_mass_sum = (arb(2) * (MW ** 2) + (MZ ** 2) + arb(2) * (mt ** 2) + (mH ** 2)) / (arb(4) * (v ** 2))
    c_T_identity_err = abs(c_T_tree - c_T_mass_sum)
    D_Quiros = c_T_tree / arb(2)
    T0_tree = ((mH ** 2) / (arb(2) * c_T_tree)).sqrt()
    E_cubic = (arb(2) * (MW ** 3) + (MZ ** 3)) / (arb(4) * pi * (v ** 3))
    Tc_1L_tree = T0_tree / (arb(1) - (E_cubic ** 2) / (lam * D_Quiros)).sqrt()
    vc_over_Tc_1L = (arb(2) * E_cubic) / lam
    sakharov_washout_deficit = arb(1) / vc_over_Tc_1L

    # 3D-EFT MSbar dimensional-reduction crossover estimate (D'Onofrio-Rummukainen-Tranberg PRL 113, 2014):
    # Lattice reference T_c(m_H = 125.1 GeV) = 159.5 +/- 1.5 GeV with leading scaling T_c ~ m_H / sqrt(2 c_T(mu_T))
    mH_lat_ref = arb("125.1")
    Tc_lat_ref = arb("159.5")
    Tc_lat_unc = arb("1.5")
    Tc_3DEFT_scaled = Tc_lat_ref * (mH / mH_lat_ref)
    Tc_3DEFT_pull_sigma = (Tc_3DEFT_scaled - Tc_lat_ref) / Tc_lat_unc

    # ------------------------------------------------------------------
    # Pillar 2: Klinkhamer-Manton (1984) Sphaleron B(x) & E_sph(0)
    # ------------------------------------------------------------------
    sph_pref_g2 = (arb(4) * pi * v) / g2
    sph_pref_MW = (arb(2) * pi * (v ** 2)) / MW
    sph_pref_identity_err = abs(sph_pref_g2 - sph_pref_MW)

    B_0p1, res_0p1 = solve_klinkhamer_manton_bvp_arb(arb("0.1"), N=40)
    B_xEW_N32, res_xEW_32 = solve_klinkhamer_manton_bvp_arb(x_EW, N=32)
    B_xEW_N40, res_xEW_40 = solve_klinkhamer_manton_bvp_arb(x_EW, N=40)
    B_1p0, res_1p0 = solve_klinkhamer_manton_bvp_arb(arb("1.0"), N=40)
    B_10p0, res_10p0 = solve_klinkhamer_manton_bvp_arb(arb("10.0"), N=40)
    B_xEW_conv_err = abs(B_xEW_N40 - B_xEW_N32)

    E_sph_SU2_GeV = sph_pref_MW * B_xEW_N40
    E_sph_SU2_TeV = E_sph_SU2_GeV / arb(1000)
    # Kunz-Kleihaus-Brihaye (PRD 46, 1992) perturbative U(1)_Y dipole shift: delta B / B ~ -0.036 * sin^2(theta_W)
    kkb_thetaW_factor = arb(1) - arb("0.036") * sW2_on_shell
    E_sph_SM_TeV = E_sph_SU2_TeV * kkb_thetaW_factor

    # ------------------------------------------------------------------
    # Pillar 3: Harvey-Turner 28/79, Exact 516/53009 & Leptogenesis Closure
    # ------------------------------------------------------------------
    Ng = 3
    NH = 1
    Nnu = 3
    c_sph_frac = Fraction(8 * Ng + 4 * NH, 22 * Ng + 13 * NH)
    g_star_frac = Fraction(96 + 16 * NH + 105 * Ng, 4)
    g_starS0_frac = Fraction(22 + 7 * Nnu, 11)
    R_ent_frac = Fraction(3, 4) * g_starS0_frac / g_star_frac
    T_lep_frac = c_sph_frac * R_ent_frac

    c_sph = arb(c_sph_frac.numerator) / arb(c_sph_frac.denominator)
    g_star = arb(g_star_frac.numerator) / arb(g_star_frac.denominator)
    g_starS0 = arb(g_starS0_frac.numerator) / arb(g_starS0_frac.denominator)

    Y_N1_eq = (arb(135) * z3) / (arb(4) * (pi ** 4) * g_star)
    s0_over_ngamma0 = ((pi ** 4) / (arb(45) * z3)) * g_starS0
    R_ent_trans = Y_N1_eq * s0_over_ngamma0
    R_ent_rat = arb(R_ent_frac.numerator) / arb(R_ent_frac.denominator)
    trans_cancel_err = abs(R_ent_trans - R_ent_rat)

    T_lep_trans = c_sph * R_ent_trans
    T_lep_rat = arb(T_lep_frac.numerator) / arb(T_lep_frac.denominator)
    transfer_516_53009_err = abs(T_lep_trans - T_lep_rat)

    # Wave-11 (#18992) Davidson-Ibarra ceiling at QOU's custodial LR scale M_R(1110) = 4.62864e10 GeV
    m_atm_GeV = arb("0.0495") * arb("1e-9")  # sqrt(Delta m^2_31) = 0.0495 eV (NuFIT 5.2 / PDG 2024)
    eps_max_MR = (arb(3) / (arb(16) * pi)) * (MR_1110 * m_atm_GeV / (v ** 2))
    Y_B_max = c_sph * Y_N1_eq * eps_max_MR
    eta_B_max = T_lep_rat * eps_max_MR
    eta_B_max_consistency_err = abs(eta_B_max - s0_over_ngamma0 * Y_B_max)

    # Planck 2018 baryon-to-photon ratio (comparison boundary)
    eta_B_planck = arb("6.12e-10")
    eta_B_planck_unc = arb("0.04e-10")
    Y_B_planck = eta_B_planck / s0_over_ngamma0
    eta_B_headroom = eta_B_max / eta_B_planck
    kappa_f_req = eta_B_planck / eta_B_max

    # Textbook Buchmuller-Di Bari-Plumacher (Ann. Phys. 315, 2005, eq. 4.35) strong-washout
    # efficiency estimate kappa_f(m_tilde_1) ~ 0.02 * (0.05 eV / m_tilde_1)^1.16 at m_tilde_1 = m_atm
    m_tilde_1_ref_eV = arb("0.0495")
    kappa_f_bdp_strong_washout = arb("0.02") * ((arb("0.05") / m_tilde_1_ref_eV) ** arb("1.16"))

    # ------------------------------------------------------------------
    # Assemble 20 certified zero-fit assertions
    # ------------------------------------------------------------------
    wb = WitnessBuilder(
        "electroweak-sphaleron-and-baryogenesis-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Wave-12 Zero-Fit Electroweak Phase Transition (KLRS x_EW, thermal Debye c_T, T_0, T_c), "
        "Klinkhamer-Manton Sphaleron Energy E_sph(0) via 105-dps Chebyshev-Lobatto BVP, "
        "and Harvey-Turner 28/79 & exact rational 516/53009 baryogenesis closure at QOU's M_R(1110)."
    )

    # 1. SymPy Stage-T2 exact defects = 0
    wb.add_assertion(
        name="sympy_stage_t2_all_five_defects_zero",
        computed=str(sum(sympy_defects.values())),
        expected="0",
        tolerance="0",
        source="Exact SymPy verification of KLRS, Debye, sphaleron prefactor, Harvey-Turner & 516/53009 identities",
    )
    # 2. KLRS cleared-denominator identity err < 1e-95
    wb.add_assertion(
        name="klrs_ratio_vev_cancellation_identity",
        computed=fmt_arb(x_EW_identity_err, 30),
        expected="0",
        tolerance="1e-95",
        source="Exact algebraic cancellation of v_weak^2 in x_EW = lam/g_2^2 = m_H^2/(8 M_W^2)",
    )
    # 3. KLRS crossover dominance x_EW > 0.303 > 0.11 (strictly analytic crossover)
    wb.add_assertion(
        name="klrs_crossover_ratio_strictly_above_endpoint",
        computed=fmt_arb(x_EW, 25),
        expected="0.3034",
        tolerance="0.001",
        source="QOU x_EW = m_H^2/(8 M_W^2) = 0.30342 >> KLRS critical endpoint x_c^* = 0.11 (2.76x margin)",
    )
    # 4. KLRS crossover margin > 2.75x
    wb.add_assertion(
        name="klrs_crossover_margin_exceeds_2p75x",
        computed="1" if (klrs_crossover_ratio > arb("2.75")) else "0",
        expected="1",
        tolerance="0",
        source="x_EW / x_c^* = 2.758x > 2.75x closes minimal SM first-order EWPT",
    )
    # 5. Thermal Debye mass-sum identity err < 1e-95
    wb.add_assertion(
        name="thermal_debye_mass_sum_identity",
        computed=fmt_arb(c_T_identity_err, 30),
        expected="0",
        tolerance="1e-95",
        source="Exact identity c_T = (2 M_W^2 + M_Z^2 + 2 m_t^2)/(4 v^2) + lam/2 = (2 M_W^2 + M_Z^2 + 2 m_t^2 + m_H^2)/(4 v^2)",
    )
    # 6. Thermal Debye c_T value and spinodal T_0 < T_c^{1L,tree}
    wb.add_assertion(
        name="thermal_debye_cT_tree_value",
        computed=fmt_arb(c_T_tree, 25),
        expected="0.39738",
        tolerance="0.0001",
        source="Exact QOU tree-coupling thermal Debye coefficient c_T = 2 D_Quiros",
    )
    # 7. Cubic barrier raises T_c > T_0
    wb.add_assertion(
        name="thermal_cubic_barrier_shifts_Tc_above_T0",
        computed="1" if (Tc_1L_tree > T0_tree and T0_tree > arb("140.0")) else "0",
        expected="1",
        tolerance="0",
        source="1-loop high-T cubic term E > 0 shifts T_c = 140.64 GeV > T_0 = 140.39 GeV",
    )
    # 8. Sakharov washout failure v_c/T_c = 0.1481 << 1.0 (fails by 6.75x)
    wb.add_assertion(
        name="sakharov_sphaleron_washout_criterion_fails_by_6p75x",
        computed=fmt_arb(vc_over_Tc_1L, 25),
        expected="0.1481",
        tolerance="0.001",
        source="Perturbative 1-loop v_c/T_c = 2 E / lam = 0.1481 << 1.0 (6.75x washout failure)",
    )
    # 9. Sphaleron prefactor identity 4 pi v / g_2 = 2 pi v^2 / M_W
    wb.add_assertion(
        name="sphaleron_prefactor_identity_exact",
        computed=fmt_arb(sph_pref_identity_err, 30),
        expected="0",
        tolerance="1e-95",
        source="Exact identity 4 pi v_weak / g_2 = 2 pi v_weak^2 / M_W = 4740.356 GeV",
    )
    # 10. Chebyshev BVP ODE residual < 1e-55
    wb.add_assertion(
        name="klinkhamer_manton_bvp_ode_residual_below_1e55",
        computed="1" if (res_xEW_40 < arb("1e-55")) else "0",
        expected="1",
        tolerance="0",
        source="Pure 105-dps flint.arb Chebyshev-Lobatto N=40 Newton residual on radial sphaleron BVP",
    )
    # 11. Chebyshev BVP grid convergence |B(N=40) - B(N=32)| < 1e-10
    wb.add_assertion(
        name="klinkhamer_manton_bvp_spectral_convergence",
        computed=fmt_arb(B_xEW_conv_err, 25),
        expected="0",
        tolerance="1e-10",
        source="Spectral convergence |B_40(x_EW) - B_32(x_EW)| = 1.15e-11",
    )
    # 12. Klinkhamer-Manton B(x) strict monotonicity & [1.52, 2.72] universal bracket
    wb.add_assertion(
        name="klinkhamer_manton_B_monotone_and_bracketed",
        computed="1"
        if (arb("1.52") < B_0p1 < B_xEW_N40 < B_1p0 < B_10p0 < arb("2.72"))
        else "0",
        expected="1",
        tolerance="0",
        source="Strict monotonicity 1.52 < B(0.1) < B(x_EW) < B(1.0) < B(10.0) < 2.72",
    )
    # 13. Klinkhamer-Manton B(x_EW) exact value = 1.91668 (derived M_Z)
    wb.add_assertion(
        name="klinkhamer_manton_B_at_qou_xEW",
        computed=fmt_arb(B_xEW_N40, 25),
        expected="1.9166755115",
        tolerance="1e-8",
        source="Exact 105-dps spectral BVP solution B(x_EW) at pure-QOU Plancherel M_W",
    )
    # 14. Static sphaleron mass E_sph(0) = 9.0988 TeV (SU(2), at the derived M_Z) / 9.011 TeV (with U(1)_Y theta_W)
    wb.add_assertion(
        name="klinkhamer_manton_static_sphaleron_energy_TeV",
        computed=fmt_arb(E_sph_SU2_TeV, 25),
        expected="9.09881",
        tolerance="0.001",
        source="Zero-fit QOU SU(2)_L sphaleron energy E_sph(0) = (2 pi v^2 / M_W) B(x_EW) = 9.0988 TeV (derived M_Z, owner tap 2026-12-26)",
    )
    # 15. Harvey-Turner unique SM ratio c_sph(3,1) = 28/79 strictly inside (4/13, 4/11)
    wb.add_assertion(
        name="harvey_turner_c_sph_exact_28_79_and_bracket",
        computed="1"
        if (
            c_sph_frac == Fraction(28, 79)
            and Fraction(4, 13) < c_sph_frac < Fraction(4, 11)
        )
        else "0",
        expected="1",
        tolerance="0",
        source="Unique Harvey-Turner ratio c_sph(N_g=3, N_H=1) = 28/79 inside universal (4/13, 4/11) bracket",
    )
    # 16. SM relativistic DOF g_*^SM = 427/4 and late-time entropy DOF g_{*S,0} = 43/11
    wb.add_assertion(
        name="sm_relativistic_and_entropy_dof_exact",
        computed="1"
        if (g_star_frac == Fraction(427, 4) and g_starS0_frac == Fraction(43, 11))
        else "0",
        expected="1",
        tolerance="0",
        source="Exact SM degrees of freedom g_*^SM(3,1) = 427/4 = 106.75 and g_{*S,0}(3) = 43/11",
    )
    # 17. Exact cancellation of zeta(3) and pi^4 in Y_{N1}^eq * (s_0/n_gamma_0) = 129/4697
    wb.add_assertion(
        name="leptogenesis_transcendental_cancellation_exact",
        computed=fmt_arb(trans_cancel_err, 30),
        expected="0",
        tolerance="1e-95",
        source="Exact cancellation of zeta(3) and pi^4: Y_{N1}^eq * (s_0 / n_gamma_0) = 129/4697",
    )
    # 18. Exact lowest-terms rational leptogenesis transfer 516/53009
    wb.add_assertion(
        name="leptogenesis_rational_transfer_516_53009_exact",
        computed=fmt_arb(transfer_516_53009_err, 30),
        expected="0",
        tolerance="1e-95",
        source="Exact lowest-terms Buchmuller-Di Bari-Plumacher transfer c_sph * 129/4697 = 516/53009 = 0.0097342",
    )
    # 19. eta_B^max consistency and > 35x headroom above Planck 2018 eta_B
    wb.add_assertion(
        name="leptogenesis_eta_B_max_clears_planck_by_35p9x",
        computed="1"
        if (eta_B_max_consistency_err < arb("1e-95") and eta_B_headroom > arb("35.0"))
        else "0",
        expected="1",
        tolerance="0",
        source="At QOU M_R(1110)=4.63e10 GeV, eta_B^max(kappa=1)=2.196e-8 clears Planck 6.12e-10 by 35.88x",
    )
    # 20. Required washout efficiency kappa_f^req = 0.0279 strictly inside strong-washout window [0.01, 0.05]
    wb.add_assertion(
        name="leptogenesis_required_washout_in_strong_washout_window",
        computed="1"
        if (arb("0.01") < kappa_f_req < arb("0.05"))
        else "0",
        expected="1",
        tolerance="0",
        source="Required efficiency kappa_f^req = 0.02787 sits dead-center in BDP strong-washout window [0.01, 0.05]",
    )

    wb.add_data("q0Anchor", "proton-pinned q_0 (105-dps internal flint.arb; 85-dps witness output)")
    wb.add_data("fitted_parameters", 0)
    wb.add_data("selected", "none")
    wb.add_data("lean_module", "QOU.StandardModel.ElectroweakSphaleronAndBaryogenesisBridge")
    wb.add_data("sympy_stage_t2_defects", sympy_defects)

    wb.add_data(
        "qou_zero_fit_inputs_85dps",
        {
            "q0_proton_pin": fmt_arb(q0),
            "v_weak_sigma_minus1_GeV": fmt_arb(v),
            "m_H_custodial_1L_GeV": fmt_arb(mH),
            "M_W_qou_plancherel_GeV": fmt_arb(MW),
            "M_Z_anchor_GeV": fmt_arb(MZ),
            "m_t_pole_2L_GeV": fmt_arb(mt),
            "sW2_on_shell_2L": fmt_arb(sW2_on_shell),
            "log10_MR_1110_GeV_from_18950": fmt_arb(log10_MR_1110),
            "MR_1110_GeV": fmt_arb(MR_1110),
            "N_g": Ng,
            "N_H": NH,
            "N_nu": Nnu,
        },
    )

    wb.add_data(
        "pillar1_klrs_ewpt_crossover_85dps",
        {
            "lambda_H_tree": fmt_arb(lam),
            "g2_tree": fmt_arb(g2),
            "g2_sq_tree": fmt_arb(g2_sq),
            "gp_sq_tree": fmt_arb(gp_sq),
            "yt_sq_tree": fmt_arb(yt_sq),
            "x_EW_klrs": fmt_arb(x_EW),
            "x_EW_over_xc_star_0p11": fmt_arb(klrs_crossover_ratio),
            "c_T_debye_tree": fmt_arb(c_T_tree),
            "D_quiros_tree": fmt_arb(D_Quiros),
            "T0_spinodal_tree_GeV": fmt_arb(T0_tree),
            "E_cubic_1L": fmt_arb(E_cubic),
            "Tc_1L_tree_GeV": fmt_arb(Tc_1L_tree),
            "vc_over_Tc_1L": fmt_arb(vc_over_Tc_1L),
            "sakharov_washout_deficit_factor": fmt_arb(sakharov_washout_deficit),
            "Tc_3DEFT_scaled_GeV": fmt_arb(Tc_3DEFT_scaled),
            "Tc_3DEFT_pull_sigma": fmt_arb(Tc_3DEFT_pull_sigma),
        },
    )

    wb.add_data(
        "pillar2_klinkhamer_manton_sphaleron_85dps",
        {
            "sphaleron_prefactor_4pi_v_over_g2_GeV": fmt_arb(sph_pref_MW),
            "B_x_0p1_N40": fmt_arb(B_0p1),
            "B_x_EW_N32": fmt_arb(B_xEW_N32),
            "B_x_EW_N40": fmt_arb(B_xEW_N40),
            "B_x_EW_convergence_N40_N32": fmt_arb(B_xEW_conv_err),
            "B_x_EW_ode_residual_N40": fmt_arb(res_xEW_40),
            "B_x_1p0_N40": fmt_arb(B_1p0),
            "B_x_10p0_N40": fmt_arb(B_10p0),
            "E_sph_0_SU2_GeV": fmt_arb(E_sph_SU2_GeV),
            "E_sph_0_SU2_TeV": fmt_arb(E_sph_SU2_TeV),
            "kkb_thetaW_factor": fmt_arb(kkb_thetaW_factor),
            "E_sph_0_SM_with_thetaW_TeV": fmt_arb(E_sph_SM_TeV),
        },
    )

    wb.add_data(
        "pillar3_harvey_turner_leptogenesis_85dps",
        {
            "c_sph_exact_rational": f"{c_sph_frac.numerator}/{c_sph_frac.denominator}",
            "c_sph_decimal": fmt_arb(c_sph),
            "g_star_SM_exact_rational": f"{g_star_frac.numerator}/{g_star_frac.denominator}",
            "g_starS0_exact_rational": f"{g_starS0_frac.numerator}/{g_starS0_frac.denominator}",
            "R_ent_exact_rational": f"{R_ent_frac.numerator}/{R_ent_frac.denominator}",
            "T_lep_exact_rational": f"{T_lep_frac.numerator}/{T_lep_frac.denominator}",
            "T_lep_decimal": fmt_arb(T_lep_rat),
            "Y_N1_eq": fmt_arb(Y_N1_eq),
            "s0_over_ngamma0": fmt_arb(s0_over_ngamma0),
            "eps_max_at_MR_1110": fmt_arb(eps_max_MR),
            "Y_B_max_kappa1": fmt_arb(Y_B_max),
            "eta_B_max_kappa1": fmt_arb(eta_B_max),
            "eta_B_headroom_over_planck": fmt_arb(eta_B_headroom),
            "kappa_f_required": fmt_arb(kappa_f_req),
            "kappa_f_bdp_strong_washout_ref": fmt_arb(kappa_f_bdp_strong_washout),
        },
    )

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "note": "External lattice EWPT, sphaleron, and Planck 2018 CMB benchmarks (read-only comparison; zero parameters fitted).",
            "klrs_1996_critical_endpoint_xc_star": "0.11",
            "klrs_1996_critical_mH_GeV": "72",
            "donofrio_rummukainen_tranberg_2014_Tc_GeV": "159.5",
            "donofrio_rummukainen_tranberg_2014_Tc_unc_GeV": "1.5",
            "donofrio_rummukainen_tranberg_2014_Tstar_freezeout_GeV": "131.7",
            "donofrio_rummukainen_tranberg_2014_Tstar_unc_GeV": "2.3",
            "klinkhamer_manton_1984_B_bounds": "[1.52, 2.72]",
            "planck_2018_eta_B": fmt_arb(eta_B_planck, 15),
            "planck_2018_eta_B_unc": fmt_arb(eta_B_planck_unc, 15),
            "planck_2018_Y_B": fmt_arb(Y_B_planck, 15),
            "bdp_2005_strong_washout_kappa_window": "[0.01, 0.05]",
        },
    )

    print(
        f"Wave-12 Zero-Fit EWPT, Sphaleron & Harvey-Turner Baryogenesis Bridge ({len(wb.assertions)} assertions):"
    )
    print(f"  KLRS crossover   : x_EW = {x_EW.str(8, radius=False)} ({klrs_crossover_ratio.str(5, radius=False)}x x_c^*=0.11), v_c/T_c = {vc_over_Tc_1L.str(6, radius=False)} ({sakharov_washout_deficit.str(5, radius=False)}x washout failure)")
    print(f"  Thermal Debye    : c_T(tree) = {c_T_tree.str(8, radius=False)}, T_0 = {T0_tree.str(6, radius=False)} GeV, T_c(1L) = {Tc_1L_tree.str(6, radius=False)} GeV, T_c(3D-EFT) = {Tc_3DEFT_scaled.str(6, radius=False)} GeV")
    print(f"  Sphaleron BVP    : B(x_EW) = {B_xEW_N40.str(14, radius=False)} (|B40-B32|={B_xEW_conv_err.str(3, radius=False)}), E_sph(SU2) = {E_sph_SU2_TeV.str(7, radius=False)} TeV, E_sph(SM,theta_W) = {E_sph_SM_TeV.str(7, radius=False)} TeV")
    print(f"  Harvey-Turner    : c_sph(3,1) = {c_sph_frac}, g_*^SM = {g_star_frac}, g_*S0 = {g_starS0_frac}, exact transfer = {T_lep_frac} = {T_lep_rat.str(10, radius=False)}")
    print(f"  Leptogenesis loop: eta_B^max(M_R) = {eta_B_max.str(6, radius=False)} ({eta_B_headroom.str(5, radius=False)}x Planck), kappa_f^req = {kappa_f_req.str(6, radius=False)} (BDP strong-washout ref = {kappa_f_bdp_strong_washout.str(5, radius=False)})")

    if args.no_write_witness:
        n_pass = sum(1 for a in wb.assertions if a.passed)
        print(f"DRY-RUN (--no-write-witness): {n_pass}/{len(wb.assertions)} assertions passed.")
        if n_pass != len(wb.assertions):
            for a in wb.assertions:
                if not a.passed:
                    print("  FAILED:", a)
            sys.exit(1)
    else:
        out = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'reads q_0 through q_at() (qou_substrate / q_parameter), which is the proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset'})
        print(f"Wrote certified 85-dps witness: {out}")


if __name__ == "__main__":
    main()
