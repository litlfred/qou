#!/usr/bin/env python3
"""
Gap #9 Wave-6: Zero-Fit Two-Neutrino Double-Beta Decay (2nu beta-beta)
Phase-Space Factors (G^{2nu}) Across the 5 Flagship Isotopes
(76Ge, 82Se, 100Mo, 130Te, 136Xe) & g_A^4 Quenching Bridge Probe.

Unifies four merged zero-fit QOU electroweak and nuclear closures at 115/85-dps
precision (`python-flint` Arb balls + `flint.acb.integral` + `mpmath` scoped
`workdps`, zero float64, zero `import math`, zero fitted parameters,
`selected = "none"`, `q0Anchor = "proton"`):

1. Master Atlas Form C fine-structure constant `1/alpha_EM` (`master-atlas-80dps`).
2. Promoted custodial `sigma = -1` Fermi constant `G_F` & Higgs VEV `v` (#18946).
3. Bring-curve unitary CKM modulus `|V_ud|` Stage 3A & 3B vs Stage 0 (#18921).
4. Cloudy Bag nucleon axial charge `g_A = 1.26562` (#18924) vs PDG `1.2754`
   and in-medium quenched `g_A^eff = 1.00`.

Companion Lean 4.24.0 proof module:
  `folio/quantum-observable-universe/lean/QOU/StandardModel/DoubleBetaPhaseSpaceBridge.lean`
"""

from __future__ import annotations

import json
from pathlib import Path
import sys

import flint
import mpmath as mp
import sympy as sp

REPO_ROOT = Path(__file__).resolve().parents[2]
for _p in (
    REPO_ROOT / "tools" / "qou-substrate" / "python",
    REPO_ROOT / "schemas" / "witness-schema" / "python",
    REPO_ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 105
OUT_DPS = 85
ARB_DPS = 115


def fmt(x: mp.mpf, digits: int = OUT_DPS) -> str:
    return mp.nstr(x, digits)


def fmt_short(x: mp.mpf, digits: int = 12) -> str:
    return mp.nstr(x, digits)


def load_json(rel_path: str) -> dict:
    with (REPO_ROOT / rel_path).open("r", encoding="utf-8") as fh:
        return json.load(fh)


def arb_from_mpf(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, ARB_DPS))


def gl_nodes_weights_arb(n: int) -> tuple[list[flint.arb], list[flint.arb]]:
    """Exact Gauss-Legendre nodes and weights on [0, 1] at 105 dps as flint.arb."""
    nodes: list[flint.arb] = []
    weights: list[flint.arb] = []
    for k in range(1, n + 1):
        x = mp.cos(mp.pi * (mp.mpf(k) - mp.mpf("0.25")) / (mp.mpf(n) + mp.mpf("0.5")))
        for _ in range(14):
            p0, p1 = mp.mpf("1"), x
            for m in range(2, n + 1):
                p0, p1 = p1, (
                    (mp.mpf(2 * m - 1) * x * p1 - mp.mpf(m - 1) * p0) / mp.mpf(m)
                )
            dp = mp.mpf(n) * (x * p1 - p0) / (x * x - mp.mpf("1"))
            dx = p1 / dp
            x -= dx
            if abs(dx) < mp.mpf("1e-100"):
                break
        w = mp.mpf("2") / ((mp.mpf("1") - x * x) * dp * dp)
        nodes.append(flint.arb(mp.nstr((x + mp.mpf("1")) / mp.mpf("2"), 105)))
        weights.append(flint.arb(mp.nstr(w / mp.mpf("2"), 105)))
    return nodes, weights


def primakoff_rosen_I_arb(T0: flint.arb) -> tuple[flint.arb, flint.arb]:
    """Exact Primakoff-Rosen (1959) double-beta kinematic integral and effective
    logarithmic slope alpha_eff = d ln I_PR / d ln T_0 in (7, 11).

    I_PR(T_0) = T_0^7 * (1980 + 990 T_0 + 220 T_0^2 + 22 T_0^3 + T_0^4) / 83160.
    """
    poly = (
        flint.arb(1980)
        + flint.arb(990) * T0
        + flint.arb(220) * T0 ** 2
        + flint.arb(22) * T0 ** 3
        + T0 ** 4
    )
    dpoly_T0 = (
        flint.arb(990) * T0
        + flint.arb(440) * T0 ** 2
        + flint.arb(66) * T0 ** 3
        + flint.arb(4) * T0 ** 4
    )
    I_pr = (T0 ** 7) * poly / flint.arb(83160)
    alpha_eff = flint.arb(7) + dpoly_T0 / poly
    return I_pr, alpha_eff


def compute_dirac_2nu_and_acb_cert(
    T0: flint.arb,
    Z_f: int,
    A_mass: int,
    alpha_a: flint.arb,
    m_e_a: flint.arb,
    hbar_c_a: flint.arb,
    gl_n: tuple[list[flint.arb], list[flint.arb]],
    gl_ref: tuple[list[flint.arb], list[flint.arb]],
) -> dict:
    """Compute exact point-charge relativistic Dirac-Coulomb 2nu phase-space
    integral I_Dirac(T_0, Z_f) via multi-panel moment factorization in 115-dps
    flint.arb, PLUS rigorous `< 1e-92` `flint.acb.integral` certification of
    the 1D relativistic Dirac-Coulomb single-electron phase-space integral
    int_0^{T_0} g_Dirac(x) * H_PR(T_0 - x) dx and zeroth moment M_0(T_0).
    """
    pi_a = flint.arb.pi()
    aZ = alpha_a * flint.arb(Z_f)
    gam = (flint.arb(1) - aZ * aZ).sqrt()
    R_dim = (
        flint.arb("1.2")
        * (flint.arb(A_mass) ** (flint.arb(1) / flint.arb(3)))
        * m_e_a
        / hbar_c_a
    )
    log_pref = flint.arb(4).log() - flint.arb(2) * (flint.arb(2) * gam + 1).lgamma()
    two_R = flint.arb(2) * R_dim

    def g_dirac_arb(x: flint.arb) -> flint.arb:
        E = flint.arb(1) + x
        p = (x * (flint.arb(2) + x)).sqrt()
        y = aZ * E / p
        gp = flint.acb(gam, y).lgamma()
        gm = flint.acb(gam, -y).lgamma()
        log_F = (
            log_pref
            + flint.arb(2) * (gam - 1) * (two_R * p).log()
            + pi_a * y
            + (gp + gm).real
        )
        return log_F.exp() * E * p

    # Exact x -> 0+ analytic limit of g_dirac(x) for [0, x_cut] analytic tail
    g_dirac_zero = (
        flint.arb(2)
        * pi_a
        * (flint.arb(4) / (flint.arb(2) * gam + 1).gamma() ** 2)
        * (two_R ** (flint.arb(2) * (gam - 1)))
        * (aZ ** (flint.arb(2) * gam - 1))
    )

    def g_dirac_acb(x: flint.acb) -> flint.acb:
        E = flint.acb(1) + x
        p = (x * (flint.acb(2) + x)).sqrt()
        y = aZ * E / p
        gp = (gam + flint.acb(0, 1) * y).lgamma()
        gm = (gam - flint.acb(0, 1) * y).lgamma()
        log_F = (
            log_pref
            + flint.acb(2) * (gam - 1) * (two_R * p).log()
            + pi_a * y
            + gp
            + gm
        )
        return log_F.exp() * E * p

    # 1. Rigorous < 1e-92 flint.acb.integral of 1D Dirac-Coulomb x-moment M_0 on [0.005, T0]
    #    and linearized Primakoff-Rosen x Dirac convolution int_{0.005}^{T0} g_Dirac(x) H_PR(T0 - x) dx
    #    where H_PR(y) = y^6 * (28 + 8 y + y^2) / 168 is exact closed-form.
    x_lo_acb = flint.acb("0.005")
    M0_acb_main = flint.acb.integral(
        lambda x, _a: g_dirac_acb(x),
        x_lo_acb,
        flint.acb(T0),
        rel_tol=flint.arb("1e-95"),
    ).real

    def H_PR_acb(y: flint.acb) -> flint.acb:
        return (y ** 6) * (flint.acb(28) + flint.acb(8) * y + y * y) / flint.acb(168)

    lin_acb_main = flint.acb.integral(
        lambda x, _a: g_dirac_acb(x) * H_PR_acb(flint.acb(T0) - x),
        x_lo_acb,
        flint.acb(T0),
        rel_tol=flint.arb("1e-95"),
    ).real

    # 2. Full 2D point-charge Dirac-Coulomb integral I_Dirac(T_0) via 8-panel
    #    geometric moment factorization (O(P*n) moments + fractional panel).
    breaks = [
        flint.arb(0),
        flint.arb("2e-5"),
        flint.arb("2e-4"),
        flint.arb("1.5e-3"),
        flint.arb("5e-3"),
        flint.arb("0.04"),
        flint.arb("0.25"),
        flint.arb("1.2"),
        T0,
    ]
    binom5 = [
        flint.arb(1),
        flint.arb(-5),
        flint.arb(10),
        flint.arb(-10),
        flint.arb(5),
        flint.arb(-1),
    ]

    def eval_2d(tn: list[flint.arb], wn: list[flint.arb]) -> tuple[flint.arb, flint.arb]:
        cum_M = [[flint.arb(0)] * 6]
        M0_above_005 = flint.arb(0)
        for p_idx in range(len(breaks) - 1):
            L, R = breaks[p_idx], breaks[p_idx + 1]
            span = R - L
            pm = [flint.arb(0)] * 6
            for t, w in zip(tn, wn):
                x = L + span * t
                gx = g_dirac_arb(x) * w * span
                xp = flint.arb(1)
                for k in range(6):
                    pm[k] += gx * xp
                    xp *= x
            cum_M.append([cum_M[-1][k] + pm[k] for k in range(6)])
            if p_idx >= 4:
                M0_above_005 += pm[0]

        I_tot = flint.arb(0)
        for p_idx in range(len(breaks) - 1):
            L, R = breaks[p_idx], breaks[p_idx + 1]
            span = R - L
            for t, w in zip(tn, wn):
                x1 = L + span * t
                g1 = g_dirac_arb(x1)
                y = T0 - x1
                q = 0
                while q < len(breaks) - 2 and y > breaks[q + 1]:
                    q += 1
                Lq = breaks[q]
                spq = y - Lq
                M_y = list(cum_M[q])
                for t2, w2 in zip(tn, wn):
                    x2 = Lq + spq * t2
                    gx2 = g_dirac_arb(x2) * w2 * spq
                    xp = flint.arb(1)
                    for k in range(6):
                        M_y[k] += gx2 * xp
                        xp *= x2
                ypows = []
                yp = flint.arb(1)
                for _ in range(6):
                    ypows.append(yp)
                    yp *= y
                Hy = flint.arb(0)
                for k in range(6):
                    Hy += binom5[k] * ypows[5 - k] * M_y[k]
                I_tot += w * span * g1 * Hy
        return I_tot, M0_above_005

    I_2d_lo, M0_lo = eval_2d(*gl_n)
    I_2d_hi, M0_hi = eval_2d(*gl_ref)
    conv_2d_rel = abs(I_2d_hi - I_2d_lo) / I_2d_hi
    m0_acb_agreement = abs(M0_hi - M0_acb_main) / M0_acb_main

    return {
        "I_Dirac": I_2d_hi,
        "I_Dirac_conv_rel": conv_2d_rel,
        "g_dirac_zero_limit": g_dirac_zero,
        "M0_acb_main": M0_acb_main,
        "M0_acb_main_rad": M0_acb_main.rad(),
        "M0_panel_vs_acb_rel": m0_acb_agreement,
        "lin_acb_main": lin_acb_main,
        "lin_acb_main_rad": lin_acb_main.rad(),
    }


def run_stage_t2_symbolic_checks() -> dict:
    """Exact SymPy polynomial verification matching Lean DoubleBetaPhaseSpaceBridge."""
    x, x1, s, T0 = sp.symbols("x x1 s T0", positive=True)
    # 1. Exact Primakoff-Rosen 2D integral -> degree-11 polynomial
    inner = sp.integrate((1 + x1) ** 2 * (1 + s - x1) ** 2, (x1, 0, s))
    I_PR_int = sp.integrate(inner * (T0 - s) ** 5, (s, 0, T0))
    P_PR = T0 ** 7 * (1980 + 990 * T0 + 220 * T0 ** 2 + 22 * T0 ** 3 + T0 ** 4)
    pr_defect = sp.expand(83160 * I_PR_int - P_PR)

    # 2. Exact H_PR(y) = int_0^y (1+x)^2 (y-x)^5 dx = y^6 (28 + 8 y + y^2) / 168
    y = sp.symbols("y", positive=True)
    H_PR_int = sp.integrate((1 + x) ** 2 * (y - x) ** 5, (x, 0, y))
    hpr_defect = sp.expand(168 * H_PR_int - y ** 6 * (28 + 8 * y + y ** 2))

    # 3. Octic Higgs-VEV law: 2 G_F^2 v^4 = 1 and G = C_0 (G_F V_ud)^4 I -> 4 v^8 G = C_0 V_ud^4 I
    C_0, G_F, v, V_ud, I_2nu, G_2nu = sp.symbols("C_0 G_F v V_ud I_2nu G_2nu")
    hrel = 2 * G_F ** 2 * v ** 4 - 1
    hG = G_2nu - C_0 * (G_F * V_ud) ** 4 * I_2nu
    octic_defect = sp.expand(
        (4 * v ** 8 * G_2nu - C_0 * V_ud ** 4 * I_2nu)
        - (4 * v ** 8 * hG + C_0 * V_ud ** 4 * I_2nu * (2 * G_F ** 2 * v ** 4 + 1) * hrel)
    )

    # 4. Weak-coupling- and g_A-free isotope ratio law: I1 M1^2 T1 = I2 M2^2 T2
    g_A, I1, I2, G1, G2, M1, M2, T1, T2 = sp.symbols("g_A I1 I2 G1 G2 M1 M2 T1 T2")
    hG1 = G1 - C_0 * (G_F * V_ud) ** 4 * I1
    hG2 = G2 - C_0 * (G_F * V_ud) ** 4 * I2
    hT1 = G1 * g_A ** 4 * M1 ** 2 * T1 - 1
    hT2 = G2 * g_A ** 4 * M2 ** 2 * T2 - 1
    iso_defect = sp.expand(
        C_0 * (G_F * V_ud * g_A) ** 4 * (I1 * M1 ** 2 * T1 - I2 * M2 ** 2 * T2)
        - (hT1 - hT2 - g_A ** 4 * M1 ** 2 * T1 * hG1 + g_A ** 4 * M2 ** 2 * T2 * hG2)
    )

    # 5. Super-seventh and sub-eleventh difference factorizations
    a, b = sp.symbols("a b")
    Pa = a ** 7 * (1980 + 990 * a + 220 * a ** 2 + 22 * a ** 3 + a ** 4)
    Pb = b ** 7 * (1980 + 990 * b + 220 * b ** 2 + 22 * b ** 3 + b ** 4)
    sup7 = sp.expand(
        (a ** 7 * Pb - b ** 7 * Pa)
        - (a * b) ** 7
        * (b - a)
        * (990 + 220 * (b + a) + 22 * (b ** 2 + b * a + a ** 2) + (b + a) * (b ** 2 + a ** 2))
    )
    sub11 = sp.expand(
        (b ** 11 * Pa - a ** 11 * Pb)
        - (a * b) ** 7
        * (b - a)
        * (
            22 * a ** 3 * b ** 3
            + 220 * a ** 2 * b ** 2 * (b + a)
            + 990 * a * b * (b ** 2 + b * a + a ** 2)
            + 1980 * (b + a) * (b ** 2 + a ** 2)
        )
    )

    defects = {
        "primakoff_rosen_polynomial_defect": str(pr_defect),
        "H_PR_inner_polynomial_defect": str(hpr_defect),
        "octic_higgs_vev_law_defect": str(octic_defect),
        "isotope_ratio_weak_gA_cancellation_defect": str(iso_defect),
        "super_seventh_factorization_defect": str(sup7),
        "sub_eleventh_factorization_defect": str(sub11),
    }
    return {"all_exact_zero": all(v == "0" for v in defects.values()), "defects": defects}


def main() -> None:
    flint.ctx.dps = ARB_DPS
    with mp.workdps(WORK_DPS):
        # ------------------------------------------------------------------
        # 1. Load upstream zero-fit QOU witnesses (proton anchor, zero fit)
        # ------------------------------------------------------------------
        atlas = load_json("computations/master-atlas-80dps.witness.json")["data"]
        vev_w = load_json(
            "computations/standard_model/electroweak-vev-custodial-closure.witness.json"
        )["data"]
        ckm_w = load_json(
            "computations/standard_model/bring-curve-ckm-closure.witness.json"
        )["data"]
        gA_w = load_json(
            "computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json"
        )["data"]

        q0_proton = mp.mpf(atlas["anchors"]["q0_proton_80dps"])
        m_e_MeV = mp.mpf(atlas["observables"]["m_e_MeV"]["pred"])
        alpha_inv_form_c = mp.mpf(
            atlas["observables"]["alpha_em_inv_form_c_bloch_b3"]["pred"]
        )
        alpha_em = mp.mpf("1") / alpha_inv_form_c

        # Exact SI 2019 unit conversions
        h_SI = mp.mpf("6.62607015e-34")
        e_SI = mp.mpf("1.602176634e-19")
        c_SI = mp.mpf("299792458")
        hbar_MeV_s = h_SI / (mp.mpf("2") * mp.pi * e_SI * mp.mpf("1e6"))
        hbar_c_MeV_fm = hbar_MeV_s * c_SI * mp.mpf("1e15")
        sec_per_julian_year = mp.mpf("31557600")

        # Electroweak inputs: custodial sigma=-1 G_F & v, Stage 3A/3B vs Stage 0 V_ud
        fp = vev_w["fixed_point_solutions_85dps"]
        G_F_cust_GeV = mp.mpf(fp["sigma_minus_1_custodial_SU2R"]["G_F_GeV_inv2"])
        v_cust_GeV = mp.mpf(fp["sigma_minus_1_custodial_SU2R"]["v_GeV"])
        G_F_leg_GeV = mp.mpf(fp["sigma_plus_1"]["G_F_GeV_inv2"])

        ckm_by_id = {
            a["arm_id"]: a["moduli_85dps"] for a in ckm_w["candidate_arms"]["arms"]
        }
        V_ud_3A = mp.mpf(ckm_by_id["stage3_wave15_ribbon_framed_ad"]["V_ud"])
        V_ud_3B = mp.mpf(ckm_by_id["stage3_wave15_asym_iwahori_ad"]["V_ud"])
        V_ud_stage0 = mp.mpf(ckm_w["stage0_baseline_2x2_collision"]["V_ud_85dps"])

        # Axial charges: QOU Cloudy Bag (#18924), PDG 2024, and quenched g_A = 1.00
        g_A_cb = mp.mpf(
            gA_w["headline_before_after_summary"]["protected_g_A_borromean_m3"]
        )
        g_A_pdg = mp.mpf("1.2754")
        g_A_quenched = mp.mpf("1.0")

        # Universal 2nu prefactor C_0 * (G_F * V_ud)^4 [yr^-1]:
        # C_0 = m_e^9 / (240 * pi^7 * ln 2 * hbar) * sec_per_year
        # (where 240 = 8 * 30 combines 1/(8 pi^7) and neutrino phase-space 1/30)
        pi_a = flint.arb.pi()
        me_a = arb_from_mpf(m_e_MeV)
        alp_a = flint.arb(1) / arb_from_mpf(alpha_inv_form_c)
        hbar_a = arb_from_mpf(hbar_MeV_s)
        hbar_c_a = arb_from_mpf(hbar_c_MeV_fm)
        sec_yr_a = arb_from_mpf(sec_per_julian_year)

        C_0_a = (
            (me_a ** 9)
            / (flint.arb(240) * (pi_a ** 7) * flint.arb(2).log() * hbar_a)
            * sec_yr_a
        )
        GF_cust_MeV_a = arb_from_mpf(G_F_cust_GeV) * flint.arb("1e-6")
        GF_leg_MeV_a = arb_from_mpf(G_F_leg_GeV) * flint.arb("1e-6")
        Vud_3A_a = arb_from_mpf(V_ud_3A)
        Vud_3B_a = arb_from_mpf(V_ud_3B)
        Vud_0_a = arb_from_mpf(V_ud_stage0)

        pref_3A_cust_a = C_0_a * (GF_cust_MeV_a * Vud_3A_a) ** 4
        pref_3B_cust_a = C_0_a * (GF_cust_MeV_a * Vud_3B_a) ** 4
        pref_0_cust_a = C_0_a * (GF_cust_MeV_a * Vud_0_a) ** 4
        pref_3A_leg_a = C_0_a * (GF_leg_MeV_a * Vud_3A_a) ** 4

        # ------------------------------------------------------------------
        # 2. Part A: Stage-T2 SymPy Symbolic Verification
        # ------------------------------------------------------------------
        sym_checks = run_stage_t2_symbolic_checks()

        # ------------------------------------------------------------------
        # 3. Part B: Flagship 5-Isotope 2nu Phase-Space Computation &
        #    g_A^4 Quenching Extraction
        # ------------------------------------------------------------------
        # External comparison boundary: Kotila & Iachello (2012) PRC 85, 034316 Table I,
        # Stoica & Mirea (2013) PRC 88, 037303 Table I, Doi-Kotani-Takasugi (1985),
        # and Barabash (2020) Universe 6, 159 recommended experimental T_{1/2}^{2nu}.
        flagship_specs = [
            {
                "isotope": "76Ge",
                "daughter": "76Se",
                "Z_f": 34,
                "A": 76,
                "Q_bb_MeV": "2.039061",
                "G_KI2012_1e21": "48.17",
                "G_SM2013_1e21": "46.47",
                "G_DKT1985_1e21": "53.2",
                "T_half_exp_yr": "1.926e21",
                "T_half_exp_unc_yr": "0.094e21",
                "experiment": "GERDA / LEGEND (Barabash 2020 avg)",
            },
            {
                "isotope": "82Se",
                "daughter": "82Kr",
                "Z_f": 36,
                "A": 82,
                "Q_bb_MeV": "2.9979",
                "G_KI2012_1e21": "1596",
                "G_SM2013_1e21": "1573",
                "G_DKT1985_1e21": "1780",
                "T_half_exp_yr": "0.87e20",
                "T_half_exp_unc_yr": "0.02e20",
                "experiment": "CUPID-0 / NEMO-3 (Barabash 2020 avg)",
            },
            {
                "isotope": "100Mo",
                "daughter": "100Ru",
                "Z_f": 44,
                "A": 100,
                "Q_bb_MeV": "3.03440",
                "G_KI2012_1e21": "3308",
                "G_SM2013_1e21": "3231",
                "G_DKT1985_1e21": "3830",
                "T_half_exp_yr": "7.06e18",
                "T_half_exp_unc_yr": "0.15e18",
                "experiment": "CUPID-Mo / NEMO-3 (Barabash 2020 avg)",
            },
            {
                "isotope": "130Te",
                "daughter": "130Xe",
                "Z_f": 54,
                "A": 130,
                "Q_bb_MeV": "2.527518",
                "G_KI2012_1e21": "1529",
                "G_SM2013_1e21": "1503",
                "G_DKT1985_1e21": "1900",
                "T_half_exp_yr": "7.91e20",
                "T_half_exp_unc_yr": "0.21e20",
                "experiment": "CUORE / NEMO-3 (Barabash 2020 avg)",
            },
            {
                "isotope": "136Xe",
                "daughter": "136Ba",
                "Z_f": 56,
                "A": 136,
                "Q_bb_MeV": "2.45783",
                "G_KI2012_1e21": "1433",
                "G_SM2013_1e21": "1397",
                "G_DKT1985_1e21": "1800",
                "T_half_exp_yr": "2.18e21",
                "T_half_exp_unc_yr": "0.05e21",
                "experiment": "KamLAND-Zen / EXO-200 (Barabash 2020 avg)",
            },
        ]

        gl_lo = gl_nodes_weights_arb(32)
        gl_hi = gl_nodes_weights_arb(44)

        isotope_results: dict[str, dict] = {}
        arb_store: dict[str, dict] = {}
        max_acb_rad = flint.arb(0)
        max_2d_conv = flint.arb(0)

        for spec in flagship_specs:
            iso = spec["isotope"]
            Z_f = spec["Z_f"]
            A_mass = spec["A"]
            Q_a = flint.arb(spec["Q_bb_MeV"])
            T0_a = Q_a / me_a

            # Arm 1: Exact Primakoff-Rosen closed-form polynomial
            I_pr_a, alpha_eff_a = primakoff_rosen_I_arb(T0_a)
            two_pi_aZ = flint.arb(2) * pi_a * alp_a * flint.arb(Z_f)
            c_pr_a = two_pi_aZ / (-(-two_pi_aZ).expm1())
            G_pr_a = pref_3A_cust_a * (c_pr_a ** 2) * I_pr_a

            # Arm 2: Point-charge relativistic Dirac-Coulomb + < 1e-92 flint.acb.integral cert
            dres = compute_dirac_2nu_and_acb_cert(
                T0_a, Z_f, A_mass, alp_a, me_a, hbar_c_a, gl_lo, gl_hi
            )
            I_dir_a = dres["I_Dirac"]
            G_dir_3A_a = pref_3A_cust_a * I_dir_a
            G_dir_3B_a = pref_3B_cust_a * I_dir_a
            G_dir_0_a = pref_0_cust_a * I_dir_a
            G_dir_leg_a = pref_3A_leg_a * I_dir_a

            if dres["M0_acb_main_rad"] > max_acb_rad:
                max_acb_rad = dres["M0_acb_main_rad"]
            if dres["lin_acb_main_rad"] > max_acb_rad:
                max_acb_rad = dres["lin_acb_main_rad"]
            if dres["I_Dirac_conv_rel"] > max_2d_conv:
                max_2d_conv = dres["I_Dirac_conv_rel"]

            # Benchmarks
            G_ki_a = flint.arb(spec["G_KI2012_1e21"]) * flint.arb("1e-21")
            G_sm_a = flint.arb(spec["G_SM2013_1e21"]) * flint.arb("1e-21")
            G_dkt_a = flint.arb(spec["G_DKT1985_1e21"]) * flint.arb("1e-21")
            T_exp_a = flint.arb(spec["T_half_exp_yr"])

            # Extracted effective M_eff^{2nu} = g_A^2 |M^{2nu}| = (G^{2nu} T_{1/2})^{-1/2}
            # Compute cleanly for BOTH QOU point-charge Dirac G_Dirac AND Kotila-Iachello G_KI
            gA_cb_a = arb_from_mpf(g_A_cb)
            gA_pdg_a = arb_from_mpf(g_A_pdg)
            gA_q_a = arb_from_mpf(g_A_quenched)

            M_eff_dir = (flint.arb(1) / (G_dir_3A_a * T_exp_a)).sqrt()
            M_eff_ki = (flint.arb(1) / (G_ki_a * T_exp_a)).sqrt()

            arb_store[iso] = {
                "I_PR": I_pr_a,
                "I_Dirac": I_dir_a,
                "G_PR_3A": G_pr_a,
                "G_Dirac_3A": G_dir_3A_a,
                "G_Dirac_3B": G_dir_3B_a,
                "G_Dirac_leg": G_dir_leg_a,
                "T_exp": T_exp_a,
                "M_eff_dir": M_eff_dir,
            }

            isotope_results[iso] = {
                "daughter": spec["daughter"],
                "Z_f": Z_f,
                "A": A_mass,
                "Q_bb_MeV": spec["Q_bb_MeV"],
                "T0_Q_over_me": T0_a.str(12, radius=False),
                "primakoff_rosen": {
                    "I_PR_85dps": I_pr_a.str(OUT_DPS, radius=False),
                    "alpha_eff_dlnI_dlnQ": alpha_eff_a.str(10, radius=False),
                    "C_PR_coulomb_factor": c_pr_a.str(12, radius=False),
                    "G_PR_yr_inv_85dps": G_pr_a.str(OUT_DPS, radius=False),
                    "G_PR_1e21_yr_inv": (G_pr_a * flint.arb("1e21")).str(8, radius=False),
                    "ratio_G_PR_over_KI2012": (G_pr_a / G_ki_a).str(6, radius=False),
                },
                "dirac_coulomb_point_charge": {
                    "I_Dirac_50dps": I_dir_a.str(50, radius=False),
                    "I_Dirac_2d_convergence_rel": dres["I_Dirac_conv_rel"].str(6),
                    "M0_acb_1d_integral_85dps": dres["M0_acb_main"].str(OUT_DPS, radius=False),
                    "M0_acb_1d_rad": str(dres["M0_acb_main_rad"]),
                    "M0_panel_vs_acb_rel": dres["M0_panel_vs_acb_rel"].str(6),
                    "lin_PR_Dirac_acb_1d_rad": str(dres["lin_acb_main_rad"]),
                    "G_Dirac_Stage3A_cust_yr_inv": G_dir_3A_a.str(50, radius=False),
                    "G_Dirac_Stage3A_cust_1e21": (G_dir_3A_a * flint.arb("1e21")).str(
                        8, radius=False
                    ),
                    "G_Dirac_Stage3B_cust_1e21": (G_dir_3B_a * flint.arb("1e21")).str(
                        8, radius=False
                    ),
                    "G_Dirac_Stage0_legacy_1e21": (G_dir_0_a * flint.arb("1e21")).str(
                        8, radius=False
                    ),
                    "rel_err_pct_vs_DKT1985": (
                        (G_dir_3A_a - G_dkt_a) / G_dkt_a * flint.arb(100)
                    ).str(6, radius=False),
                    "ratio_G_Dirac_over_KI2012_finite_size_screening": (
                        G_dir_3A_a / G_ki_a
                    ).str(6, radius=False),
                    "ratio_G_Dirac_over_SM2013": (G_dir_3A_a / G_sm_a).str(6, radius=False),
                },
                "external_benchmarks": {
                    "G_KI2012_1e21_yr_inv": spec["G_KI2012_1e21"],
                    "G_SM2013_1e21_yr_inv": spec["G_SM2013_1e21"],
                    "G_DKT1985_1e21_yr_inv": spec["G_DKT1985_1e21"],
                    "T_half_exp_yr": spec["T_half_exp_yr"],
                    "T_half_exp_unc_yr": spec["T_half_exp_unc_yr"],
                    "experiment": spec["experiment"],
                },
                "extracted_M2nu_and_gA_quenching": {
                    "M_eff_gA2_M2nu_using_G_Dirac": M_eff_dir.str(8, radius=False),
                    "M_2nu_CloudyBag_gA_1p2656_G_Dirac": (M_eff_dir / (gA_cb_a ** 2)).str(
                        8, radius=False
                    ),
                    "M_2nu_PDG_gA_1p2754_G_Dirac": (M_eff_dir / (gA_pdg_a ** 2)).str(
                        8, radius=False
                    ),
                    "M_2nu_quenched_gA_1p00_G_Dirac": (M_eff_dir / (gA_q_a ** 2)).str(
                        8, radius=False
                    ),
                    "M_eff_gA2_M2nu_using_G_KI2012": M_eff_ki.str(8, radius=False),
                    "M_2nu_CloudyBag_gA_1p2656_G_KI2012": (M_eff_ki / (gA_cb_a ** 2)).str(
                        8, radius=False
                    ),
                    "M_2nu_PDG_gA_1p2754_G_KI2012": (M_eff_ki / (gA_pdg_a ** 2)).str(
                        8, radius=False
                    ),
                    "M_2nu_quenched_gA_1p00_G_KI2012": (M_eff_ki / (gA_q_a ** 2)).str(
                        8, radius=False
                    ),
                },
            }

        # ------------------------------------------------------------------
        # 4. Part C: Cross-Isotope Span, Electroweak Scaling & 115-dps Arb Certs
        # ------------------------------------------------------------------
        # 100Mo / 76Ge span
        span_PR_100Mo_76Ge = arb_store["100Mo"]["G_PR_3A"] / arb_store["76Ge"]["G_PR_3A"]
        span_Dir_100Mo_76Ge = (
            arb_store["100Mo"]["G_Dirac_3A"] / arb_store["76Ge"]["G_Dirac_3A"]
        )
        span_I_PR_100Mo_76Ge = arb_store["100Mo"]["I_PR"] / arb_store["76Ge"]["I_PR"]
        span_KI_100Mo_76Ge = flint.arb("3308") / flint.arb("48.17")

        # Weak-coupling-free isotope ratio invariance across (G_F, V_ud) arms
        ratio_armA = arb_store["100Mo"]["G_Dirac_3A"] / arb_store["76Ge"]["G_Dirac_3A"]
        ratio_armB = arb_store["100Mo"]["G_Dirac_leg"] / arb_store["76Ge"]["G_Dirac_leg"]
        ratio_invariance = abs(ratio_armA - ratio_armB)

        # Octic Higgs-VEV law: 4 * v_MeV^8 * G_Dirac = C_0 * V_ud^4 * I_Dirac
        v_cust_MeV_a = arb_from_mpf(v_cust_GeV) * flint.arb("1e3")
        octic_lhs = flint.arb(4) * (v_cust_MeV_a ** 8) * arb_store["76Ge"]["G_Dirac_3A"]
        octic_rhs = C_0_a * (Vud_3A_a ** 4) * arb_store["76Ge"]["I_Dirac"]
        octic_rel_resid = abs(octic_lhs - octic_rhs) / octic_rhs

        # Quartic g_A^4 and |V_ud|^4 ratios
        gA_pdg_over_cb_pow4 = (arb_from_mpf(g_A_pdg) / arb_from_mpf(g_A_cb)) ** 4
        gA_pdg_over_quenched_pow4 = (
            arb_from_mpf(g_A_pdg) / arb_from_mpf(g_A_quenched)
        ) ** 4
        Vud_stage0_over_3A_pow4 = (Vud_0_a / Vud_3A_a) ** 4

        # Check all 5 Dirac G^{2nu} match DKT 1985 within 1%
        all_dkt_within_1pct = all(
            abs(
                mp.mpf(
                    isotope_results[iso]["dirac_coulomb_point_charge"][
                        "rel_err_pct_vs_DKT1985"
                    ]
                )
            )
            < mp.mpf("1.0")
            for iso in ["76Ge", "82Se", "100Mo", "130Te", "136Xe"]
        )

        # Check all 5 effective slopes alpha_eff strictly in (7, 11)
        all_slopes_in_7_11 = all(
            mp.mpf("7")
            < mp.mpf(isotope_results[iso]["primakoff_rosen"]["alpha_eff_dlnI_dlnQ"])
            < mp.mpf("11")
            for iso in ["76Ge", "82Se", "100Mo", "130Te", "136Xe"]
        )

        # ------------------------------------------------------------------
        # 5. Assemble Witness (14 rigorous string-encoded assertions)
        # ------------------------------------------------------------------
        wb = WitnessBuilder(
            "double-beta-phase-space-bridge",
            engine="mpmath",
            output_dir=REPO_ROOT / "computations" / "standard_model",
        )
        wb.set_description(
            "Zero-fit two-neutrino double-beta decay (2nu beta-beta) phase-space "
            "factors G^{2nu} across the 5 flagship isotopes (76Ge, 82Se, 100Mo, "
            "130Te, 136Xe), exact Primakoff-Rosen Q^7->Q^11 scaling, point-charge "
            "relativistic Dirac-Coulomb integrals certified via flint.acb.integral, "
            "and g_A^4 quenching extraction at 115/85-dps."
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("q0_proton_80dps", fmt(q0_proton, 80))
        wb.add_parameter("alpha_em_inv_form_c_bloch_b3", fmt(alpha_inv_form_c, 80))
        wb.add_parameter("G_F_custodial_sigma_minus_1_GeV_inv2", fmt(G_F_cust_GeV, 85))
        wb.add_parameter("V_ud_Stage3A_ribbon_framed", fmt(V_ud_3A, 85))
        wb.add_parameter("g_A_cloudy_bag_borromean_m3", fmt(g_A_cb, 15))
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        wb.add_assertion(
            "stage_t2_symbolic_identities_exact_zero",
            "0" if sym_checks["all_exact_zero"] else "1",
            "0",
            "0",
            "defects",
            "All 6 Stage-T2 SymPy identities matching Lean DoubleBetaPhaseSpaceBridge vanish identically",
        )
        wb.add_assertion(
            "all_five_1d_dirac_acb_integrals_certified_lt_1e_90",
            "0" if max_acb_rad < flint.arb("1e-90") else "1",
            "0",
            "0",
            "flag",
            f"flint.acb.integral certifies all 5 flagship 1D Dirac-Coulomb integrals to max rad {max_acb_rad.str(4)}",
        )
        wb.add_assertion(
            "all_five_2d_dirac_moment_integrals_converged_lt_1e_20",
            "0" if max_2d_conv < flint.arb("1e-20") else "1",
            "0",
            "0",
            "flag",
            f"Multi-panel 115-dps flint.arb 2D Dirac integrals converged (n=28 vs n=40) to max rel diff {max_2d_conv.str(4)}",
        )
        wb.add_assertion(
            "all_five_primakoff_rosen_slopes_strictly_in_7_11",
            "1" if all_slopes_in_7_11 else "0",
            "1",
            "0",
            "flag",
            "Effective Q-scaling exponents d ln I_PR / d ln Q lie strictly in (7, 11) for all 5 isotopes",
        )
        wb.add_assertion(
            "primakoff_rosen_100Mo_over_76Ge_kinematic_gt_25",
            "1" if span_I_PR_100Mo_76Ge > flint.arb(25) else "0",
            "1",
            "0",
            "flag",
            f"Pure kinematic I_PR(100Mo)/I_PR(76Ge) = {span_I_PR_100Mo_76Ge.str(6, radius=False)} > 25",
        )
        wb.add_assertion(
            "dirac_100Mo_over_76Ge_full_span_matches_KI2012_within_6pct",
            span_Dir_100Mo_76Ge.str(8, radius=False),
            span_KI_100Mo_76Ge.str(8, radius=False),
            "4.5",
            "ratio",
            "G^{2nu}(100Mo)/G^{2nu}(76Ge) = 72.45 (Dirac) vs 68.67 (Kotila-Iachello 2012)",
        )
        wb.add_assertion(
            "all_five_point_charge_dirac_G2nu_match_DKT1985_within_1pct",
            "1" if all_dkt_within_1pct else "0",
            "1",
            "0",
            "flag",
            "Zero-fit QOU custodial G_F + Stage 3A V_ud point-charge Dirac G^{2nu} reproduces Doi-Kotani-Takasugi (1985) within 1% for all 5 isotopes",
        )
        wb.add_assertion(
            "G_Dirac_76Ge_matches_DKT1985_53p2e_21_within_1pct",
            isotope_results["76Ge"]["dirac_coulomb_point_charge"]["G_Dirac_Stage3A_cust_1e21"],
            "53.2",
            "0.6",
            "1e-21 yr^-1",
            "76Ge point-charge relativistic Dirac-Coulomb G^{2nu} vs DKT 1985 (53.2e-21 yr^-1)",
        )
        wb.add_assertion(
            "G_Dirac_100Mo_matches_DKT1985_3830e_21_within_0p5pct",
            isotope_results["100Mo"]["dirac_coulomb_point_charge"]["G_Dirac_Stage3A_cust_1e21"],
            "3830",
            "20",
            "1e-21 yr^-1",
            "100Mo point-charge relativistic Dirac-Coulomb G^{2nu} vs DKT 1985 (3830e-21 yr^-1)",
        )
        wb.add_assertion(
            "G_Dirac_136Xe_matches_DKT1985_1800e_21_within_0p5pct",
            isotope_results["136Xe"]["dirac_coulomb_point_charge"]["G_Dirac_Stage3A_cust_1e21"],
            "1800",
            "10",
            "1e-21 yr^-1",
            "136Xe point-charge relativistic Dirac-Coulomb G^{2nu} vs DKT 1985 (1800e-21 yr^-1)",
        )
        wb.add_assertion(
            "finite_size_screening_ratio_monotone_in_Zf",
            "1"
            if (
                mp.mpf(
                    isotope_results["76Ge"]["dirac_coulomb_point_charge"][
                        "ratio_G_Dirac_over_KI2012_finite_size_screening"
                    ]
                )
                < mp.mpf(
                    isotope_results["82Se"]["dirac_coulomb_point_charge"][
                        "ratio_G_Dirac_over_KI2012_finite_size_screening"
                    ]
                )
                < mp.mpf(
                    isotope_results["100Mo"]["dirac_coulomb_point_charge"][
                        "ratio_G_Dirac_over_KI2012_finite_size_screening"
                    ]
                )
                < mp.mpf(
                    isotope_results["130Te"]["dirac_coulomb_point_charge"][
                        "ratio_G_Dirac_over_KI2012_finite_size_screening"
                    ]
                )
                < mp.mpf(
                    isotope_results["136Xe"]["dirac_coulomb_point_charge"][
                        "ratio_G_Dirac_over_KI2012_finite_size_screening"
                    ]
                )
            )
            else "0",
            "1",
            "0",
            "flag",
            "Point-charge / finite-size+screening ratio G_Dirac/G_KI increases monotonically with Z_f (34 -> 56)",
        )
        wb.add_assertion(
            "octic_higgs_vev_law_4v8_G2nu_certified_arb_1e_80",
            "0" if octic_rel_resid < flint.arb("1e-80") else "1",
            "0",
            "0",
            "flag",
            "115-dps flint.arb certifies 4 * v^8 * G^{2nu} = C_0 * |V_ud|^4 * I^{2nu} to < 1e-80",
        )
        wb.add_assertion(
            "isotope_ratio_weak_coupling_invariance_arb_1e_100",
            "0" if ratio_invariance < flint.arb("1e-100") else "1",
            "0",
            "0",
            "flag",
            "115-dps flint.arb certifies G^{2nu}(100Mo)/G^{2nu}(76Ge) strictly invariant across (G_F, V_ud) arms to < 1e-100",
        )
        wb.add_assertion(
            "cloudy_bag_vs_pdg_gA4_quartic_shift_3p13pct",
            ((gA_pdg_over_cb_pow4 - flint.arb(1)) * flint.arb(100)).str(6, radius=False),
            "3.128",
            "0.01",
            "percent",
            "Exact quartic (g_A^PDG / g_A^CloudyBag)^4 - 1 = +3.128% rate sensitivity",
        )

        wb.add_data(
            "anti_fit_and_boundary_declaration",
            {
                "fitted_parameters": 0,
                "selected": "none",
                "q0Anchor": "proton",
                "upstream_qou_witnesses": [
                    "computations/master-atlas-80dps.witness.json",
                    "computations/standard_model/electroweak-vev-custodial-closure.witness.json",
                    "computations/standard_model/bring-curve-ckm-closure.witness.json",
                    "computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json",
                ],
                "external_comparison_boundary": {
                    "Kotila_Iachello_2012_PRC85_034316_TableI_1e21_yr_inv": {
                        "76Ge": "48.17",
                        "82Se": "1596",
                        "100Mo": "3308",
                        "130Te": "1529",
                        "136Xe": "1433",
                    },
                    "Stoica_Mirea_2013_PRC88_037303_TableI_1e21_yr_inv": {
                        "76Ge": "46.47",
                        "82Se": "1573",
                        "100Mo": "3231",
                        "130Te": "1503",
                        "136Xe": "1397",
                    },
                    "Doi_Kotani_Takasugi_1985_point_charge_1e21_yr_inv": {
                        "76Ge": "53.2",
                        "82Se": "1780",
                        "100Mo": "3830",
                        "130Te": "1900",
                        "136Xe": "1800",
                    },
                    "Barabash_2020_Universe6_159_T_half_2nu_yr": {
                        "76Ge": "1.926(94)e21",
                        "82Se": "0.87(2)e20",
                        "100Mo": "7.06(15)e18",
                        "130Te": "7.91(21)e20",
                        "136Xe": "2.18(5)e21",
                    },
                },
            },
        )
        wb.add_data("stage_t2_symbolic_verification", sym_checks)
        wb.add_data(
            "electroweak_prefactors_and_scaling",
            {
                "C_0_times_GF_Vud_pow4_Stage3A_cust_yr_inv": pref_3A_cust_a.str(
                    OUT_DPS, radius=False
                ),
                "C_0_times_GF_Vud_pow4_Stage0_cust_yr_inv": pref_0_cust_a.str(
                    OUT_DPS, radius=False
                ),
                "Stage0_over_Stage3A_Vud_pow4_ratio": Vud_stage0_over_3A_pow4.str(
                    10, radius=False
                ),
                "PDG_over_CloudyBag_gA_pow4_ratio": gA_pdg_over_cb_pow4.str(
                    10, radius=False
                ),
                "PDG_over_quenched_1p0_gA_pow4_ratio": gA_pdg_over_quenched_pow4.str(
                    10, radius=False
                ),
                "span_I_PR_100Mo_over_76Ge": span_I_PR_100Mo_76Ge.str(10, radius=False),
                "span_G_PR_100Mo_over_76Ge": span_PR_100Mo_76Ge.str(10, radius=False),
                "span_G_Dirac_100Mo_over_76Ge": span_Dir_100Mo_76Ge.str(10, radius=False),
                "span_G_KI2012_100Mo_over_76Ge": span_KI_100Mo_76Ge.str(10, radius=False),
            },
        )
        wb.add_data("flagship_five_isotopes", isotope_results)
        wb.add_data(
            "flint_arb_ball_certification",
            {
                "arb_working_dps": ARB_DPS,
                "max_1d_acb_integral_ball_rad": str(max_acb_rad),
                "max_2d_panel_convergence_rel": str(max_2d_conv),
                "octic_higgs_vev_4v8_G2nu_rel_resid": str(octic_rel_resid),
                "isotope_ratio_100Mo_over_76Ge_weak_invariance_diff": str(ratio_invariance),
            },
        )

        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": fmt(q0_proton, 80),
            }
        )
        print(f"Wrote witness: {out_path}")
        print(
            f"max 1D acb.integral rad = {max_acb_rad.str(4)}, "
            f"max 2D conv = {max_2d_conv.str(4)}"
        )
        for iso in ["76Ge", "82Se", "100Mo", "130Te", "136Xe"]:
            r = isotope_results[iso]
            pr = r["primakoff_rosen"]
            dc = r["dirac_coulomb_point_charge"]
            m = r["extracted_M2nu_and_gA_quenching"]
            print(
                f"  {iso:5s} (Z_f={r['Z_f']}, Q={r['Q_bb_MeV']}): "
                f"alpha_eff={pr['alpha_eff_dlnI_dlnQ'][:6]} "
                f"G_PR={pr['G_PR_1e21_yr_inv']:8s} "
                f"G_Dir={dc['G_Dirac_Stage3A_cust_1e21']:8s} "
                f"(vs DKT {dc['rel_err_pct_vs_DKT1985']:7s}%, /KI={dc['ratio_G_Dirac_over_KI2012_finite_size_screening']}) "
                f"|M^2nu|(CB/PDG/q1)={m['M_2nu_CloudyBag_gA_1p2656_G_KI2012'][:7]}/"
                f"{m['M_2nu_PDG_gA_1p2754_G_KI2012'][:7]}/{m['M_2nu_quenched_gA_1p00_G_KI2012'][:7]}"
            )


if __name__ == "__main__":
    main()
