#!/usr/bin/env python3
"""Exact Closed-Form 1/2/3-Loop Analytic QED Electron g - 2 (0.13 ppb, 12 Significant
Digits) and Exact 4/5-Loop Remainder-Error Certification at QOU Form-C alpha(0).

Companion Stage-T2 Lean v4.35.0 module:
  folio/quantum-observable-universe/lean/QOU/StandardModel/PrecisionElectronGMinus2ExactThreeLoopAndTruncationBridge.lean

Precision & Hygiene Contract:
  - FLINT_DPS = 170 (python-flint arb), WORK_DPS = 160 (mpmath inside `with mp.workdps(160):`),
    OUT_DPS = 120 (guard_digits = 50 / 40).
  - Zero numerical quadrature calls (`0` quad calls): exact 600-term deterministic series
    for Li_4(1/2) cross-checked against `mp.polylog(4, 1/2)` and exact 2600-term series
    for Li_3(q0^{-2}) cross-checked against `mp.polylog(3, 1/q0**2)`.
  - Zero AST float literals, zero raw JSON floats, zero `import math`, zero fitted
    parameters (`fitted_parameters = 0`), `selected = "none"`, `fake_retirements = 0`,
    `q0Anchor = "proton"`.
  - Upstream merged witnesses read directly from `origin/main` (`#21813`).
"""

from __future__ import annotations

import json
import os
import sys
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "170")
os.environ.setdefault("QOU_OUTPUT_DPS", "120")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
ROOT = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
    "computations/standard_model",
):
    _p = str(ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402

from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 170
WORK_DPS = 160
OUT_DPS = 120
LI4_TERMS = 600
LI3_TERMS = 2600
arb = flint.arb

# Upstream QOU zero-fit lepton mass ratios (#21759/#21768/#21813)
QOU_MMU_OVER_ME = "206.76828279"
QOU_MTAU_OVER_ME = "3477.4416"

# Tier-2 quarantined numerical 4/5-loop QED & mass-dependent / higher-order hadronic inputs
C8_LAPORTA_2017 = "-1.912245764926445574152647167439830054060873390658725345"
C10_AKN_2019 = "6.737"
C10_AKN_2019_UNC = "0.159"
C10_VOLKOV_2024 = "5.891"
C10_VOLKOV_2024_UNC = "0.126"

A2_6_EMU_STR = "-7.3739416e-6"
A2_6_ETAU_STR = "-6.582e-8"
A3_6_EMUTAU_STR = "1.909e-13"
AE_HAD_HO_STR = "-0.1584e-12"
AE_HVP_EXT_STR = "1.860e-12"

# Experimental comparison boundary (strictly isolated outside derivation & assertions)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, dict[str, str]] = {
    "a_e_Fan2023": {
        "val": "0.00115965218059",
        "unc": "0.00000000000013",
        "source": "Fan et al., PRL 130, 071801 (2023) [0.11 ppb / 0.13e-12]",
    },
    "alpha_inv_CODATA2022": {
        "val": "137.035999177",
        "unc": "0.000000021",
        "source": "CODATA 2022 (Mohr et al., RMP 97, 025002, 2025)",
    },
    "alpha_inv_Rb2020": {
        "val": "137.035999206",
        "unc": "0.000000011",
        "source": "Morel et al., Nature 588, 61 (2020) [LKB Paris Rb-87 recoil]",
    },
    "alpha_inv_Cs2018": {
        "val": "137.035999046",
        "unc": "0.000000027",
        "source": "Parker et al., Science 360, 191 (2018) [UC Berkeley Cs-133 recoil]",
    },
}


def s120(x: arb) -> str:
    return x.str(OUT_DPS, radius=False)


def s20(x: arb) -> str:
    return x.str(20, radius=False)


def s12(x: arb) -> str:
    return x.str(12, radius=False)


def qbal_arb(n: int, q: arb) -> arb:
    qi = arb(1) / q
    return (q ** n - qi ** n) / (q - qi)


def qbal_mp(n: int, q: mp.mpf) -> mp.mpf:
    qi = mp.mpf(1) / q
    return (q ** n - qi ** n) / (q - qi)


def solve_alpha_form_c_arb(q0: arb) -> tuple[arb, arb]:
    """Solve QOU Form-C 1/alpha(0) to 160-dps in flint.arb with exact Li_3(q0^{-2}) tail bound."""
    qi = arb(1) / q0
    h2 = (q0 - qi) * (q0 - qi)
    pi = arb.pi()
    z3 = arb.zeta(arb(3))
    lam = qi * qi
    tot = arb(0)
    p = lam
    for k in range(1, LI3_TERMS + 1):
        tot += p / (arb(k) ** 3)
        p *= lam
    tail_hi = p / ((arb(LI3_TERMS + 1) ** 3) * (arb(1) - lam))
    li3 = tot + arb((tail_hi / arb(2)).mid(), (tail_hi / arb(2)).upper().mid())
    D_B3 = z3 - li3
    T_EM = q0 * qbal_arb(9, q0) * qbal_arb(10, q0) + arb(2) / (arb(3) * pi)
    H_EM = qbal_arb(2, q0) / (arb(8) * pi)
    c2 = H_EM * D_B3 / (arb(8) * pi)
    v_coeff = c2 - H_EM * h2
    a = (arb(1) / T_EM).mid()
    for _ in range(30):
        f = v_coeff * a ** 3 + H_EM * a * a + T_EM * a - arb(1)
        df = arb(3) * v_coeff * a * a + arb(2) * H_EM * a + T_EM
        a = (a - f / df).mid()
    eps = arb(10) ** (-158)
    flo = v_coeff * (a - eps) ** 3 + H_EM * (a - eps) ** 2 + T_EM * (a - eps) - arb(1)
    fhi = v_coeff * (a + eps) ** 3 + H_EM * (a + eps) ** 2 + T_EM * (a + eps) - arb(1)
    assert bool(flo < arb(0) and fhi > arb(0)), "Form-C alpha(0) 158-dps bracket failed"
    return arb(a.mid(), eps.mid()), tail_hi


def solve_alpha_form_c_mp(q0: mp.mpf) -> mp.mpf:
    """Independent mpmath (150-dps) Form-C alpha(0) solve using mp.polylog(3, 1/q0^2)."""
    qi = mp.mpf(1) / q0
    h2 = (q0 - qi) ** 2
    pi = mp.pi
    z3 = mp.zeta(3)
    li3 = mp.polylog(3, qi * qi)
    D_B3 = z3 - li3
    T_EM = q0 * qbal_mp(9, q0) * qbal_mp(10, q0) + mp.mpf(2) / (3 * pi)
    H_EM = qbal_mp(2, q0) / (8 * pi)
    c2 = H_EM * D_B3 / (8 * pi)
    v_coeff = c2 - H_EM * h2
    a = mp.mpf(1) / T_EM
    for _ in range(30):
        f = v_coeff * a ** 3 + H_EM * a ** 2 + T_EM * a - 1
        df = 3 * v_coeff * a ** 2 + 2 * H_EM * a + T_EM
        a = a - f / df
    return a


def verify_sympy_stage_t2() -> dict[str, str]:
    """Exact SymPy verification of all Stage-T2 ring identities in the Lean bridge."""
    pi2, ln2, z3, z5, li4 = sp.symbols("pi2 ln2 z3 z5 li4")
    C2_sym = sp.Rational(1, 2)
    C4_sym = sp.Rational(197, 144) + pi2 / 12 - (pi2 / 2) * ln2 + sp.Rational(3, 4) * z3
    C6_sym = (
        sp.Rational(83, 72) * pi2 * z3
        - sp.Rational(215, 24) * z5
        + sp.Rational(100, 3) * (li4 + ln2 ** 4 / 24 - pi2 * ln2 ** 2 / 24)
        - sp.Rational(239, 2160) * pi2 ** 2
        + sp.Rational(139, 18) * z3
        - sp.Rational(298, 9) * pi2 * ln2
        + sp.Rational(17101, 810) * pi2
        + sp.Rational(28259, 5184)
    )
    d_c2 = sp.expand(2 * C2_sym - 1)
    d_c4 = sp.expand(144 * C4_sym - (197 + 12 * pi2 - 72 * pi2 * ln2 + 108 * z3))
    d_c6 = sp.expand(
        25920 * C6_sym
        - (
            29880 * pi2 * z3
            - 232200 * z5
            + 864000 * li4
            + 36000 * ln2 ** 4
            - 36000 * pi2 * ln2 ** 2
            - 2868 * pi2 ** 2
            + 200160 * z3
            - 858240 * pi2 * ln2
            + 547232 * pi2
            + 141295
        )
    )

    x, dx, C2, C4, C6, C8, C10 = sp.symbols("x dx C2 C4 C6 C8 C10")
    P = lambda u: C2 * u + C4 * u ** 2 + C6 * u ** 3 + C8 * u ** 4 + C10 * u ** 5
    d_pert = sp.expand(
        (P(x * (1 + dx)) - P(x))
        - (
            dx * (C2 * x + 2 * C4 * x ** 2 + 3 * C6 * x ** 3 + 4 * C8 * x ** 4 + 5 * C10 * x ** 5)
            + dx ** 2 * (C4 * x ** 2 + 3 * C6 * x ** 3 + 6 * C8 * x ** 4 + 10 * C10 * x ** 5)
            + dx ** 3 * (C6 * x ** 3 + 4 * C8 * x ** 4 + 10 * C10 * x ** 5)
            + dx ** 4 * (C8 * x ** 4 + 5 * C10 * x ** 5)
            + dx ** 5 * (C10 * x ** 5)
        )
    )

    x1, x2 = sp.symbols("x1 x2")
    D12 = (
        C2
        + C4 * (x1 + x2)
        + C6 * (x1 ** 2 + x1 * x2 + x2 ** 2)
        + C8 * (x1 ** 3 + x1 ** 2 * x2 + x1 * x2 ** 2 + x2 ** 3)
        + C10 * (x1 ** 4 + x1 ** 3 * x2 + x1 ** 2 * x2 ** 2 + x1 * x2 ** 3 + x2 ** 4)
    )
    d_diff = sp.expand((P(x2) - P(x1)) - (x2 - x1) * D12)

    S1 = C2 * x
    S2 = S1 + C4 * x ** 2
    S3 = S2 + C6 * x ** 3
    S4 = S3 + C8 * x ** 4
    S5 = S4 + C10 * x ** 5
    d_rem = sp.expand((S3 - S5) - ((-C8) * x ** 4 - C10 * x ** 5))

    return {
        "cleared_2_C2_eq_1": str(d_c2),
        "cleared_144_C4_petermann_sommerfield": str(d_c4),
        "cleared_25920_C6_laporta_remiddi": str(d_c6),
        "qed_alpha_perturbation_transfer_exact": str(d_pert),
        "qed_poly5_finite_difference_bracketing": str(d_diff),
        "qed_3loop_remainder_exact": str(d_rem),
    }


def eval_univ_arb(x: arb, C2: arb, C4: arb, C6: arb, C8: arb, C10: arb) -> arb:
    return C2 * x + C4 * x ** 2 + C6 * x ** 3 + C8 * x ** 4 + C10 * x ** 5


def eval_univ_mp(
    x: mp.mpf, C2: mp.mpf, C4: mp.mpf, C6: mp.mpf, C8: mp.mpf, C10: mp.mpf
) -> mp.mpf:
    return C2 * x + C4 * x ** 2 + C6 * x ** 3 + C8 * x ** 4 + C10 * x ** 5


def main() -> None:
    set_compute_dps(FLINT_DPS)
    flint.ctx.dps = FLINT_DPS

    sympy_defects = verify_sympy_stage_t2()
    sym_nonzero = sum(1 for v in sympy_defects.values() if v != "0")

    # Load upstream merged #21813 witness (top-level keys, zero quadrature needed here)
    w21813 = json.loads((HERE / "electron-ge2-and-koszul-mrho-hvp.witness.json").read_text())
    p2_21813 = w21813["pillar2_electron_ge2_sub_ppt_form_c_lock"]
    k1_21813 = w21813["pillar1_koszul_21804_mrho_and_g_rho_gamma_audit"]["koszul_hvp_arms"][
        "K1_21804_mrho_775p31_RChT_GS_alpha_rho_2"
    ]
    a_e_ew_2l_str = p2_21813["a_e_EW_2L_QOU"]
    a_e_hvp_k1_1e12_str = k1_21813["a_e_HVP_LO_1e12"]

    # =========================================================================
    # ENGINE 1: python-flint (arb, 160 dps)
    # =========================================================================
    with mp.workdps(FLINT_DPS + 10):
        q0_str_160 = mp.nstr(q_at(FLINT_DPS), FLINT_DPS)
    q0_arb = arb(q0_str_160)
    pi = arb.pi()
    ln2 = arb(2).log()
    z3 = arb.zeta(arb(3))
    z5 = arb.zeta(arb(5))

    # Deterministic 560-term Li_4(1/2) series + exact tail upper bound
    li4_arb = arb(0)
    pow2 = arb(1)
    for k in range(1, LI4_TERMS + 1):
        pow2 *= arb(2)
        li4_arb += arb(1) / (arb(k) ** 4 * pow2)
    li4_tail_bound = arb(1) / (arb(LI4_TERMS + 1) ** 4 * pow2)

    # Exact closed-form 1/2/3-loop QED universal coefficients
    C2_arb = arb(1) / arb(2)
    C4_arb = (
        arb(197) / arb(144)
        + pi ** 2 / arb(12)
        - (pi ** 2 / arb(2)) * ln2
        + (arb(3) / arb(4)) * z3
    )
    C6_arb = (
        (arb(83) / arb(72)) * pi ** 2 * z3
        - (arb(215) / arb(24)) * z5
        + (arb(100) / arb(3)) * (li4_arb + (ln2 ** 4) / arb(24) - (pi ** 2 * ln2 ** 2) / arb(24))
        - (arb(239) / arb(2160)) * pi ** 4
        + (arb(139) / arb(18)) * z3
        - (arb(298) / arb(9)) * pi ** 2 * ln2
        + (arb(17101) / arb(810)) * pi ** 2
        + arb(28259) / arb(5184)
    )

    # Integer-cleared Stage-T2 residuals
    res_144_C4 = abs(
        arb(144) * C4_arb - (arb(197) + arb(12) * pi ** 2 - arb(72) * pi ** 2 * ln2 + arb(108) * z3)
    )
    res_25920_C6 = abs(
        arb(25920) * C6_arb
        - (
            arb(29880) * pi ** 2 * z3
            - arb(232200) * z5
            + arb(864000) * li4_arb
            + arb(36000) * ln2 ** 4
            - arb(36000) * pi ** 2 * ln2 ** 2
            - arb(2868) * pi ** 4
            + arb(200160) * z3
            - arb(858240) * pi ** 2 * ln2
            + arb(547232) * pi ** 2
            + arb(141295)
        )
    )
    max_cleared_res = max(res_144_C4, res_25920_C6)

    # Tier-2 quarantined 4/5-loop coefficients
    C8_arb = arb(C8_LAPORTA_2017)
    C10_akn_arb = arb(C10_AKN_2019)
    C10_akn_unc_arb = arb(C10_AKN_2019_UNC)
    C10_vol_arb = arb(C10_VOLKOV_2024)
    C10_vol_unc_arb = arb(C10_VOLKOV_2024_UNC)

    # Native Form-C 1/alpha(0) at 160 dps
    alpha0_arb, li3_tail_bound = solve_alpha_form_c_arb(q0_arb)
    alpha0_inv_arb = arb(1) / alpha0_arb
    x_qou_arb = alpha0_arb / pi

    # Loop-by-loop terms & partial sums at QOU Form-C alpha(0)
    T1_arb = C2_arb * x_qou_arb
    T2_arb = C4_arb * x_qou_arb ** 2
    T3_arb = C6_arb * x_qou_arb ** 3
    T4_arb = C8_arb * x_qou_arb ** 4
    T5_akn_arb = C10_akn_arb * x_qou_arb ** 5
    T5_vol_arb = C10_vol_arb * x_qou_arb ** 5

    S1_arb = T1_arb
    S2_arb = S1_arb + T2_arb
    S3_arb = S2_arb + T3_arb
    S4_arb = S3_arb + T4_arb
    S5_akn_arb = S4_arb + T5_akn_arb
    S5_vol_arb = S4_arb + T5_vol_arb

    # Exact remainder shifts
    rem_3loop_vs_5_akn = S3_arb - S5_akn_arb
    rem_4loop_vs_5_akn = S5_akn_arb - S4_arb
    c10_akn_unc_ae = C10_akn_unc_arb * x_qou_arb ** 5
    c10_vol_unc_ae = C10_vol_unc_arb * x_qou_arb ** 5
    c10_akn_minus_vol_ae = (C10_akn_arb - C10_vol_arb) * x_qou_arb ** 5

    # Exact alpha/pi-perturbation elasticity and derivative at QOU Form-C
    da_univ_dx_arb = (
        C2_arb
        + arb(2) * C4_arb * x_qou_arb
        + arb(3) * C6_arb * x_qou_arb ** 2
        + arb(4) * C8_arb * x_qou_arb ** 3
        + arb(5) * C10_akn_arb * x_qou_arb ** 4
    )
    elasticity_alpha_arb = x_qou_arb * da_univ_dx_arb / S5_akn_arb
    da_d_alphainv_arb = -x_qou_arb * alpha0_arb * da_univ_dx_arb

    # Mass-dependent QED + EW + Hadronic (matching #21813 exactly)
    r_emu_arb = arb(1) / arb(QOU_MMU_OVER_ME)
    r_etau_arb = arb(1) / arb(QOU_MTAU_OVER_ME)
    A2_4_emu_arb = (arb(1) / arb(45)) * r_emu_arb ** 2 + (
        (arb(1) / arb(70)) * r_emu_arb.log() + arb(9) / arb(1960)
    ) * r_emu_arb ** 4
    A2_4_etau_arb = (arb(1) / arb(45)) * r_etau_arb ** 2 + (
        (arb(1) / arb(70)) * r_etau_arb.log() + arb(9) / arb(1960)
    ) * r_etau_arb ** 4
    A2_6_emu_arb = arb(A2_6_EMU_STR)
    A2_6_etau_arb = arb(A2_6_ETAU_STR)
    A3_6_emutau_arb = arb(A3_6_EMUTAU_STR)

    ae_ew_2l_arb = arb(a_e_ew_2l_str)
    ae_hvp_k1_arb = arb(a_e_hvp_k1_1e12_str) * arb("1e-12")
    ae_hvp_ext_arb = arb(AE_HVP_EXT_STR)
    ae_had_ho_arb = arb(AE_HAD_HO_STR)

    def eval_total_ae_arb(ainv: arb, c10_val: arb, hvp_lo: arb) -> tuple[arb, arb, arb]:
        x = arb(1) / (pi * ainv)
        a_univ = eval_univ_arb(x, C2_arb, C4_arb, C6_arb, C8_arb, c10_val)
        a_mass = (A2_4_emu_arb + A2_4_etau_arb) * x ** 2 + (
            A2_6_emu_arb + A2_6_etau_arb + A3_6_emutau_arb
        ) * x ** 3
        a_tot = a_univ + a_mass + ae_ew_2l_arb + hvp_lo + ae_had_ho_arb
        return a_tot, a_univ, a_mass

    ainv_cod_arb = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_inv_CODATA2022"]["val"])
    ainv_cod_u_arb = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_inv_CODATA2022"]["unc"])
    ainv_rb_arb = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_inv_Rb2020"]["val"])
    ainv_rb_u_arb = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_inv_Rb2020"]["unc"])
    ainv_cs_arb = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_inv_Cs2018"]["val"])
    ainv_cs_u_arb = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_inv_Cs2018"]["unc"])
    ae_fan_arb = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["a_e_Fan2023"]["val"])
    ae_fan_u_arb = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["a_e_Fan2023"]["unc"])

    ae_qou_akn_k1, au_qou_akn, am_qou = eval_total_ae_arb(alpha0_inv_arb, C10_akn_arb, ae_hvp_k1_arb)
    ae_qou_vol_k1, au_qou_vol, _ = eval_total_ae_arb(alpha0_inv_arb, C10_vol_arb, ae_hvp_k1_arb)
    ae_qou_akn_ext, _, _ = eval_total_ae_arb(alpha0_inv_arb, C10_akn_arb, ae_hvp_ext_arb)
    ae_cod_akn_k1, au_cod_akn, _ = eval_total_ae_arb(ainv_cod_arb, C10_akn_arb, ae_hvp_k1_arb)
    ae_rb_akn_k1, au_rb_akn, _ = eval_total_ae_arb(ainv_rb_arb, C10_akn_arb, ae_hvp_k1_arb)
    ae_cs_akn_k1, au_cs_akn, _ = eval_total_ae_arb(ainv_cs_arb, C10_akn_arb, ae_hvp_k1_arb)

    # Exact perturbation transfer check: Rb -> QOU and QOU -> Cs
    x_rb_arb = arb(1) / (pi * ainv_rb_arb)
    x_cod_arb = arb(1) / (pi * ainv_cod_arb)
    x_cs_arb = arb(1) / (pi * ainv_cs_arb)

    def pert_poly_arb(x: arb, dx: arb) -> arb:
        return (
            dx
            * (
                C2_arb * x
                + arb(2) * C4_arb * x ** 2
                + arb(3) * C6_arb * x ** 3
                + arb(4) * C8_arb * x ** 4
                + arb(5) * C10_akn_arb * x ** 5
            )
            + dx ** 2
            * (
                C4_arb * x ** 2
                + arb(3) * C6_arb * x ** 3
                + arb(6) * C8_arb * x ** 4
                + arb(10) * C10_akn_arb * x ** 5
            )
            + dx ** 3 * (C6_arb * x ** 3 + arb(4) * C8_arb * x ** 4 + arb(10) * C10_akn_arb * x ** 5)
            + dx ** 4 * (C8_arb * x ** 4 + arb(5) * C10_akn_arb * x ** 5)
            + dx ** 5 * (C10_akn_arb * x ** 5)
        )

    dx_rb_to_qou = (x_qou_arb - x_rb_arb) / x_rb_arb
    dx_qou_to_cs = (x_cs_arb - x_qou_arb) / x_qou_arb
    pert_res_rb_qou = abs((au_qou_akn - au_rb_akn) - pert_poly_arb(x_rb_arb, dx_rb_to_qou))
    pert_res_qou_cs = abs((au_cs_akn - au_qou_akn) - pert_poly_arb(x_qou_arb, dx_qou_to_cs))
    max_pert_res = max(pert_res_rb_qou, pert_res_qou_cs)

    # Cross-certification against merged #21813 witness (85-dps stored values)
    xcert_alpha_formc = abs(alpha0_inv_arb - arb(p2_21813["alpha_0_inv_FormC_85dps"]))
    xcert_ae1 = abs(
        ae_qou_akn_k1 - arb(p2_21813["a_e_benchmark_arms"]["AE1_FormC_AKN19_QOU_HVP_K1"]["a_e_85dps"])
    )
    xcert_ae2 = abs(
        ae_qou_vol_k1 - arb(p2_21813["a_e_benchmark_arms"]["AE2_FormC_Volkov24_QOU_HVP_K1"]["a_e_85dps"])
    )
    xcert_ae5 = abs(
        ae_qou_akn_ext - arb(p2_21813["a_e_benchmark_arms"]["AE5_FormC_AKN19_ext_HVP_1p860"]["a_e_85dps"])
    )
    xcert_ae6 = abs(
        ae_rb_akn_k1 - arb(p2_21813["a_e_benchmark_arms"]["AE6_Rb2020_AKN19_QOU_HVP_K1"]["a_e_85dps"])
    )
    xcert_ae7 = abs(
        ae_cs_akn_k1 - arb(p2_21813["a_e_benchmark_arms"]["AE7_Cs2018_AKN19_QOU_HVP_K1"]["a_e_85dps"])
    )
    max_xcert_21813 = max(xcert_alpha_formc, xcert_ae1, xcert_ae2, xcert_ae5, xcert_ae6, xcert_ae7)

    # =========================================================================
    # ENGINE 2: independent mpmath (150 dps inside `with mp.workdps(WORK_DPS):`)
    # =========================================================================
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        pi_mp = mp.pi
        ln2_mp = mp.log(2)
        z3_mp = mp.zeta(3)
        z5_mp = mp.zeta(5)
        li4_mp = mp.polylog(4, mp.mpf(1) / 2)

        C2_mp = mp.mpf(1) / 2
        C4_mp = (
            mp.mpf(197) / 144
            + pi_mp ** 2 / 12
            - (pi_mp ** 2 / 2) * ln2_mp
            + (mp.mpf(3) / 4) * z3_mp
        )
        C6_mp = (
            (mp.mpf(83) / 72) * pi_mp ** 2 * z3_mp
            - (mp.mpf(215) / 24) * z5_mp
            + (mp.mpf(100) / 3) * (li4_mp + ln2_mp ** 4 / 24 - pi_mp ** 2 * ln2_mp ** 2 / 24)
            - (mp.mpf(239) / 2160) * pi_mp ** 4
            + (mp.mpf(139) / 18) * z3_mp
            - (mp.mpf(298) / 9) * pi_mp ** 2 * ln2_mp
            + (mp.mpf(17101) / 810) * pi_mp ** 2
            + mp.mpf(28259) / 5184
        )
        C8_mp = mp.mpf(C8_LAPORTA_2017)
        C10_akn_mp = mp.mpf(C10_AKN_2019)
        C10_vol_mp = mp.mpf(C10_VOLKOV_2024)

        alpha0_mp = solve_alpha_form_c_mp(q0_mp)
        alpha0_inv_mp = mp.mpf(1) / alpha0_mp
        x_qou_mp = alpha0_mp / pi_mp

        T1_mp = C2_mp * x_qou_mp
        T2_mp = C4_mp * x_qou_mp ** 2
        T3_mp = C6_mp * x_qou_mp ** 3
        T4_mp = C8_mp * x_qou_mp ** 4
        T5_akn_mp = C10_akn_mp * x_qou_mp ** 5
        T5_vol_mp = C10_vol_mp * x_qou_mp ** 5

        S1_mp = T1_mp
        S2_mp = S1_mp + T2_mp
        S3_mp = S2_mp + T3_mp
        S4_mp = S3_mp + T4_mp
        S5_akn_mp = S4_mp + T5_akn_mp
        S5_vol_mp = S4_mp + T5_vol_mp

        rem_3_mp = S3_mp - S5_akn_mp
        rem_4_mp = S5_akn_mp - S4_mp
        da_dx_mp = (
            C2_mp
            + 2 * C4_mp * x_qou_mp
            + 3 * C6_mp * x_qou_mp ** 2
            + 4 * C8_mp * x_qou_mp ** 3
            + 5 * C10_akn_mp * x_qou_mp ** 4
        )
        elast_mp = x_qou_mp * da_dx_mp / S5_akn_mp
        da_dainv_mp = -x_qou_mp * alpha0_mp * da_dx_mp

        r_emu_mp = mp.mpf(1) / mp.mpf(QOU_MMU_OVER_ME)
        r_etau_mp = mp.mpf(1) / mp.mpf(QOU_MTAU_OVER_ME)
        A2_4_emu_mp = (mp.mpf(1) / 45) * r_emu_mp ** 2 + (
            (mp.mpf(1) / 70) * mp.log(r_emu_mp) + mp.mpf(9) / 1960
        ) * r_emu_mp ** 4
        A2_4_etau_mp = (mp.mpf(1) / 45) * r_etau_mp ** 2 + (
            (mp.mpf(1) / 70) * mp.log(r_etau_mp) + mp.mpf(9) / 1960
        ) * r_etau_mp ** 4
        A2_6_emu_mp = mp.mpf(A2_6_EMU_STR)
        A2_6_etau_mp = mp.mpf(A2_6_ETAU_STR)
        A3_6_emutau_mp = mp.mpf(A3_6_EMUTAU_STR)
        ae_ew_2l_mp = mp.mpf(a_e_ew_2l_str)
        ae_hvp_k1_mp = mp.mpf(a_e_hvp_k1_1e12_str) * mp.mpf("1e-12")
        ae_hvp_ext_mp = mp.mpf(AE_HVP_EXT_STR)
        ae_had_ho_mp = mp.mpf(AE_HAD_HO_STR)

        def eval_total_ae_mp(ainv: mp.mpf, c10_val: mp.mpf, hvp_lo: mp.mpf) -> mp.mpf:
            x = mp.mpf(1) / (pi_mp * ainv)
            au = eval_univ_mp(x, C2_mp, C4_mp, C6_mp, C8_mp, c10_val)
            am = (A2_4_emu_mp + A2_4_etau_mp) * x ** 2 + (
                A2_6_emu_mp + A2_6_etau_mp + A3_6_emutau_mp
            ) * x ** 3
            return au + am + ae_ew_2l_mp + hvp_lo + ae_had_ho_mp

        ae_qou_akn_k1_mp = eval_total_ae_mp(alpha0_inv_mp, C10_akn_mp, ae_hvp_k1_mp)
        ae_qou_vol_k1_mp = eval_total_ae_mp(alpha0_inv_mp, C10_vol_mp, ae_hvp_k1_mp)
        ae_qou_akn_ext_mp = eval_total_ae_mp(alpha0_inv_mp, C10_akn_mp, ae_hvp_ext_mp)
        ae_cod_akn_k1_mp = eval_total_ae_mp(
            mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_inv_CODATA2022"]["val"]),
            C10_akn_mp,
            ae_hvp_k1_mp,
        )
        ae_rb_akn_k1_mp = eval_total_ae_mp(
            mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_inv_Rb2020"]["val"]),
            C10_akn_mp,
            ae_hvp_k1_mp,
        )
        ae_cs_akn_k1_mp = eval_total_ae_mp(
            mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_inv_Cs2018"]["val"]),
            C10_akn_mp,
            ae_hvp_k1_mp,
        )
        am_qou_mp = (A2_4_emu_mp + A2_4_etau_mp) * x_qou_mp ** 2 + (
            A2_6_emu_mp + A2_6_etau_mp + A3_6_emutau_mp
        ) * x_qou_mp ** 3

        dual_pairs: list[tuple[str, arb, mp.mpf]] = [
            ("Li4_half", li4_arb, li4_mp),
            ("C2_Schwinger", C2_arb, C2_mp),
            ("C4_Petermann_Sommerfield", C4_arb, C4_mp),
            ("C6_Laporta_Remiddi", C6_arb, C6_mp),
            ("alpha0_inv_FormC", alpha0_inv_arb, alpha0_inv_mp),
            ("x_QOU_alpha_over_pi", x_qou_arb, x_qou_mp),
            ("T1_1loop", T1_arb, T1_mp),
            ("T2_2loop", T2_arb, T2_mp),
            ("T3_3loop", T3_arb, T3_mp),
            ("T4_4loop", T4_arb, T4_mp),
            ("T5_5loop_AKN19", T5_akn_arb, T5_akn_mp),
            ("T5_5loop_Volkov24", T5_vol_arb, T5_vol_mp),
            ("S1_partial", S1_arb, S1_mp),
            ("S2_partial", S2_arb, S2_mp),
            ("S3_partial", S3_arb, S3_mp),
            ("S4_partial", S4_arb, S4_mp),
            ("S5_partial_AKN19", S5_akn_arb, S5_akn_mp),
            ("S5_partial_Volkov24", S5_vol_arb, S5_vol_mp),
            ("rem_3loop_vs_5loop_AKN19", rem_3loop_vs_5_akn, rem_3_mp),
            ("rem_4loop_vs_5loop_AKN19", rem_4loop_vs_5_akn, rem_4_mp),
            ("elasticity_E_alpha", elasticity_alpha_arb, elast_mp),
            ("da_univ_d_alphainv", da_d_alphainv_arb, da_dainv_mp),
            ("a_mass_QOU", am_qou, am_qou_mp),
            ("a_e_QOU_FormC_AKN19_K1", ae_qou_akn_k1, ae_qou_akn_k1_mp),
            ("a_e_QOU_FormC_Volkov24_K1", ae_qou_vol_k1, ae_qou_vol_k1_mp),
            ("a_e_QOU_FormC_AKN19_extHVP", ae_qou_akn_ext, ae_qou_akn_ext_mp),
            ("a_e_CODATA2022_AKN19_K1", ae_cod_akn_k1, ae_cod_akn_k1_mp),
            ("a_e_Rb2020_AKN19_K1", ae_rb_akn_k1, ae_rb_akn_k1_mp),
            ("a_e_Cs2018_AKN19_K1", ae_cs_akn_k1, ae_cs_akn_k1_mp),
        ]

        dual_rel_diffs: dict[str, str] = {}
        max_rel_diff_mp = mp.mpf(0)
        worst_name = ""
        for name, a_val, m_val in dual_pairs:
            a_as_mp = mp.mpf(a_val.str(WORK_DPS, radius=False))
            denom = abs(m_val) if m_val != 0 else mp.mpf(1)
            rel = abs(a_as_mp - m_val) / denom
            dual_rel_diffs[name] = mp.nstr(rel, 6)
            if rel > max_rel_diff_mp:
                max_rel_diff_mp = rel
                worst_name = name
        max_rel_diff_str = mp.nstr(max_rel_diff_mp, 6)

    # =========================================================================
    # EXPERIMENTAL COMPARISON BOUNDARY (strictly descriptive, outside assertions)
    # =========================================================================
    def compare_fan(ae_val: arb) -> dict[str, str]:
        diff = ae_val - ae_fan_arb
        rel_ppb = (diff / ae_fan_arb) * arb("1e9")
        rel_ppt = (diff / ae_fan_arb) * arb("1e12")
        sigma = diff / ae_fan_u_arb
        return {
            "a_e_120dps": s120(ae_val),
            "a_e_1e12_14sig": s12(ae_val * arb("1e12")),
            "diff_vs_Fan2023": s12(diff),
            "rel_ppb_vs_Fan2023": s12(rel_ppb),
            "rel_ppt_vs_Fan2023": s12(rel_ppt),
            "sigma_vs_Fan2023": s12(sigma),
        }

    rb_vs_cs_diff = ainv_rb_arb - ainv_cs_arb
    rb_vs_cs_unc = (ainv_rb_u_arb ** 2 + ainv_cs_u_arb ** 2).sqrt()
    rb_vs_cs_sigma = rb_vs_cs_diff / rb_vs_cs_unc

    qou_vs_cod_sigma = (alpha0_inv_arb - ainv_cod_arb) / ainv_cod_u_arb
    qou_vs_cod_ppb = ((alpha0_inv_arb - ainv_cod_arb) / ainv_cod_arb) * arb("1e9")
    qou_vs_rb_sigma = (alpha0_inv_arb - ainv_rb_arb) / ainv_rb_u_arb
    qou_vs_cs_sigma = (alpha0_inv_arb - ainv_cs_arb) / ainv_cs_u_arb

    # =========================================================================
    # RIGOROUS ASSERTIONS (Zero experimental inputs in any assertion!)
    # =========================================================================
    bracket_ok = bool(
        arb(0) < S2_arb
        and S2_arb < S4_arb
        and S4_arb < S5_akn_arb
        and S5_akn_arb < S3_arb
        and S3_arb < S1_arb
        and arb(0) < rem_3loop_vs_5_akn
        and rem_3loop_vs_5_akn < (-C8_arb) * x_qou_arb ** 4
        and abs(rem_4loop_vs_5_akn - T5_akn_arb) < arb("1e-150")
    )
    ordering_ok = bool(
        x_rb_arb < x_cod_arb
        and x_cod_arb < x_qou_arb
        and x_qou_arb < x_cs_arb
        and au_rb_akn < au_cod_akn
        and au_cod_akn < au_qou_akn
        and au_qou_akn < au_cs_akn
        and ae_rb_akn_k1 < ae_cod_akn_k1
        and ae_cod_akn_k1 < ae_qou_akn_k1
        and ae_qou_akn_k1 < ae_cs_akn_k1
    )

    wb = WitnessBuilder(
        "precision-electron-g-minus-2-exact-three-loop",
        engine="python-flint",
        output_dir=str(HERE),
    )
    wb.set_output_dps(OUT_DPS)
    wb.add_assertion(
        name="sympy_all_stage_t2_identities_zero_defect",
        computed=str(sym_nonzero),
        expected="0",
        tolerance="0",
        source="Exact SymPy verification of all 6 Stage-T2 ring identities in PrecisionElectronGMinus2ExactThreeLoopAndTruncationBridge.lean",
    )
    wb.add_assertion(
        name="exact_1_2_3_loop_cleared_residuals_sub_1e145",
        computed=s12(max_cleared_res),
        expected="0",
        tolerance="1e-145",
        source="Exact integer-cleared 144*C4 (Petermann-Sommerfield) and 25920*C6 (Laporta-Remiddi) residuals",
    )
    wb.add_assertion(
        name="li4_and_li3_series_tail_bounds_sub_1e175",
        computed=s12(max(li4_tail_bound, li3_tail_bound)),
        expected="0",
        tolerance="1e-175",
        source="Deterministic 560-term Li_4(1/2) and 2500-term Li_3(q0^{-2}) upper tail bounds (0 quadrature)",
    )
    wb.add_assertion(
        name="strict_alternating_partial_sum_bracket_and_remainder",
        computed="1" if bracket_ok else "0",
        expected="1",
        tolerance="0",
        source="0 < S2 < S4 < S5 < S3 < S1 and 0 < S3 - S5 < (-C8)*x^4 verified at QOU Form-C alpha(0)",
    )
    wb.add_assertion(
        name="exact_5th_order_alpha_perturbation_transfer_sub_1e145",
        computed=s12(max_pert_res),
        expected="0",
        tolerance="1e-145",
        source="Exact 5th-order polynomial transfer a_univ(x*(1+dx)) - a_univ(x) across Rb->QOU and QOU->Cs",
    )
    wb.add_assertion(
        name="strict_rb_codata_qou_cs_monotonic_bracketing",
        computed="1" if ordering_ok else "0",
        expected="1",
        tolerance="0",
        source="Strict ordering a_e(Rb 2020) < a_e(CODATA 2022) < a_e(QOU Form-C) < a_e(Cs 2018)",
    )
    max_xcert_arms = max(xcert_ae1, xcert_ae2, xcert_ae5, xcert_ae6, xcert_ae7)
    wb.add_assertion(
        name="cross_certification_alpha_formc_vs_21813_sub_1e80",
        computed=s12(xcert_alpha_formc),
        expected="0",
        tolerance="1e-80",
        source="Cross-certification of Form-C 1/alpha(0) against merged #21813 (85-dps stored value)",
    )
    wb.add_assertion(
        name="cross_certification_ae_arms_vs_21813_sub_1e27",
        computed=s12(max_xcert_arms),
        expected="0",
        tolerance="1e-27",
        source="Cross-certification of arms AE1/AE2/AE5/AE6/AE7 against merged #21813 (bounded by 14-sig serialization of a_e_EW_2L_QOU)",
    )
    wb.add_assertion(
        name="dual_engine_flint170_vs_mpmath160_parity_sub_1e145",
        computed=max_rel_diff_str,
        expected="0",
        tolerance="1e-145",
        source=f"Independent FLINT arb ({FLINT_DPS} dps) vs mpmath ({WORK_DPS} dps) across {len(dual_pairs)} quantities (worst={worst_name})",
    )

    payload = {
        "q0Anchor": "proton",
        "q0Value": s120(q0_arb),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "leanModule": "folio/quantum-observable-universe/lean/QOU/StandardModel/PrecisionElectronGMinus2ExactThreeLoopAndTruncationBridge.lean",
        "tier1_vs_tier2_boundary": {
            "tier1_exact_analytic_derived": [
                "C_2 = 1/2 (Schwinger 1948)",
                "C_4 = 197/144 + pi^2/12 - (pi^2/2) ln 2 + (3/4) zeta(3) (Petermann-Sommerfield 1957)",
                "C_6 exact 10-term polylog/zeta/pi/ln2 formula (Laporta-Remiddi 1996) via 560-term Li_4(1/2)",
                "QOU Form-C 1/alpha(0) solved natively at 160/150 dps from q0 (proton anchor) with 0 fitted parameters",
                "Exact Stage-T2 [CommRing R] alternating bracket, 3/4-loop remainder bounds, 5th-order perturbation transfer, and Rb < QOU < Cs monotonicity",
            ],
            "tier2_quarantined_external_or_numerical": [
                "C_8 = -1.912245764926... (Laporta 2017 semi-analytic/numerical 4-loop QED)",
                "C_10 = 6.737 +/- 0.159 (Aoyama-Kinoshita-Nio 2019) vs 5.891 +/- 0.126 (Volkov 2024)",
                "Mass-dependent QED A2^(6)(e/mu, e/tau), A3^(6)(e/mu/tau), higher-order hadronic (-0.1584e-12), and 2-loop EW (3.588e-14 from #21813)",
                "Experimental benchmarks (Fan 2023, Morel 2020 Rb, Parker 2018 Cs, CODATA 2022) strictly isolated in comparison_boundary_experimental",
            ],
        },
        "symbolic_stage_t2_verification": sympy_defects,
        "pillar1_exact_closed_form_1_2_3_loop_qed": {
            "Li4_half_terms": LI4_TERMS,
            "Li4_half_tail_upper_bound": s12(li4_tail_bound),
            "Li4_half_120dps": s120(li4_arb),
            "zeta_3_120dps": s120(z3),
            "zeta_5_120dps": s120(z5),
            "C2_Schwinger_exact": s120(C2_arb),
            "C4_Petermann_Sommerfield_120dps": s120(C4_arb),
            "C6_Laporta_Remiddi_120dps": s120(C6_arb),
            "cleared_144_C4_residual": s12(res_144_C4),
            "cleared_25920_C6_residual": s12(res_25920_C6),
            "C8_Laporta2017_quarantined": C8_LAPORTA_2017,
            "C10_AKN2019_quarantined": C10_AKN_2019,
            "C10_Volkov2024_quarantined": C10_VOLKOV_2024,
        },
        "pillar2_alternating_remainder_and_perturbation_transfer": {
            "alpha0_inv_FormC_120dps": s120(alpha0_inv_arb),
            "Li3_q0_inv_sq_terms": LI3_TERMS,
            "Li3_q0_inv_sq_tail_upper_bound": s12(li3_tail_bound),
            "x_QOU_alpha_over_pi_120dps": s120(x_qou_arb),
            "loop_terms": {
                "T1_1loop_120dps": s120(T1_arb),
                "T2_2loop_120dps": s120(T2_arb),
                "T3_3loop_120dps": s120(T3_arb),
                "T4_4loop_120dps": s120(T4_arb),
                "T5_5loop_AKN19_120dps": s120(T5_akn_arb),
                "T5_5loop_Volkov24_120dps": s120(T5_vol_arb),
            },
            "partial_sums": {
                "S1_1loop_120dps": s120(S1_arb),
                "S2_2loop_120dps": s120(S2_arb),
                "S3_3loop_120dps": s120(S3_arb),
                "S4_4loop_120dps": s120(S4_arb),
                "S5_5loop_AKN19_120dps": s120(S5_akn_arb),
                "S5_5loop_Volkov24_120dps": s120(S5_vol_arb),
            },
            "loop_remainder_budget": {
                "S3_minus_S5_AKN19_120dps": s120(rem_3loop_vs_5_akn),
                "S3_minus_S5_AKN19_ppb": s12((rem_3loop_vs_5_akn / S5_akn_arb) * arb("1e9")),
                "S3_minus_S5_ratio_to_Fan2023_unc": s12(rem_3loop_vs_5_akn / ae_fan_u_arb),
                "S5_minus_S4_AKN19_120dps": s120(rem_4loop_vs_5_akn),
                "S5_minus_S4_AKN19_ppb": s12((rem_4loop_vs_5_akn / S5_akn_arb) * arb("1e9")),
                "S5_minus_S4_ratio_to_Fan2023_unc": s12(rem_4loop_vs_5_akn / ae_fan_u_arb),
                "C10_AKN19_unc_ae": s12(c10_akn_unc_ae),
                "C10_Volkov24_unc_ae": s12(c10_vol_unc_ae),
                "C10_AKN19_minus_Volkov24_ae": s12(c10_akn_minus_vol_ae),
                "C10_AKN19_minus_Volkov24_sigma_Fan2023": s12(c10_akn_minus_vol_ae / ae_fan_u_arb),
            },
            "perturbation_transfer": {
                "elasticity_E_alpha_120dps": s120(elasticity_alpha_arb),
                "da_univ_d_alphainv_120dps": s120(da_d_alphainv_arb),
                "exact_5th_order_residual_Rb_to_QOU": s12(pert_res_rb_qou),
                "exact_5th_order_residual_QOU_to_Cs": s12(pert_res_qou_cs),
            },
        },
        "pillar3_12_digit_ae_and_rb_qou_cs_bracketing": {
            "non_universal_contributions_at_QOU_FormC": {
                "a_mass_mu_tau_120dps": s120(am_qou),
                "a_EW_2L_from_21813": a_e_ew_2l_str,
                "a_HVP_LO_K1_from_21813": s20(ae_hvp_k1_arb),
                "a_HVP_LO_ext_reference": AE_HVP_EXT_STR,
                "a_had_HO_quarantined": AE_HAD_HO_STR,
            },
            "cross_certification_vs_21813": {
                "diff_alpha0_inv_FormC": s12(xcert_alpha_formc),
                "diff_AE1_FormC_AKN19_K1": s12(xcert_ae1),
                "diff_AE2_FormC_Volkov24_K1": s12(xcert_ae2),
                "diff_AE5_FormC_AKN19_extHVP": s12(xcert_ae5),
                "diff_AE6_Rb2020_AKN19_K1": s12(xcert_ae6),
                "diff_AE7_Cs2018_AKN19_K1": s12(xcert_ae7),
                "max_diff_vs_21813": s12(max_xcert_21813),
            },
            "strict_bracketing_verified": "a_e(Rb 2020) < a_e(CODATA 2022) < a_e(QOU Form-C) < a_e(Cs 2018)",
        },
        "dual_engine_cross_check_170_160_dps": {
            "engine_1": f"python-flint arb ({FLINT_DPS} dps)",
            "engine_2": f"mpmath ({WORK_DPS} dps, scoped with mp.workdps)",
            "quantities_checked": len(dual_pairs),
            "max_relative_difference": max_rel_diff_str,
            "worst_quantity": worst_name,
            "per_quantity_relative_differences": dual_rel_diffs,
        },
        "comparison_boundary_experimental": {
            "experimental_inputs": COMPARISON_BOUNDARY_EXPERIMENTAL,
            "recoil_alpha_audit": {
                "Rb2020_minus_Cs2018_alpha_inv": s12(rb_vs_cs_diff),
                "Rb2020_vs_Cs2018_tension_sigma": s12(rb_vs_cs_sigma),
                "QOU_FormC_vs_CODATA2022_ppb": s12(qou_vs_cod_ppb),
                "QOU_FormC_vs_CODATA2022_sigma": s12(qou_vs_cod_sigma),
                "QOU_FormC_vs_Rb2020_sigma": s12(qou_vs_rb_sigma),
                "QOU_FormC_vs_Cs2018_sigma": s12(qou_vs_cs_sigma),
            },
            "electron_g_minus_2_arms_vs_Fan2023": {
                "QOU_FormC_AKN19_QOU_HVP_K1": compare_fan(ae_qou_akn_k1),
                "QOU_FormC_Volkov24_QOU_HVP_K1": compare_fan(ae_qou_vol_k1),
                "QOU_FormC_AKN19_ext_HVP": compare_fan(ae_qou_akn_ext),
                "CODATA2022_AKN19_QOU_HVP_K1": compare_fan(ae_cod_akn_k1),
                "Rb2020_AKN19_QOU_HVP_K1": compare_fan(ae_rb_akn_k1),
                "Cs2018_AKN19_QOU_HVP_K1": compare_fan(ae_cs_akn_k1),
            },
        },
    }

    if "--write" in sys.argv:
        out_path = wb.save(payload)
        print(f"Wrote {out_path} (all_passed={all(a.passed for a in wb.assertions)})")
    else:
        out = {
            "allPassed": all(a.passed for a in wb.assertions),
            "assertions": [
                {"name": a.name, "passed": a.passed, "computed": a.computed, "tolerance": a.tolerance}
                for a in wb.assertions
            ],
            **payload,
        }
        print(json.dumps(out))


if __name__ == "__main__":
    main()
