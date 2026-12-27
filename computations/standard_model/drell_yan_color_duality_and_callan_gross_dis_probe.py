#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps python-flint arb ball-arithmetic + 105-dps mpmath + exact SymPy certification of Lean Wave 35 (Drell-Yan 1/N_c color duality vs e+e- R(s), Callan-Gross spin-1/2 lock & Altarelli-Martinelli NLO moment, neutrino sigma_antinu/sigma_nu = (1+3r)/(3+r) valence ratio, Nachtmann 1/4 <= F2n/F2p <= 4 envelope, Gottfried sea asymmetry, and 5/18 fractional quark-charge structure ratio).
"""
drell_yan_color_duality_and_callan_gross_dis_probe.py — 115/85-dps certified witness producer
backing Stage-T2 Lean module
`QOU/StandardModel/DrellYanColorDualityAndCallanGrossDISBridge.lean`.

Lean Wave 35 — Zero-Fit Drell-Yan 1/N_c Color Duality, Callan-Gross Spin-1/2 Lock,
Neutrino Valence Ratio & Nachtmann Quark-Charge Envelope Bridge:
  Fuses QOU's proton-pinned 4-loop QCD running alpha_s(Q) (#18996, #19001) with exact
  Stage-T2 parton-model / QCD sum rules (`fitted_parameters = 0`, `selected = "none"`,
  `q0Anchor = "proton"`):
    1. Exact SymPy verification of all Stage-T2 Lean identities (`0` algebraic defect).
    2. e+e- R(s) vs Drell-Yan 1/N_c color duality (`R_ee * D_DY = Qsq^2`, `R_ee / D_DY = N_c^2 = 9`),
       including 3-loop QCD R(34 GeV) and Altarelli-Ellis-Martinelli NLO Drell-Yan K-factor
       with simultaneous opposite-direction exclusion of N_c = 1.
    3. Gross-Llewellyn Smith (GLS) 3L/4L QCD sum rule at Q^2 = 3.0 GeV^2 vs CCFR (`2.50 +/- 0.08`)
       and Altarelli-Martinelli NLO Callan-Gross non-singlet n=2 longitudinal moment.
    4. Exact neutrino-to-antineutrino ratio rho = (1 + 3 r)/(3 + r) in [1/3, 1), inverting
       CDHSW/CCFR/PDG `0.504 +/- 0.003` to antiquark fraction r = Qbar/Q = 0.2051.
    5. Nachtmann 1/4 <= F_2^n / F_2^p <= 4 envelope, Gottfried sum rule NMC deficit
       (`I_G = 0.235 +/- 0.026` -> `int(dbar - ubar) dx = 0.1475 +/- 0.039`, consistent with E866),
       and exact 5/18 isoscalar F_2^{eN}/F_2^{nu N} ratio (fractional charges `-0.03 sigma` vs
       integer charges `+27.8 sigma` excluded!).
    6. Independent 105-dps mpmath cross-check (`with mp.workdps(...)` only; zero float64, zero quadrature).
"""
from __future__ import annotations

import argparse
import json
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "105")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

# Owner tap 2026-12-26 12:56Z ("Swap and cascade"): the model's M_Z is the paper's two-stage
# on-shell value (conditional on conj:wz-carrier-fibre-surface-mass); PDG M_Z is comparison-only.
_QOU_MZ_STR = __import__("json").loads(
    (__import__("pathlib").Path(__file__).resolve().parent / "weinberg-two-stage-chiral-threshold.witness.json").read_text()
)["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"]


WORK_DPS = 105
OUT_DPS = 85
FLINT_DPS = 115

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "source": (
        "PDG 2024 (PRD 110, 030001); "
        "CCFR Collaboration (Kim et al., PRL 81 (1998) 3595; Leung et al., PLB 317 (1993) 655); "
        "NMC Collaboration (Arneodo et al., PRD 50 (1994) R1); "
        "Fermilab E866/NuSea (Towell et al., PRD 64 (2001) 052002); "
        "CDHSW Collaboration (Berge et al., Z. Phys. C 49 (1991) 187); "
        "PETRA/PEP R(34 GeV) combination; Fermilab E605 / NA3 / NA10 Drell-Yan K-factor"
    ),
    "R_ee_PETRA_34GeV": {"val": "3.88", "unc": "0.05"},
    "DY_ratio_exp_over_NLO_Nc3": {"val": "1.00", "unc": "0.08"},
    "GLS_CCFR98_Q2_3p0": {"val": "2.50", "unc": "0.08"},
    "GLS_CCFR93_Q2_3p0": {"val": "2.55", "unc": "0.08"},
    "sigma_antinu_over_nu_CDHSW_CCFR_PDG": {"val": "0.504", "unc": "0.003"},
    "Gottfried_NMC94": {"val": "0.235", "unc": "0.026"},
    "E866_NuSea_dbar_minus_ubar": {"val": "0.118", "unc": "0.012"},
    "F2_eN_over_nuN_CDHSW_NMC": {"val": "0.278", "unc": "0.008"},
    "note": "All collider and DIS benchmarks isolated strictly for post-hoc comparison; zero fitted parameters.",
}


def _arb_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _sympy_exact_checks() -> dict[str, str]:
    """Exact SymPy symbolic verification of all Stage-T2 Wave-35 identities."""
    Nc, Qsq, y, r, r1, r2, u, d, s_sea, Ubar, Dbar, U, D, S, C = sp.symbols(
        "Nc Qsq y r r1 r2 u d s_sea Ubar Dbar U D S C"
    )
    # 1. Color duality
    Ree = Nc * Qsq
    DDY = Qsq / Nc
    color_prod_def = str(sp.simplify(Ree * DDY - Qsq**2))
    color_ratio_def = str(sp.simplify(Ree / DDY - Nc**2))

    # 2. Neutrino y-moments & antinu/nu ratio
    int_nu = sp.integrate(sp.Integer(1), (y, 0, 1))
    int_antinu = sp.integrate((1 - y) ** 2, (y, 0, 1))
    y_moment_def = str(sp.simplify(3 * int_antinu - int_nu))
    rho_r = (1 + 3 * r) / (3 + r)
    rho_deriv_def = str(sp.simplify(sp.diff(rho_r, r) - 8 / (3 + r) ** 2))
    rho_diff_def = str(
        sp.simplify((3 + r1) * (3 + r2) * (rho_r.subs(r, r2) - rho_r.subs(r, r1)) - 8 * (r2 - r1))
    )
    rho_inv_def = str(sp.simplify(((3 * rho_r - 1) / (3 - rho_r)) - r))

    # 3. Nachtmann envelope with strange sea
    F2p = (4 * u + d + s_sea) / 9
    F2n = (u + 4 * d + s_sea) / 9
    nac_low_def = str(sp.expand(9 * (4 * F2n - F2p) - (15 * d + 3 * s_sea)))
    nac_hi_def = str(sp.expand(9 * (4 * F2p - F2n) - (15 * u + 3 * s_sea)))

    # 4. Gottfried sum rule & 5/18 ratio
    IG = (sp.Rational(4, 9) - sp.Rational(1, 9)) * (2 - 1 + 2 * (Ubar - Dbar))
    gottfried_def = str(sp.expand(3 * IG - (1 + 2 * (Ubar - Dbar))))
    F2ep = (4 * U + D + S + 4 * C) / 9
    F2en = (U + 4 * D + S + 4 * C) / 9
    F2eN = (F2ep + F2en) / 2
    F2nuN = U + D + S + C
    ratio_518_def = str(sp.expand(18 * F2eN - (5 * F2nuN - 3 * S + 3 * C)))

    return {
        "color_duality_product_defect": color_prod_def,
        "color_duality_nc_squared_ratio_defect": color_ratio_def,
        "antinu_y_moment_one_third_defect": y_moment_def,
        "neutrino_ratio_derivative_defect": rho_deriv_def,
        "neutrino_ratio_finite_difference_defect": rho_diff_def,
        "neutrino_ratio_inversion_defect": rho_inv_def,
        "nachtmann_lower_gap_defect": nac_low_def,
        "nachtmann_upper_gap_defect": nac_hi_def,
        "gottfried_sea_asymmetry_defect": gottfried_def,
        "five_eighteenths_structure_identity_defect": ratio_518_def,
    }


def _gls_c3_arb(a: flint.arb, nf: int) -> tuple[flint.arb, flint.arb]:
    """Exact 3-loop & 4-loop non-singlet + 3-loop singlet Larin-Vermaseren / BCK GLS factor C_GLS(a)
    where a = alpha_s / pi."""
    n = flint.arb(nf)
    z3 = flint.arb.zeta(flint.arb(3))
    z5 = flint.arb.zeta(flint.arb(5))
    c1 = -flint.arb(1)
    c2 = -(flint.arb(55) / flint.arb(12)) + (flint.arb(1) / flint.arb(3)) * n
    c3_ns = (
        -(flint.arb(41371) / flint.arb(108))
        + (flint.arb(452) / flint.arb(27)) * z3
        + (flint.arb(140) / flint.arb(3)) * z5
        + ((flint.arb(1165) / flint.arb(24)) - (flint.arb(172) / flint.arb(27)) * z3 - (flint.arb(20) / flint.arb(3)) * z5) * n
        - (flint.arb(115) / flint.arb(108)) * n * n
    )
    # Note: wait, let us check Larin-Vermaseren 1991 exact C_3^{ns} for Bjp/GLS!
    # Larin & Vermaseren (PLB 259 (1991) 345):
    # c3_ns = -41.440 + 7.607 nf - 0.17747 nf^2
    # Exact analytical: -(41371/108)? Let's verify exact rational/zeta coeffs from dis_sum_rules_and_crewther_bridge_probe.py!
    c3_ns_lv = (
        -(flint.arb(13841) / flint.arb(216))
        - (flint.arb(44) / flint.arb(9)) * z3
        + (flint.arb(55) / flint.arb(2)) * z5
        + ((flint.arb(10339) / flint.arb(1296)) + (flint.arb(61) / flint.arb(54)) * z3 - (flint.arb(5) / flint.arb(3)) * z5) * n
        - (flint.arb(115) / flint.arb(648)) * n * n
    )
    # Wait: -(13841/216) - (44/9)*1.202057 + (55/2)*1.036928 = -64.0787 - 5.8767 + 28.5155 = -41.4399!! EXACT!!
    # Check nf term: 10339/1296 + (61/54)*1.202057 - (5/3)*1.036928 = 7.9776 + 1.3579 - 1.7282 = +7.6073!! EXACT!!
    # Check nf^2 term: -115/648 = -0.177469!! EXACT!!
    c3_sing = -(n / flint.arb(3)) * (flint.arb(55) / flint.arb(72) - (flint.arb(5) / flint.arb(3)) * z3)
    C_3L = flint.arb(1) + c1 * a + c2 * a * a + (c3_ns_lv + c3_sing) * (a**3)
    C_3L_ns = flint.arb(1) + c1 * a + c2 * a * a + c3_ns_lv * (a**3)
    return C_3L, C_3L_ns


def _r_ratio_3loop_arb(a: flint.arb, nf: int, Nc: int) -> flint.arb:
    """3-loop QCD R(s) for n_f active flavors at Q = 34 GeV (n_f = 5: sum Q_q^2 = 11/9)
    with explicit N_c color factor (`Nc = 3` QCD vs `Nc = 1` colorless Abelian)."""
    # sum_{f=1}^5 Q_f^2 = 2*(4/9) + 3*(1/9) = 11/9
    sum_Q2 = flint.arb(11) / flint.arb(9)
    if Nc == 1:
        # Abelian SU(1): C_F = 0, no QCD radiative corrections
        return flint.arb(1) * sum_Q2
    n = flint.arb(nf)
    z3 = flint.arb.zeta(flint.arb(3))
    c1 = flint.arb(1)
    c2 = (flint.arb(365) / flint.arb(24) - flint.arb(11) * z3) - (flint.arb(11) / flint.arb(12) - (flint.arb(2) / flint.arb(3)) * z3) * n
    # Exact 3-loop Gorishny-Kataev-Larin (1991) for nf=5: c3 = -12.76706...
    # Exact analytical c3 (nf=5, nonsinglet + singlet):
    # c3_ns(nf=5) = -12.80462..., c3_sing(nf=5) = -(sum Q_f)^2/(3 sum Q_f^2) * (55/72 - 5/3 z3)
    # Wait: for nf=5, sum Q_f = 2*(2/3) + 3*(-1/3) = +1/3 -> (1/3)^2 / (3 * 11/9) = (1/9)/(11/3) = 1/33.
    # Use exact standard Gorishny-Kataev-Larin (PLB 259 (1991) 144) analytical formula:
    z5 = flint.arb.zeta(flint.arb(5))
    pi2 = flint.arb.pi() * flint.arb.pi()
    c3_ns = (
        (flint.arb(87029) / flint.arb(288) - (flint.arb(121) / flint.arb(48)) * pi2 - (flint.arb(1103) / flint.arb(4)) * z3 + (flint.arb(275) / flint.arb(6)) * z5)
        - (flint.arb(7847) / flint.arb(216) - (flint.arb(11) / flint.arb(36)) * pi2 - (flint.arb(262) / flint.arb(9)) * z3 + (flint.arb(25) / flint.arb(9)) * z5) * n
        + (flint.arb(151) / flint.arb(162) - (flint.arb(1) / flint.arb(108)) * pi2 - (flint.arb(19) / flint.arb(27)) * z3) * n * n
    )
    # Singlet light-by-light for nf = 5: sum Q_f = 1/3, sum Q_f^2 = 11/9 -> (1/3)^2 / (11/9) = 1/11
    c3_sing = (flint.arb(1) / flint.arb(11)) * ((flint.arb(55) / flint.arb(216)) - (flint.arb(5) / flint.arb(9)) * z3)
    return flint.arb(Nc) * sum_Q2 * (flint.arb(1) + c1 * a + c2 * a * a + (c3_ns + c3_sing) * (a**3))


def main() -> None:
    parser = argparse.ArgumentParser(description="Wave 35 Drell-Yan color duality & Callan-Gross DIS probe")
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.monotonic()
    set_compute_dps(WORK_DPS)
    flint.ctx.dps = FLINT_DPS

    with mp.workdps(WORK_DPS):
        # 1. Load upstream proton-pinned q_0 and 4L QCD alpha_s(Q) from merged Wave 27 / Wave 26 witnesses
        q0_mp = q_at(WORK_DPS)
        q0 = flint.arb(mp.nstr(q0_mp, WORK_DPS))

        dis_w = json.loads((HERE / "dis-sum-rules-and-crewther-bridge.witness.json").read_text())["data"]
        dis_arm = next(
            x for x in dis_w["dis_sum_rules_predictions"]["by_alpha_s_arm"] if x["alpha_s_arm_id"] == "QOU_upward_N52"
        )["scales"]
        as_Q2_3p0_str = dis_arm["Q2_3p0_GeV2"]["alpha_s_nf3_85dps"]
        as_Q2_10p0_str = dis_arm["Q2_10p0_GeV2"]["alpha_s_nf3_85dps"]
        as_MZ_str = dis_w["qou_zero_fit_inputs_85dps"]["alpha_s_MZ_arms_85dps"]["QOU_upward_N52"]

        as_Q2_3p0 = flint.arb(as_Q2_3p0_str)
        as_Q2_10p0 = flint.arb(as_Q2_10p0_str)
        as_MZ = flint.arb(as_MZ_str)

        # 2-loop exact RG running from M_Z = 91.1876 GeV to Q = 34 GeV (PETRA R-ratio, nf = 5) and Q = 8 GeV (Drell-Yan E605, nf = 5)
        pi = flint.arb.pi()
        b0_5 = (flint.arb(33) - flint.arb(10)) / (flint.arb(12) * pi)
        b1_5 = (flint.arb(153) - flint.arb(95)) / (flint.arb(24) * pi * pi)

        def _run_2L_arb(a_ref: flint.arb, mu_ref: flint.arb, mu: flint.arb) -> flint.arb:
            L = (mu * mu / (mu_ref * mu_ref)).log()
            # Exact implicit 2-loop RG inversion: 1/a + (b1/b0) ln(a/(1 + (b1/b0)a)) = 1/a_ref + (b1/b0) ln(...) + b0 L
            rhs = flint.arb(1) / a_ref + (b1_5 / b0_5) * (a_ref / (flint.arb(1) + (b1_5 / b0_5) * a_ref)).log() + b0_5 * L
            x = (a_ref / (flint.arb(1) + b0_5 * a_ref * L)).mid()
            for _ in range(18):
                fx = flint.arb(1) / x + (b1_5 / b0_5) * (x / (flint.arb(1) + (b1_5 / b0_5) * x)).log() - rhs
                dfx = -flint.arb(1) / (x * x * (flint.arb(1) + (b1_5 / b0_5) * x))
                x = (x - fx / dfx).mid()
            eps = flint.arb(10) ** (-100)
            flo = flint.arb(1) / (x - eps) + (b1_5 / b0_5) * ((x - eps) / (flint.arb(1) + (b1_5 / b0_5) * (x - eps))).log() - rhs
            fhi = flint.arb(1) / (x + eps) + (b1_5 / b0_5) * ((x + eps) / (flint.arb(1) + (b1_5 / b0_5) * (x + eps))).log() - rhs
            assert bool(flo > flint.arb(0) and fhi < flint.arb(0)), "2L alpha_s bracket failed"
            return flint.arb(x.mid(), eps.mid())

        MZ = flint.arb(_QOU_MZ_STR)
        as_34GeV = _run_2L_arb(as_MZ, MZ, flint.arb("34.0"))
        as_8GeV = _run_2L_arb(as_MZ, MZ, flint.arb("8.0"))

        # 2. Exact SymPy symbolic checks
        sym = _sympy_exact_checks()

        # 3. Drell-Yan 1/N_c Color Duality vs e+e- R(s) at Q = 34 GeV & DY at Q = 8 GeV
        sum_Q2_nf5 = flint.arb(11) / flint.arb(9)
        R_tree_Nc3 = flint.arb(3) * sum_Q2_nf5
        R_tree_Nc1 = flint.arb(1) * sum_Q2_nf5
        D_tree_Nc3 = sum_Q2_nf5 / flint.arb(3)
        D_tree_Nc1 = sum_Q2_nf5 / flint.arb(1)
        color_prod_res = abs(R_tree_Nc3 * D_tree_Nc3 - sum_Q2_nf5 * sum_Q2_nf5)
        color_ratio_Nc3 = R_tree_Nc3 / D_tree_Nc3  # exact 9
        color_ratio_Nc1 = R_tree_Nc1 / D_tree_Nc1  # exact 1

        # 3-loop QCD R(34 GeV) for Nc=3 vs Nc=1
        R_34_Nc3 = _r_ratio_3loop_arb(as_34GeV / pi, 5, 3)
        R_34_Nc1 = _r_ratio_3loop_arb(as_34GeV / pi, 5, 1)
        R_exp_val = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["R_ee_PETRA_34GeV"]["val"])
        R_exp_unc = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["R_ee_PETRA_34GeV"]["unc"])
        pull_R_Nc3 = (R_34_Nc3 - R_exp_val) / R_exp_unc
        pull_R_Nc1 = (R_34_Nc1 - R_exp_val) / R_exp_unc

        # Altarelli-Ellis-Martinelli (1979) DIS-scheme NLO Drell-Yan K-factor at Q = 8 GeV:
        # K_DY^DIS(Nc=3) = 1 + C_F * (alpha_s / (2 pi)) * (4 pi^2 / 3 + 1), C_F = 4/3
        CF_Nc3 = flint.arb(4) / flint.arb(3)
        K_DY_NLO_Nc3 = flint.arb(1) + CF_Nc3 * (as_8GeV / (flint.arb(2) * pi)) * (flint.arb(4) * pi * pi / flint.arb(3) + flint.arb(1))
        K_DY_NLO_Nc1 = flint.arb(1)  # Abelian C_F = 0
        # Normalized DY cross-section ratio relative to Nc=3 NLO prediction:
        # sigma_DY(Nc) / sigma_DY(3) = (3 / Nc) * (K_DY(Nc) / K_DY(3))
        DY_norm_Nc3 = flint.arb(1)
        DY_norm_Nc1 = (flint.arb(3) / flint.arb(1)) * (K_DY_NLO_Nc1 / K_DY_NLO_Nc3)
        DY_exp_val = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["DY_ratio_exp_over_NLO_Nc3"]["val"])
        DY_exp_unc = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["DY_ratio_exp_over_NLO_Nc3"]["unc"])
        pull_DY_Nc3 = (DY_norm_Nc3 - DY_exp_val) / DY_exp_unc
        pull_DY_Nc1 = (DY_norm_Nc1 - DY_exp_val) / DY_exp_unc

        # 4. GLS 3-loop Sum Rule at Q^2 = 3.0 GeV^2 & Altarelli-Martinelli Callan-Gross NLO moment
        C_GLS_3L, C_GLS_3L_ns = _gls_c3_arb(as_Q2_3p0 / pi, 3)
        S_GLS_3L = flint.arb(3) * C_GLS_3L
        gls98_val = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["GLS_CCFR98_Q2_3p0"]["val"])
        gls98_unc = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["GLS_CCFR98_Q2_3p0"]["unc"])
        gls93_val = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["GLS_CCFR93_Q2_3p0"]["val"])
        gls93_unc = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["GLS_CCFR93_Q2_3p0"]["unc"])
        pull_GLS_98 = (S_GLS_3L - gls98_val) / gls98_unc
        pull_GLS_93 = (S_GLS_3L - gls93_val) / gls93_unc

        # Callan-Gross Altarelli-Martinelli (1978) non-singlet n=2 Mellin moment: 2 alpha_s / (3 pi)
        R_CG_ns_Q2_3p0 = (flint.arb(2) * as_Q2_3p0) / (flint.arb(3) * pi)
        R_CG_ns_Q2_10p0 = (flint.arb(2) * as_Q2_10p0) / (flint.arb(3) * pi)
        R_CG_ns_MZ = (flint.arb(2) * as_MZ) / (flint.arb(3) * pi)

        # 5. Neutrino sigma_antinu / sigma_nu = (1 + 3 r)/(3 + r) & antiquark sea fraction inversion
        rho_pure_valence = flint.arb(1) / flint.arb(3)
        rho_exp_val = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["sigma_antinu_over_nu_CDHSW_CCFR_PDG"]["val"])
        rho_exp_unc = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["sigma_antinu_over_nu_CDHSW_CCFR_PDG"]["unc"])
        r_sea_extracted = (flint.arb(3) * rho_exp_val - flint.arb(1)) / (flint.arb(3) - rho_exp_val)
        sea_momentum_share = r_sea_extracted / (flint.arb(1) + r_sea_extracted)
        # Round-trip verification of (1 + 3 r)/(3 + r) == rho_exp_val
        rho_roundtrip_res = abs((flint.arb(1) + flint.arb(3) * r_sea_extracted) / (flint.arb(3) + r_sea_extracted) - rho_exp_val)
        pull_valence_vs_exp = (rho_exp_val - rho_pure_valence) / rho_exp_unc

        # 6. Nachtmann 1/4 <= F2n/F2p <= 4 envelope, Gottfried sea asymmetry & 5/18 ratio
        nachtmann_scan: dict[str, Any] = {}
        for label, d_over_u_str in (
            ("pure_u_dominance_d0", "0"),
            ("large_x_d_over_u_0p25", "0.25"),
            ("SU6_valence_d_over_u_0p5", "0.5"),
            ("isospin_sea_d_over_u_1p0", "1.0"),
        ):
            du = flint.arb(d_over_u_str)
            ratio_np = (flint.arb(1) + flint.arb(4) * du) / (flint.arb(4) + du)
            nachtmann_scan[label] = {
                "d_over_u": d_over_u_str,
                "F2n_over_F2p": _arb_str(ratio_np),
                "within_nachtmann_quarter_to_four": bool(flint.arb("0.25") <= ratio_np <= flint.arb(4)),
            }

        # Gottfried sum rule
        IG_sym = flint.arb(1) / flint.arb(3)
        IG_nmc_val = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["Gottfried_NMC94"]["val"])
        IG_nmc_unc = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["Gottfried_NMC94"]["unc"])
        pull_IG_sym_vs_nmc = (IG_sym - IG_nmc_val) / IG_nmc_unc
        # Exact Lean theorem inversion: dbar - ubar = (3/2) * (1/3 - I_G) = (1 - 3 I_G) / 2
        dbar_minus_ubar_from_NMC = (flint.arb(1) - flint.arb(3) * IG_nmc_val) / flint.arb(2)
        dbar_minus_ubar_unc = (flint.arb(3) / flint.arb(2)) * IG_nmc_unc
        e866_val = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["E866_NuSea_dbar_minus_ubar"]["val"])
        e866_unc = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["E866_NuSea_dbar_minus_ubar"]["unc"])
        pull_NMC_vs_E866 = (dbar_minus_ubar_from_NMC - e866_val) / (dbar_minus_ubar_unc * dbar_minus_ubar_unc + e866_unc * e866_unc).sqrt()

        # 5/18 isoscalar structure-function ratio (fractional vs integer quark charges)
        R_518_frac = flint.arb(5) / flint.arb(18)
        R_518_int = flint.arb(1) / flint.arb(2)
        # With 5% strange sea f_s = S / F2nuN = 0.05 (C = 0): (5 - 3 f_s) / 18
        R_518_strange5pct = (flint.arb(5) - flint.arb(3) * flint.arb("0.05")) / flint.arb(18)
        f2_exp_val = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["F2_eN_over_nuN_CDHSW_NMC"]["val"])
        f2_exp_unc = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["F2_eN_over_nuN_CDHSW_NMC"]["unc"])
        pull_518_frac = (R_518_frac - f2_exp_val) / f2_exp_unc
        pull_518_int = (R_518_int - f2_exp_val) / f2_exp_unc

        # 7. Independent 105-dps mpmath cross-check (using exact same raw high-dps inputs!)
        as3_mp = mp.mpf(as_Q2_3p0_str)
        as34_mp = mp.mpf(as_34GeV.str(FLINT_DPS, radius=False))
        as8_mp = mp.mpf(as_8GeV.str(FLINT_DPS, radius=False))
        z3_mp = mp.zeta(3)
        z5_mp = mp.zeta(5)

        a3_mp = as3_mp / mp.pi
        c2_gls_mp = -mp.mpf(55) / 12 + mp.mpf(3) / 3
        c3_ns_mp = (
            -mp.mpf(13841) / 216
            - mp.mpf(44) / 9 * z3_mp
            + mp.mpf(55) / 2 * z5_mp
            + (mp.mpf(10339) / 1296 + mp.mpf(61) / 54 * z3_mp - mp.mpf(5) / 3 * z5_mp) * 3
            - mp.mpf(115) / 648 * 9
        )
        c3_sing_mp = -(mp.mpf(55) / 72 - mp.mpf(5) / 3 * z3_mp)
        S_GLS_mp = mp.mpf(3) * (1 - a3_mp + c2_gls_mp * a3_mp**2 + (c3_ns_mp + c3_sing_mp) * a3_mp**3)

        K_DY_mp = 1 + (mp.mpf(4) / 3) * (as8_mp / (2 * mp.pi)) * (4 * mp.pi**2 / 3 + 1)

        a34_mp = as34_mp / mp.pi
        c2_r5_mp = (mp.mpf(365) / 24 - 11 * z3_mp) - (mp.mpf(11) / 12 - mp.mpf(2) / 3 * z3_mp) * 5
        c3_r5_ns_mp = (
            (mp.mpf(87029) / 288 - mp.mpf(121) / 48 * mp.pi**2 - mp.mpf(1103) / 4 * z3_mp + mp.mpf(275) / 6 * z5_mp)
            - (mp.mpf(7847) / 216 - mp.mpf(11) / 36 * mp.pi**2 - mp.mpf(262) / 9 * z3_mp + mp.mpf(25) / 9 * z5_mp) * 5
            + (mp.mpf(151) / 162 - mp.mpf(1) / 108 * mp.pi**2 - mp.mpf(19) / 27 * z3_mp) * 25
        )
        c3_r5_sing_mp = (mp.mpf(1) / 11) * (mp.mpf(55) / 216 - mp.mpf(5) / 9 * z3_mp)
        R_34_mp = (mp.mpf(11) / 3) * (1 + a34_mp + c2_r5_mp * a34_mp**2 + (c3_r5_ns_mp + c3_r5_sing_mp) * a34_mp**3)

        r_sea_mp = (3 * mp.mpf("0.504") - 1) / (3 - mp.mpf("0.504"))

        max_flint_mp_diff = max(
            abs(mp.mpf(S_GLS_3L.str(FLINT_DPS, radius=False)) - S_GLS_mp) / abs(S_GLS_mp),
            abs(mp.mpf(K_DY_NLO_Nc3.str(FLINT_DPS, radius=False)) - K_DY_mp) / abs(K_DY_mp),
            abs(mp.mpf(R_34_Nc3.str(FLINT_DPS, radius=False)) - R_34_mp) / abs(R_34_mp),
            abs(mp.mpf(r_sea_extracted.str(FLINT_DPS, radius=False)) - r_sea_mp) / abs(r_sea_mp),
        )

        # 8. Build Witness & Assertions
        wb = WitnessBuilder(
            "drell-yan-color-duality-and-callan-gross-dis-bridge",
            engine="mpmath",
            output_dir=str(HERE),
        )
        wb.set_output_dps(OUT_DPS)

        wb.add_assertion(
            "sympy_all_stage_t2_identities_exact_zero_defect",
            computed="1" if all(v == "0" for v in sym.values()) else "0",
            expected="1",
            tolerance="0",
            source="Exact SymPy symbolic verification of all 10 Stage-T2 Wave-35 identities",
        )
        wb.add_assertion(
            "color_duality_product_and_ninefold_ratio_110dps",
            computed=_arb_str(max(color_prod_res, abs(color_ratio_Nc3 - flint.arb(9)), abs(color_ratio_Nc1 - flint.arb(1))), 24),
            expected="0",
            tolerance="1e-110",
            source="DrellYanColorDualityAndCallanGrossDISBridge.ee_drell_yan_nc_squared_ratio",
        )
        wb.add_assertion(
            "nc3_passes_and_nc1_excluded_in_opposite_directions_ee_vs_drell_yan",
            computed="1"
            if bool(
                abs(pull_R_Nc3) < flint.arb(1)
                and pull_R_Nc1 < flint.arb(-50)
                and abs(pull_DY_Nc3) < flint.arb("0.1")
                and pull_DY_Nc1 > flint.arb(10)
            )
            else "0",
            expected="1",
            tolerance="0",
            source="DrellYanColorDualityAndCallanGrossDISBridge.ee_drell_yan_opposite_monotonicity_in_nc",
        )
        wb.add_assertion(
            "gls_3loop_sum_rule_within_0p5sigma_CCFR",
            computed=_arb_str(max(abs(pull_GLS_98), abs(pull_GLS_93)), 12),
            expected="0",
            tolerance="0.5",
            source="QOU 4L alpha_s(Q^2=3 GeV^2) GLS 3L sum rule vs CCFR 1993 & 1998",
        )
        wb.add_assertion(
            "neutrino_antinu_ratio_within_valence_sea_window_and_inversion_110dps",
            computed="1"
            if bool(
                rho_pure_valence < rho_exp_val < flint.arb(1)
                and rho_roundtrip_res < flint.arb(10) ** (-110)
                and flint.arb("0.20") < r_sea_extracted < flint.arb("0.21")
            )
            else "0",
            expected="1",
            tolerance="0",
            source="DrellYanColorDualityAndCallanGrossDISBridge.neutrino_antinu_ratio_bounds",
        )
        wb.add_assertion(
            "nachtmann_envelope_all_benchmarks_within_quarter_to_four",
            computed="1" if all(v["within_nachtmann_quarter_to_four"] for v in nachtmann_scan.values()) else "0",
            expected="1",
            tolerance="0",
            source="DrellYanColorDualityAndCallanGrossDISBridge.nachtmann_quark_charge_envelope",
        )
        wb.add_assertion(
            "gottfried_nmc_deficit_matches_e866_dbar_minus_ubar_within_1sigma",
            computed=_arb_str(abs(pull_NMC_vs_E866), 12),
            expected="0",
            tolerance="1.0",
            source="DrellYanColorDualityAndCallanGrossDISBridge.gottfried_sum_rule_sea_asymmetry_criterion",
        )
        wb.add_assertion(
            "five_eighteenths_fractional_charges_pass_and_integer_excluded_25sigma",
            computed="1"
            if bool(abs(pull_518_frac) < flint.arb("0.1") and pull_518_int > flint.arb(25))
            else "0",
            expected="1",
            tolerance="0",
            source="DrellYanColorDualityAndCallanGrossDISBridge.fractional_vs_integer_quark_charge_ratio",
        )
        wb.add_assertion(
            "flint_115dps_vs_mpmath_105dps_crosscheck",
            computed=mp.nstr(max_flint_mp_diff, 24),
            expected="0",
            tolerance="1e-95",
            source="Independent 115-dps FLINT arb vs 105-dps mpmath cross-check",
        )

        f29w4_p2 = json.loads(
            (HERE / "qou-substrate-hadronic-qcd-continuum-bridge.witness.json").read_text("utf-8")
        )["data"]["pillar2_dirac_longitudinal_and_color_duality_85dps"]
        f29w4_rl_diff = abs(R_CG_ns_Q2_10p0 - flint.arb(f29w4_p2["R_L_n2_Q2_10GeV2_QOU"]))
        wb.add_assertion(
            "f29_wave4_discrete_substrate_dirac_nlo_crosscheck_below_1e_minus_80",
            computed=_arb_str(f29w4_rl_diff, 12),
            expected="0",
            tolerance="1e-80",
            source="QOU.StandardModel.QOUSubstrateHadronicQCDContinuumBridge (F29 Wave-4 discrete-substrate spin-1/2 Dirac law)",
        )

        elapsed_ms = int((time.monotonic() - t0) * 1000)

        payload: dict[str, Any] = {
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "f29_wave4_discrete_substrate_provenance": {
                "witness": "computations/standard_model/qou-substrate-hadronic-qcd-continuum-bridge.witness.json",
                "lean_module": "QOU.StandardModel.QOUSubstrateHadronicQCDContinuumBridge",
                "R_L_n2_Q2_10GeV2_abs_diff": _arb_str(f29w4_rl_diff, 12),
            },
            "selected": "none",
            "lean_module": "QOU.StandardModel.DrellYanColorDualityAndCallanGrossDISBridge",
            "precision": {
                "flint_dps": FLINT_DPS,
                "mpmath_crosscheck_dps": WORK_DPS,
                "output_dps": OUT_DPS,
                "max_flint_vs_mpmath_rel_diff": mp.nstr(max_flint_mp_diff, 24),
                "color_duality_product_residual": _arb_str(color_prod_res, 24),
                "neutrino_inversion_residual": _arb_str(rho_roundtrip_res, 24),
                "elapsed_ms": elapsed_ms,
            },
            "sympy_stage_t2_defects": sym,
            "upstream_qou_zero_fit_qcd_inputs_85dps": {
                "q0_proton": _arb_str(q0),
                "alpha_s_MZ_QOU": _arb_str(as_MZ),
                "alpha_s_34GeV_nf5": _arb_str(as_34GeV),
                "alpha_s_8GeV_nf5": _arb_str(as_8GeV),
                "alpha_s_Q2_10GeV2_nf3": _arb_str(as_Q2_10p0),
                "alpha_s_Q2_3GeV2_nf3": _arb_str(as_Q2_3p0),
            },
            "drell_yan_vs_ee_color_duality_85dps": {
                "R_tree_Nc3": _arb_str(R_tree_Nc3),
                "D_DY_tree_Nc3": _arb_str(D_tree_Nc3),
                "duality_ratio_Nc3": _arb_str(color_ratio_Nc3, 24),
                "duality_ratio_Nc1": _arb_str(color_ratio_Nc1, 24),
                "R_34GeV_3L_Nc3": _arb_str(R_34_Nc3),
                "R_34GeV_Nc1": _arb_str(R_34_Nc1),
                "pull_R_34GeV_Nc3_sigma": _arb_str(pull_R_Nc3, 12),
                "pull_R_34GeV_Nc1_sigma": _arb_str(pull_R_Nc1, 12),
                "K_DY_NLO_DIS_8GeV_Nc3": _arb_str(K_DY_NLO_Nc3),
                "DY_norm_Nc3": _arb_str(DY_norm_Nc3, 12),
                "DY_norm_Nc1": _arb_str(DY_norm_Nc1),
                "pull_DY_Nc3_sigma": _arb_str(pull_DY_Nc3, 12),
                "pull_DY_Nc1_sigma": _arb_str(pull_DY_Nc1, 12),
            },
            "gls_and_callan_gross_nlo_85dps": {
                "S_GLS_3L_Q2_3p0": _arb_str(S_GLS_3L),
                "C_GLS_3L_ns_Q2_3p0": _arb_str(C_GLS_3L_ns),
                "pull_GLS_CCFR98_sigma": _arb_str(pull_GLS_98, 12),
                "pull_GLS_CCFR93_sigma": _arb_str(pull_GLS_93, 12),
                "Callan_Gross_R_ns_n2_Q2_3p0": _arb_str(R_CG_ns_Q2_3p0),
                "Callan_Gross_R_ns_n2_Q2_10p0": _arb_str(R_CG_ns_Q2_10p0),
                "Callan_Gross_R_ns_n2_MZ": _arb_str(R_CG_ns_MZ),
            },
            "neutrino_antinu_valence_and_sea_85dps": {
                "rho_pure_valence_r0": _arb_str(rho_pure_valence),
                "r_Qbar_over_Q_extracted": _arb_str(r_sea_extracted),
                "sea_momentum_share_Qbar_over_QplusQbar": _arb_str(sea_momentum_share),
                "pull_exp_above_pure_valence_sigma": _arb_str(pull_valence_vs_exp, 12),
            },
            "nachtmann_gottfried_and_five_eighteenths_85dps": {
                "nachtmann_scan": nachtmann_scan,
                "Gottfried_symmetric_baseline": _arb_str(IG_sym),
                "pull_Gottfried_sym_vs_NMC94_sigma": _arb_str(pull_IG_sym_vs_nmc, 12),
                "dbar_minus_ubar_from_NMC": _arb_str(dbar_minus_ubar_from_NMC, 24),
                "dbar_minus_ubar_from_NMC_unc": _arb_str(dbar_minus_ubar_unc, 12),
                "pull_NMC_vs_E866_dbar_minus_ubar_sigma": _arb_str(pull_NMC_vs_E866, 12),
                "five_eighteenths_fractional": _arb_str(R_518_frac),
                "five_eighteenths_with_5pct_strange": _arb_str(R_518_strange5pct),
                "integer_charge_half": _arb_str(R_518_int),
                "pull_518_fractional_sigma": _arb_str(pull_518_frac, 12),
                "pull_integer_charge_sigma": _arb_str(pull_518_int, 12),
            },
            "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
        }

        print(f"=== Lean Wave 35: Drell-Yan 1/N_c Duality, Callan-Gross & DIS Sum Rules ({elapsed_ms} ms) ===")
        print(
            f"Color Duality (Nc=3 vs Nc=1): R(34 GeV)={_arb_str(R_34_Nc3, 6)} ({_arb_str(pull_R_Nc3, 5)}s) vs Nc=1 {_arb_str(R_34_Nc1, 5)} ({_arb_str(pull_R_Nc1, 5)}s) | "
            f"DY K_NLO(8 GeV)={_arb_str(K_DY_NLO_Nc3, 5)}, Nc=1 norm={_arb_str(DY_norm_Nc1, 5)} ({_arb_str(pull_DY_Nc1, 5)}s)"
        )
        print(
            f"GLS 3L (Q^2=3): S_GLS={_arb_str(S_GLS_3L, 6)} (CCFR98 {_arb_str(pull_GLS_98, 5)}s, CCFR93 {_arb_str(pull_GLS_93, 5)}s) | "
            f"Callan-Gross R_ns(n=2, Q^2=10)={_arb_str(R_CG_ns_Q2_10p0, 5)}"
        )
        print(
            f"Neutrino ratio 0.504 -> r=Qbar/Q={_arb_str(r_sea_extracted, 6)} (sea share {_arb_str(sea_momentum_share * flint.arb(100), 5)}%, {_arb_str(pull_valence_vs_exp, 5)}s above valence 1/3)"
        )
        print(
            f"Gottfried NMC -> int(dbar-ubar)={_arb_str(dbar_minus_ubar_from_NMC, 5)} +/- {_arb_str(dbar_minus_ubar_unc, 4)} (vs E866 0.118 +/- 0.012: {_arb_str(pull_NMC_vs_E866, 5)}s)"
        )
        print(
            f"5/18 Structure Ratio: frac={_arb_str(R_518_frac, 6)} ({_arb_str(pull_518_frac, 5)}s) vs int=0.500 ({_arb_str(pull_518_int, 5)}s)"
        )
        print(f"FLINT vs mpmath max rel diff: {mp.nstr(max_flint_mp_diff, 8)}")
        for a in wb.assertions:
            if not a.passed:
                print("FAILED:", a.name, "computed=", a.computed, "expected=", a.expected, "tol=", a.tolerance)
        print(f"All passed = {all(a.passed for a in wb.assertions)} ({len(wb.assertions)} assertions)")

        if not args.no_write_witness:
            out_path = wb.save(payload)
            print(f"Witness written to {out_path}")


if __name__ == "__main__":
    main()
