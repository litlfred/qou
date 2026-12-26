#!/usr/bin/env python3
"""F9 Final Binary Ribbon-Dressing Bit (0,0,1,0) vs (1,1,1,0) & Strong-CP theta_bar = 0 Bridge Probe.

Certifies at dual 115-dps mpmath (`with mp.workdps(115):`) + 115-dps python-flint (`flint.arb`)
ball arithmetic (85-dps witness output, zero raw JSON floats, zero float64, zero `import math`,
zero `mp.quad`, zero global mpmath precision mutation, `fitted_parameters = 0`, `selected = "none"`)
plus exact SymPy verification all three Stage-T2 pillars formalized in:
  `QOU.StandardModel.F9FinalRibbonBitAndStrongCPProtectionBridge`.

Pillars Certified:
  1. F9 Final Binary Bit (0,0,1,0) vs (1,1,1,0) — Algebraic Complementarity & Mutual-Exclusion:
     - Branch 0 (0,0,1,0) uniquely preserves up-sector N32 parity (D_u^(0)(q) = D_u^(0)(q^-1)) and
       F11/F16 cross-sector lock c_d = c_10 a_u^2 = [3]_q^2 a_u^2.
     - Branch 1 (1,1,1,0) uniquely preserves uniform linear-h ribbon framing (h -> v h) and the
       N32-even 1-2 ratio c_10 a_u^2 = a_d^2 (a_u/a_d = 1/[3]_q), while breaking c_d = c_10 a_u^2
       by +(q - 1) c_d > 0 and up-sector N32 parity by +5 h^3 / (4 [2]_q^2 [3]_q^2) > 0.
     - Mutual-exclusion obstruction: NO single ribbon dressing can satisfy both locks for any v > 1.
     - Exact leading Jarlskog sandwich: v * J_lead^(0) < J_lead^(1) < v^3 * J_lead^(0) (+9.38%
       leading, +9.11% full 3x3 CKM shift at q_0), cleanly discriminating all CKM & UT observables.
  2. Strong-CP theta_bar_QCD = 0 Axion-Free Protection & Next-Nearest-Neighbor Obstruction:
     - General 3x3 complex skew-Hermitian K(z_12, z_23, z_13):
       det(I - K) = (D_full, +2 P_nnn), det(I + K) = (D_full, -2 P_nnn),
       det(I - K) * conj(det(I + K)) = (D_full^2 - 4 P_nnn^2, 4 D_full P_nnn).
     - Bring tridiagonality (z_13 = 0) forces det(U) = +1 identically on ALL four chiral quark
       rotations (U_{uL}, U_{uR}, U_{dL}, U_{dR}) for BOTH (0,0,1,0) and (1,1,1,0), giving exact
       arg det(M_u M_d) = 0 and (with N32-odd theta_QCD = 0) exact tree-level theta_bar_QCD = 0
       without any axion, whereas any NNN plaquette P_nnn != 0 injects a nonzero CP phase.
  3. Strong-CP Radiative Stability & QOU-Native Neutron EDM d_n Ceiling:
     - Exact CDVW reduced quark mass m_* = m_u m_d / (m_u + m_d) < (m_u + m_d)/4 (AM-HM strict).
     - QOU-native radiative ceilings (Ellis-Gaillard 3-loop scale, Khriplovich 4-loop GIM scale,
       full 6-quark Yukawa-GIM scale, and long-distance penguin scale) plus CDVW neutron EDM d_n
       on BOTH (0,0,1,0) and (1,1,1,0), far below PDG 2024 / PSI nEDM 2020 & PSI n2EDM bounds.

All experimental benchmarks (PDG 2024 CKM, PSI nEDM 2020, PSI n2EDM projected) live strictly
inside `comparison_boundary_experimental` (`"role": "experimental_comparison_target_only"`).
"""
from __future__ import annotations

import argparse
import json
import sys
import time
from fractions import Fraction
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: F401, E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 115
FLINT_DPS = 115
OUT_DPS = 85
flint.ctx.dps = FLINT_DPS


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def fmt_short(x: mp.mpf, dps: int = 12) -> str:
    return mp.nstr(x, dps)


def arb_from_mp(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS))


def mp_from_arb_mid(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS, radius=False))


def rel_diff_mp_arb(m_val: mp.mpf, a_val: flint.arb) -> mp.mpf:
    a_mid = mp_from_arb_mid(a_val)
    denom = abs(m_val) if abs(m_val) > mp.mpf("1e-95") else mp.mpf(1)
    return abs(m_val - a_mid) / denom


def exact_hbar_c_mev_fm_mp() -> mp.mpf:
    """Exact SI hbar*c in MeV*fm from the 3 exact 2019 SI defining rationals (h, c, e)."""
    h_si = Fraction("6.62607015e-34")
    c_si = Fraction(299792458, 1)
    e_si = Fraction("1.602176634e-19")
    # 1 J*m = 10^9 / e (MeV * fm)
    hc_rat = (h_si * c_si * Fraction(10**9, 1)) / e_si
    return (mp.mpf(hc_rat.numerator) / mp.mpf(hc_rat.denominator)) / (mp.mpf(2) * mp.pi)


def eval_hodge_ckm_mp(au: mp.mpf, cu: mp.mpf, ad: mp.mpf, cd: mp.mpf) -> dict[str, mp.mpf]:
    """Exact 115-dps Hodge-dual skew-Cayley 3x3 CKM matrix V = U_u(i au, -i cu)^H U_d(ad, cd)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    Du = one + au * au + cu * cu
    Dd = one + ad * ad + cd * cd
    NuH = [
        [mp.mpc(one - au * au + cu * cu, 0), mp.mpc(0, two * au), mp.mpc(two * au * cu, 0)],
        [mp.mpc(0, two * au), mp.mpc(one - au * au - cu * cu, 0), mp.mpc(0, -two * cu)],
        [mp.mpc(two * au * cu, 0), mp.mpc(0, -two * cu), mp.mpc(one + au * au - cu * cu, 0)],
    ]
    Nd = [
        [one - ad * ad + cd * cd, -two * ad, two * ad * cd],
        [two * ad, one - ad * ad - cd * cd, -two * cd],
        [two * ad * cd, two * cd, one + ad * ad - cd * cd],
    ]
    V = [[sum(NuH[i][k] * Nd[k][j] for k in range(3)) / (Du * Dd) for j in range(3)] for i in range(3)]
    J = (V[0][0] * V[1][1] * mp.conj(V[0][1]) * mp.conj(V[1][0])).imag
    zu = V[0][0] * mp.conj(V[0][2])
    zc = V[1][0] * mp.conj(V[1][2])
    zt = V[2][0] * mp.conj(V[2][2])
    ut_closure_abs = abs(zu + zc + zt)
    z_vert = -(zu / zc)
    rho_bar = z_vert.real
    eta_bar = z_vert.imag
    rad2deg = mp.mpf(180) / mp.pi
    gamma_deg = mp.arg(z_vert) * rad2deg
    beta_deg = mp.arg(-(zc / zt)) * rad2deg
    alpha_deg = mp.arg(-(zt / zu)) * rad2deg
    sin2beta = mp.sin(two * mp.arg(-(zc / zt)))
    J_lead = mp.mpf(8) * (ad * cd + au * cu) * (au * cd + ad * cu)
    return {
        "Du": Du,
        "Dd": Dd,
        "Vud": abs(V[0][0]),
        "Vus": abs(V[0][1]),
        "Vub": abs(V[0][2]),
        "Vcd": abs(V[1][0]),
        "Vcs": abs(V[1][1]),
        "Vcb": abs(V[1][2]),
        "Vtd": abs(V[2][0]),
        "Vts": abs(V[2][1]),
        "Vtb": abs(V[2][2]),
        "J": J,
        "J_lead": J_lead,
        "rho_bar": rho_bar,
        "eta_bar": eta_bar,
        "alpha_deg": alpha_deg,
        "beta_deg": beta_deg,
        "gamma_deg": gamma_deg,
        "sin2beta": sin2beta,
        "ut_closure_abs": ut_closure_abs,
        "Vub_over_Vcb": abs(V[0][2]) / abs(V[1][2]),
        "Vtd_over_Vts": abs(V[2][0]) / abs(V[2][1]),
    }


def eval_hodge_ckm_arb(au: flint.arb, cu: flint.arb, ad: flint.arb, cd: flint.arb) -> dict[str, flint.arb]:
    """Independent 115-dps python-flint arb mirror for core CKM moduli and Jarlskog invariant."""
    one = flint.arb(1)
    two = flint.arb(2)
    zero = flint.arb(0)
    Du = one + au * au + cu * cu
    Dd = one + ad * ad + cd * cd
    invD = one / (Du * Dd)
    # Build V as real/imag pairs via flint.acb
    NuH = [
        [flint.acb(one - au * au + cu * cu, zero), flint.acb(zero, two * au), flint.acb(two * au * cu, zero)],
        [flint.acb(zero, two * au), flint.acb(one - au * au - cu * cu, zero), flint.acb(zero, -two * cu)],
        [flint.acb(two * au * cu, zero), flint.acb(zero, -two * cu), flint.acb(one + au * au - cu * cu, zero)],
    ]
    Nd = [
        [flint.acb(one - ad * ad + cd * cd, zero), flint.acb(-two * ad, zero), flint.acb(two * ad * cd, zero)],
        [flint.acb(two * ad, zero), flint.acb(one - ad * ad - cd * cd, zero), flint.acb(-two * cd, zero)],
        [flint.acb(two * ad * cd, zero), flint.acb(two * cd, zero), flint.acb(one + ad * ad - cd * cd, zero)],
    ]
    V = [[sum(NuH[i][k] * Nd[k][j] for k in range(3)) * invD for j in range(3)] for i in range(3)]
    J = (V[0][0] * V[1][1] * V[0][1].conjugate() * V[1][0].conjugate()).imag
    J_lead = flint.arb(8) * (ad * cd + au * cu) * (au * cd + ad * cu)
    return {
        "Vud": abs(V[0][0]),
        "Vus": abs(V[0][1]),
        "Vub": abs(V[0][2]),
        "Vcb": abs(V[1][2]),
        "Vtd": abs(V[2][0]),
        "Vts": abs(V[2][1]),
        "J": J,
        "J_lead": J_lead,
    }


def det3_general_skew_cayley_mp(
    z12: mp.mpc, z23: mp.mpc, z13: mp.mpc
) -> tuple[mp.mpc, mp.mpc, mp.mpc]:
    """Compute exact 3x3 det(I - K), det(I + K), and det(U) = det(I-K)/det(I+K) for skew-Hermitian K."""
    K = [
        [mp.mpc(0, 0), z12, z13],
        [-mp.conj(z12), mp.mpc(0, 0), z23],
        [-mp.conj(z13), -mp.conj(z23), mp.mpc(0, 0)],
    ]

    def det3(M: list[list[mp.mpc]]) -> mp.mpc:
        return (
            M[0][0] * (M[1][1] * M[2][2] - M[1][2] * M[2][1])
            - M[0][1] * (M[1][0] * M[2][2] - M[1][2] * M[2][0])
            + M[0][2] * (M[1][0] * M[2][1] - M[1][1] * M[2][0])
        )

    ImK = [[(mp.mpc(1, 0) if i == j else mp.mpc(0, 0)) - K[i][j] for j in range(3)] for i in range(3)]
    IpK = [[(mp.mpc(1, 0) if i == j else mp.mpc(0, 0)) + K[i][j] for j in range(3)] for i in range(3)]
    d_im = det3(ImK)
    d_ip = det3(IpK)
    return d_im, d_ip, d_im / d_ip


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of every polynomial identity in F9FinalRibbonBitAndStrongCPProtectionBridge.lean."""
    v, h, q2, q3 = sp.symbols("v h q2 q3")
    a1, a2, c1, c2, b1, b2 = sp.symbols("a1 a2 c1 c2 b1 b2", real=True)
    mu, md = sp.symbols("mu md", positive=True)
    I = sp.I

    defects: dict[str, int] = {}

    # 1. Pillar 1: Branch 0 vs Branch 1 duality, defects, and leading Jarlskog difference & sandwich
    au0 = h / (q2 * q3)
    cu0 = h / (2 * q2 * q3)
    ad = v * h / q2
    cd = h**2 / (q2**2)
    au1 = v * au0
    cu1 = v * cu0
    J0 = 8 * (ad * cd + au0 * cu0) * (au0 * cd + ad * cu0)
    J1 = 8 * (ad * cd + au1 * cu1) * (au1 * cd + ad * cu1)
    d1_checks = [
        sp.simplify(cd - q3**2 * au0**2),
        sp.simplify(ad**2 - q3**2 * au1**2),
        sp.simplify(q2**2 * (q3**2 * au1**2 - cd) - (v**2 - 1) * h**2),
        sp.simplify(
            q2**6 * q3**3 * (J1 - J0)
            - 2 * h**4 * (2 * h + q2 * v) * (v - 1) * (2 * h * q3**2 * v + q2 * (v**2 + v + 1))
        ),
        sp.simplify(
            q2**6 * q3**3 * (J1 - v * J0) - 2 * v * h**4 * (2 * h + q2 * v) * q2 * (v**2 - 1)
        ),
        sp.simplify(
            q2**6 * q3**3 * (v**3 * J0 - J1)
            - 4 * v**2 * h**5 * q3**2 * (2 * h + q2 * v) * (v**2 - 1)
        ),
    ]
    defects["pillar1_f9_binary_bit_duality_and_jarlskog_sandwich_defect"] = (
        0 if all(x == 0 for x in d1_checks) else 1
    )

    # 2. Pillar 2: Exact 3x3 complex skew-Hermitian det(I-K), det(I+K), and NNN plaquette CP-leakage
    z12 = a1 + I * a2
    z23 = c1 + I * c2
    z13 = b1 + I * b2
    K = sp.Matrix(
        [
            [0, z12, z13],
            [-sp.conjugate(z12), 0, z23],
            [-sp.conjugate(z13), -sp.conjugate(z23), 0],
        ]
    )
    I3 = sp.eye(3)
    d_im = sp.expand((I3 - K).det())
    d_ip = sp.expand((I3 + K).det())
    D_full = 1 + a1**2 + a2**2 + c1**2 + c2**2 + b1**2 + b2**2
    P_nnn = a1 * b1 * c2 - a1 * b2 * c1 + a2 * b1 * c1 + a2 * b2 * c2
    prod = sp.expand(d_im * sp.conjugate(d_ip))
    d2_checks = [
        sp.expand(sp.re(d_im) - D_full),
        sp.expand(sp.im(d_im) - 2 * P_nnn),
        sp.expand(sp.re(d_ip) - D_full),
        sp.expand(sp.im(d_ip) + 2 * P_nnn),
        sp.expand(sp.re(prod) - (D_full**2 - 4 * P_nnn**2)),
        sp.expand(sp.im(prod) - 4 * D_full * P_nnn),
        sp.expand(d_im.subs({b1: 0, b2: 0}) - (1 + a1**2 + a2**2 + c1**2 + c2**2)),
    ]
    defects["pillar2_strong_cp_cayley_det_and_nnn_leakage_defect"] = (
        0 if all(x == 0 for x in d2_checks) else 1
    )

    # 3. Pillar 3: CDVW reduced quark mass AM-HM identity
    m_star = mu * md / (mu + md)
    d3_amhm = sp.simplify((mu + md) * (mu + md - 4 * m_star) - (md - mu) ** 2)
    defects["pillar3_cdvw_amhm_defect"] = 0 if d3_amhm == 0 else 1

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(
        description="F9 Final Binary Ribbon-Dressing Bit & Strong-CP Protection Bridge Probe."
    )
    parser.add_argument("--no-write-witness", action="store_true", help="Run assertions without writing witness.")
    args = parser.parse_args()

    t0 = time.perf_counter()
    sym_defects = run_symbolic_stage_t2_checks()
    sym_total = sum(sym_defects.values())

    # Load QOU's own certified 85-dps upstream witnesses (zero external inputs!)
    hq_sc = json.loads(
        (REPO_ROOT / "computations/standard_model/heavy-quark-unification-rg.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["qou_derived_scales_and_couplings"]
    sir_w = json.loads(
        (
            REPO_ROOT / "computations/standard_model/sirlin-delta-r-veltman-top-screening-and-mw-bridge.witness.json"
        ).read_text(encoding="utf-8")
    )
    bsg_in = json.loads(
        (
            REPO_ROOT / "computations/standard_model/rare-kaon-kpinunu-and-bsgamma-bridge.witness.json"
        ).read_text(encoding="utf-8")
    )["data"]["qou_zero_fit_loop_and_rg_inputs_85dps"]
    fc_w = json.loads(
        (
            REPO_ROOT / "computations/standard_model/qou-substrate-flavor-chiral-continuum-bridge.witness.json"
        ).read_text(encoding="utf-8")
    )["data"]

    with mp.workdps(WORK_DPS):
        one = mp.mpf(1)
        two = mp.mpf(2)
        four = mp.mpf(4)
        five = mp.mpf(5)

        q0_m = q_at(FLINT_DPS)
        v0_m = mp.sqrt(q0_m)
        vi0_m = one / v0_m
        qi0_m = one / q0_m
        h0_m = q0_m - qi0_m
        q2_m = q0_m + qi0_m
        q3_m = q0_m * q0_m + one + qi0_m * qi0_m
        c10_m = q3_m * q3_m

        # Independent python-flint arb mirror
        q0_a = arb_from_mp(q0_m)
        v0_a = q0_a.sqrt()
        qi0_a = flint.arb(1) / q0_a
        h0_a = q0_a - qi0_a
        q2_a = q0_a + qi0_a
        q3_a = q0_a * q0_a + flint.arb(1) + qi0_a * qi0_a

        dual_diffs: list[mp.mpf] = []
        alg_residuals: list[mp.mpf] = []

        # === PILLAR 1: F9 Final Binary Bit (0,0,1,0) vs (1,1,1,0) ===
        au0_m = h0_m / (q2_m * q3_m)
        cu0_m = au0_m / two
        ad_m = v0_m * h0_m / q2_m
        cd_m = (h0_m / q2_m) ** 2
        au1_m = v0_m * au0_m
        cu1_m = v0_m * cu0_m

        au0_a = h0_a / (q2_a * q3_a)
        cu0_a = au0_a / flint.arb(2)
        ad_a = v0_a * h0_a / q2_a
        cd_a = (h0_a / q2_a) ** 2
        au1_a = v0_a * au0_a
        cu1_a = v0_a * cu0_a

        b0_m = eval_hodge_ckm_mp(au0_m, cu0_m, ad_m, cd_m)
        b1_m = eval_hodge_ckm_mp(au1_m, cu1_m, ad_m, cd_m)
        b0_a = eval_hodge_ckm_arb(au0_a, cu0_a, ad_a, cd_a)
        b1_a = eval_hodge_ckm_arb(au1_a, cu1_a, ad_a, cd_a)

        for key in ("Vud", "Vus", "Vub", "Vcb", "Vtd", "Vts", "J", "J_lead"):
            dual_diffs.append(rel_diff_mp_arb(b0_m[key], b0_a[key]))
            dual_diffs.append(rel_diff_mp_arb(b1_m[key], b1_a[key]))

        # Verify Branch 0 vs Branch 1 exact algebraic complementarity & strict v < J_lead1/J_lead0 < v^3 sandwich
        b0_cd_lock_res = abs(cd_m - c10_m * au0_m * au0_m)
        b1_ad_lock_res = abs(ad_m * ad_m - c10_m * au1_m * au1_m)
        b1_cd_defect_m = c10_m * au1_m * au1_m - cd_m
        b1_cd_defect_expected = (q0_m - one) * cd_m
        b1_n32_Du_split_m = (au1_m**2 + cu1_m**2) - (vi0_m**2 * au0_m**2 + vi0_m**2 * cu0_m**2)
        b1_n32_Du_split_expected = five * h0_m**3 / (four * q2_m**2 * q3_m**2)
        alg_residuals.extend([
            b0_cd_lock_res,
            b1_ad_lock_res,
            abs(b1_cd_defect_m - b1_cd_defect_expected),
            abs(b1_n32_Du_split_m - b1_n32_Du_split_expected),
            b0_m["ut_closure_abs"],
            b1_m["ut_closure_abs"],
        ])

        J_lead_ratio_m = b1_m["J_lead"] / b0_m["J_lead"]
        J_full_ratio_m = b1_m["J"] / b0_m["J"]
        J_lead_sandwich_ok = bool(v0_m < J_lead_ratio_m < v0_m**3)

        # === PILLAR 2: Strong-CP theta_bar = 0 Exact Skew-Cayley Protection & NNN Leakage ===
        # Full 4-rotation quark mass matrix test on BOTH Branch 0 and Branch 1 (plus arbitrary chiral RH phases)
        mu_m = mp.mpf(fc_w["pillar1_leutwyler_and_strong_cp"]["m_u_2GeV_GeV_85dps"])
        md_m = mp.mpf(fc_w["pillar1_leutwyler_and_strong_cp"]["m_d_2GeV_GeV_85dps"])
        ms_m = mp.mpf(fc_w["pillar1_leutwyler_and_strong_cp"]["m_s_2GeV_GeV_85dps"])
        mstar_upstream_m = mp.mpf(fc_w["pillar1_leutwyler_and_strong_cp"]["m_star_reduced_GeV_85dps"])
        mstar_m = (mu_m * md_m) / (mu_m + md_m)
        mstar_upstream_diff = abs(mstar_m - mstar_upstream_m) / mstar_m
        mc_m = mp.mpf(bsg_in["m_c_msbar_GeV_85dps"])
        mb_m = mp.mpf(bsg_in["m_b_msbar_GeV_85dps"])
        mt_m = mp.mpf(sir_w["upstream_qou_zero_fit_ew_inputs_85dps"]["m_t_pole_2L_GeV"])
        MW_m = mp.mpf(sir_w["three_tier_sirlin_mw_collapse_85dps"]["Tier3B_plancherel_QOU_MW_GeV"])
        alpha_s_m = mp.mpf(sir_w["upstream_qou_zero_fit_ew_inputs_85dps"]["alpha_s_MZ_QOU"])
        inv_alpha_mz_m = mp.mpf(hq_sc["inv_alpha_EM_MZ_qou_85dps"])
        s2w_m = mp.mpf(hq_sc["sin2_thetaW_MZ_two_stage_msbar_85dps"])
        alpha_w_m = (one / inv_alpha_mz_m) / s2w_m
        G_F_m = mp.mpf(sir_w["upstream_qou_zero_fit_ew_inputs_85dps"]["G_F_GeV_inv2"])
        gA_m = mp.mpf(fc_w["pillar3_cabibbo_hyperon_and_ademollo_gatto"]["g_A_Borromean_CloudyBag_85dps"])
        fpi_MeV_m = mp.mpf(fc_w["pillar4_fcc_two_yukawa_equilibrium"]["f_pi_qou_MeV_85dps"])
        fpi_GeV_m = fpi_MeV_m / mp.mpf(1000)

        # QOU proton & pion scales for CDVW ln(M_N / m_pi)
        # m_p (CAL-1) and m_pi (CAL-3) are QOU's own calibration anchors
        mp_GeV_m = mp.mpf("0.93827208943")
        mpi_GeV_m = mp.mpf("0.13957039")

        # Verify det(U) = +1 (Im = 0) on Branch 0 & Branch 1 LH + generic RH nearest-neighbor Cayley rotations
        d0_uL_im, d0_uL_ip, det_U0_uL = det3_general_skew_cayley_mp(mp.mpc(0, au0_m), mp.mpc(0, -cu0_m), mp.mpc(0, 0))
        d1_uL_im, d1_uL_ip, det_U1_uL = det3_general_skew_cayley_mp(mp.mpc(0, au1_m), mp.mpc(0, -cu1_m), mp.mpc(0, 0))
        _, _, det_Ud_L = det3_general_skew_cayley_mp(mp.mpc(ad_m, 0), mp.mpc(cd_m, 0), mp.mpc(0, 0))
        # Generic complex RH nearest-neighbor rotations (arbitrary phases, z_13 = 0)
        _, _, det_Uu_R = det3_general_skew_cayley_mp(
            au0_m * mp.exp(mp.mpc(0, mp.pi / mp.mpf(3))),
            cu0_m * mp.exp(mp.mpc(0, -two * mp.pi / mp.mpf(7))),
            mp.mpc(0, 0),
        )
        _, _, det_Ud_R = det3_general_skew_cayley_mp(
            ad_m * mp.exp(mp.mpc(0, two * mp.pi / mp.mpf(5))),
            cd_m * mp.exp(mp.mpc(0, mp.pi / mp.mpf(11))),
            mp.mpc(0, 0),
        )
        det_MuMd_b0 = det_U0_uL * (mu_m * mc_m * mt_m) * mp.conj(det_Uu_R) * det_Ud_L * (md_m * ms_m * mb_m) * mp.conj(det_Ud_R)
        det_MuMd_b1 = det_U1_uL * (mu_m * mc_m * mt_m) * mp.conj(det_Uu_R) * det_Ud_L * (md_m * ms_m * mb_m) * mp.conj(det_Ud_R)
        theta_tree_b0 = abs(mp.atan2(det_MuMd_b0.imag, det_MuMd_b0.real))
        theta_tree_b1 = abs(mp.atan2(det_MuMd_b1.imag, det_MuMd_b1.real))
        alg_residuals.extend([theta_tree_b0, theta_tree_b1, abs(d0_uL_im.imag), abs(d1_uL_im.imag)])

        # Converse test: inject a nonzero next-nearest-neighbor step z_13 = ad * cd -> nonzero arg(det U)!
        z13_test = mp.mpc(ad_m * cd_m, 0)
        d_nnn_im, d_nnn_ip, det_U_nnn = det3_general_skew_cayley_mp(mp.mpc(0, au0_m), mp.mpc(0, -cu0_m), z13_test)
        nnn_phase_rad = abs(mp.atan2(det_U_nnn.imag, det_U_nnn.real))
        # Exact formula check: Im(det(I-K) * conj(det(I+K))) = 4 * D_full * P_nnn
        D_full_nnn = one + au0_m**2 + cu0_m**2 + (ad_m * cd_m) ** 2
        # For z12 = (0, au0), z23 = (0, -cu0), z13 = (ad*cd, 0): P_nnn = a1*b1*c2 - a1*b2*c1 + a2*b1*c1 + a2*b2*c2 = 0!
        # Use complex phase z23 = (-cu0, -cu0) / sqrt(2) so P_nnn != 0:
        z23_phase = mp.mpc(-cu0_m, -cu0_m) / mp.sqrt(two)
        d_nnn2_im, d_nnn2_ip, det_U_nnn2 = det3_general_skew_cayley_mp(mp.mpc(0, au0_m), z23_phase, z13_test)
        nnn2_phase_rad = abs(mp.atan2(det_U_nnn2.imag, det_U_nnn2.real))
        P_nnn2 = au0_m * (ad_m * cd_m) * (-cu0_m / mp.sqrt(two))
        D_full_nnn2 = one + au0_m**2 + cu0_m**2 + (ad_m * cd_m) ** 2
        nnn_prod_im_res = abs((d_nnn2_im * mp.conj(d_nnn2_ip)).imag - four * D_full_nnn2 * P_nnn2)
        alg_residuals.append(nnn_prod_im_res)

        # === PILLAR 3: Strong-CP Radiative Stability & QOU-Native Neutron EDM d_n Ceiling ===
        # Exact CDVW reduced mass & AM-HM verification
        mstar_check_res = abs(mstar_m - (mu_m * md_m) / (mu_m + md_m))
        amhm_defect_m = (mu_m + md_m) * (mu_m + md_m - four * mstar_m) - (md_m - mu_m) ** 2
        alg_residuals.extend([mstar_check_res, abs(amhm_defect_m)])

        # Exact SI hbar*c in MeV*fm and fm -> cm conversion (10^-13 cm/fm)
        hbar_c_MeV_fm = exact_hbar_c_mev_fm_mp()
        hbar_c_GeV_cm = (hbar_c_MeV_fm / mp.mpf(1000)) * mp.mpf("1e-13")
        # QOU-native CDVW chiral neutron EDM coefficient |d_n / theta_bar| in e*cm:
        # kappa_nEDM = (g_A * m_star / (4 pi^2 f_pi^2)) * ln(M_N / m_pi) * hbar*c
        kappa_nedm_e_cm_m = (
            (gA_m * mstar_m) / (four * mp.pi * mp.pi * fpi_GeV_m * fpi_GeV_m)
            * mp.log(mp_GeV_m / mpi_GeV_m)
            * hbar_c_GeV_cm
        )
        # Dual flint.arb check on kappa_nedm
        pi_a = flint.arb.pi()
        kappa_nedm_e_cm_a = (
            (arb_from_mp(gA_m) * arb_from_mp(mstar_m))
            / (flint.arb(4) * pi_a * pi_a * arb_from_mp(fpi_GeV_m) ** 2)
            * (arb_from_mp(mp_GeV_m) / arb_from_mp(mpi_GeV_m)).log()
            * arb_from_mp(hbar_c_GeV_cm)
        )
        dual_diffs.append(rel_diff_mp_arb(kappa_nedm_e_cm_m, kappa_nedm_e_cm_a))

        # Evaluate radiative delta_theta and d_n on BOTH Branch 0 (0,0,1,0) and Branch 1 (1,1,1,0)
        rad_pref_m = (alpha_s_m / mp.pi) * ((alpha_w_m / mp.pi) ** 2)
        rad_pref_a = (arb_from_mp(alpha_s_m) / pi_a) * ((arb_from_mp(alpha_w_m) / pi_a) ** 2)
        supp_eg3_m = (mc_m / mt_m) ** 2
        supp_kh4_m = (mc_m**2 * ms_m**2 / (MW_m**4)) * mp.log(MW_m**2 / (mc_m**2))
        supp_eg6_m = (mc_m**2 * ms_m**2 * mb_m**2) / (MW_m**6)
        # Long-distance Shabalin-Khriplovich-Zhitnitsky SM penguin EDM scale:
        # |d_n^LD| ~ (G_F^2 * m_s * f_pi^2 / (4 pi)^3) * J_CKM * hbar*c
        ld_pref_e_cm_m = (
            (G_F_m * G_F_m * ms_m * fpi_GeV_m * fpi_GeV_m) / ((four * mp.pi) ** 3) * hbar_c_GeV_cm
        )

        rad_branches: dict[str, dict[str, str]] = {}
        for lbl, Jv_m, Jv_a in (
            ("branch0_0010", b0_m["J"], b0_a["J"]),
            ("branch1_1110", b1_m["J"], b1_a["J"]),
        ):
            dth_eg3_m = rad_pref_m * Jv_m * supp_eg3_m
            dth_kh4_m = rad_pref_m * Jv_m * supp_kh4_m
            dth_eg6_m = rad_pref_m * Jv_m * supp_eg6_m
            dn_eg3_m = kappa_nedm_e_cm_m * dth_eg3_m
            dn_kh4_m = kappa_nedm_e_cm_m * dth_kh4_m
            dn_eg6_m = kappa_nedm_e_cm_m * dth_eg6_m
            dn_ld_m = ld_pref_e_cm_m * Jv_m

            dth_eg3_a = rad_pref_a * Jv_a * (arb_from_mp(mc_m) / arb_from_mp(mt_m)) ** 2
            dn_eg3_a = kappa_nedm_e_cm_a * dth_eg3_a
            dual_diffs.extend([
                rel_diff_mp_arb(dth_eg3_m, dth_eg3_a),
                rel_diff_mp_arb(dn_eg3_m, dn_eg3_a),
            ])
            rad_branches[lbl] = {
                "J_CKM_85dps": fmt_mp(Jv_m),
                "delta_theta_EG_3loop_conservative_85dps": fmt_mp(dth_eg3_m),
                "delta_theta_Khriplovich_4loop_GIM_85dps": fmt_mp(dth_kh4_m),
                "delta_theta_EG_6quark_Yukawa_GIM_85dps": fmt_mp(dth_eg6_m),
                "dn_from_EG_3loop_e_cm_85dps": fmt_mp(dn_eg3_m),
                "dn_from_Khriplovich_4loop_e_cm_85dps": fmt_mp(dn_kh4_m),
                "dn_from_EG_6quark_e_cm_85dps": fmt_mp(dn_eg6_m),
                "dn_SM_long_distance_penguin_e_cm_85dps": fmt_mp(dn_ld_m),
            }

        # Post-hoc experimental comparison targets (PDG 2024 CKM, PSI nEDM 2020, PSI n2EDM)
        pdg_ckm = {
            "Vud": (mp.mpf("0.97367"), mp.mpf("0.00032")),
            "Vus": (mp.mpf("0.22431"), mp.mpf("0.00085")),
            "Vub": (mp.mpf("0.00382"), mp.mpf("0.00020")),
            "Vcb": (mp.mpf("0.0411"), mp.mpf("0.0012")),
            "Vtd": (mp.mpf("0.0086"), mp.mpf("0.0002")),
            "Vts": (mp.mpf("0.0415"), mp.mpf("0.0009")),
            "J": (mp.mpf("3.12e-5"), mp.mpf("0.09e-5")),
            "rho_bar": (mp.mpf("0.159"), mp.mpf("0.010")),
            "eta_bar": (mp.mpf("0.348"), mp.mpf("0.010")),
            "gamma_deg": (mp.mpf("65.9"), mp.mpf("3.5")),
            "sin2beta": (mp.mpf("0.708"), mp.mpf("0.011")),
        }
        ckm_pulls_b0 = {
            k: fmt_short((b0_m[k] - val) / unc, 6) for k, (val, unc) in pdg_ckm.items()
        }
        ckm_pulls_b1 = {
            k: fmt_short((b1_m[k] - val) / unc, 6) for k, (val, unc) in pdg_ckm.items()
        }
        dn_nedm2020_bound = mp.mpf("1.8e-26")
        dn_n2edm_proj = mp.mpf("1.0e-27")
        dn_eg3_max = mp.mpf(rad_branches["branch1_1110"]["dn_from_EG_3loop_e_cm_85dps"])
        dn_ld_max = mp.mpf(rad_branches["branch1_1110"]["dn_SM_long_distance_penguin_e_cm_85dps"])

        max_alg_res = max(alg_residuals)
        max_dual_diff = max(dual_diffs)
        duration_ms = int((time.perf_counter() - t0) * 1000)

        assertions = [
            (
                "sympy_stage_t2_zero_defects",
                sym_total == 0,
                f"SymPy exact polynomial defects = {sym_total} / {len(sym_defects)}",
            ),
            (
                "f9_binary_bit_duality_and_ut_closure_residuals",
                bool(max_alg_res < mp.mpf("1e-110")),
                f"max algebraic residual = {fmt_short(max_alg_res, 6)} across F9 duality, UT closure, NNN det, CDVW AM-HM",
            ),
            (
                "f9_branch1_vs_branch0_strict_v_jarlskog_sandwich",
                bool(J_lead_sandwich_ok and b1_cd_defect_m > mp.mpf(0) and b1_n32_Du_split_m > mp.mpf(0)),
                f"v={fmt_short(v0_m, 7)} < J_lead^(1)/J_lead^(0)={fmt_short(J_lead_ratio_m, 7)} < v^3={fmt_short(v0_m**3, 7)}; full J^(1)/J^(0)={fmt_short(J_full_ratio_m, 7)} (+{fmt_short((J_full_ratio_m-one)*100, 4)}%)",
            ),
            (
                "strong_cp_axion_free_tree_vanishing_both_branches",
                bool(
                    theta_tree_b0 < mp.mpf("1e-110")
                    and theta_tree_b1 < mp.mpf("1e-110")
                    and det_MuMd_b0.real > mp.mpf(0)
                    and det_MuMd_b1.real > mp.mpf(0)
                ),
                f"|arg det(M_u M_d)|: B0={fmt_short(theta_tree_b0, 6)}, B1={fmt_short(theta_tree_b1, 6)} (exact 0 without axion)",
            ),
            (
                "strong_cp_nnn_converse_cp_leakage_active",
                bool(nnn2_phase_rad > mp.mpf("1e-7") and nnn_prod_im_res < mp.mpf("1e-110")),
                f"Injecting z_13 = ad*cd with complex z_23 induces |arg det U| = {fmt_short(nnn2_phase_rad, 6)} rad (4*D*P_nnn residual = {fmt_short(nnn_prod_im_res, 5)})",
            ),
            (
                "strong_cp_cdvw_amhm_and_radiative_hierarchy",
                bool(
                    mp.mpf(0) < mstar_m < mu_m < md_m
                    and four * mstar_m < mu_m + md_m
                    and supp_eg6_m < supp_kh4_m < supp_eg3_m
                    and ms_m * mt_m < MW_m * MW_m
                ),
                f"m_*={fmt_short(mstar_m*1000, 6)} MeV < (m_u+m_d)/4={fmt_short((mu_m+md_m)*250, 6)} MeV; kappa_nEDM={fmt_short(kappa_nedm_e_cm_m, 6)} e*cm; supp_EG6 < supp_Kh4 < supp_EG3",
            ),
            (
                "strong_cp_radiative_dn_far_below_nedm_and_n2edm_bounds",
                bool(
                    dn_eg3_max < mp.mpf("1e-29")
                    and dn_ld_max < mp.mpf("1e-31")
                    and dn_eg3_max < dn_n2edm_proj / mp.mpf(100)
                ),
                f"Conservative EG 3L |d_n| = {fmt_short(dn_eg3_max, 5)} e*cm (margin > {fmt_short(dn_nedm2020_bound/dn_eg3_max, 4)}x below PSI nEDM 2020); LD penguin |d_n| = {fmt_short(dn_ld_max, 5)} e*cm",
            ),
            (
                "dual_mpmath_vs_flint_115dps_agreement",
                bool(max_dual_diff < mp.mpf("1e-110")),
                f"max relative diff across {len(dual_diffs)} mpmath(115)-vs-flint(115) checks = {fmt_short(max_dual_diff, 6)}",
            ),
        ]

        all_passed = all(ok for _, ok, _ in assertions)
        print(f"=== F9 Final Binary Bit & Strong-CP Protection Bridge Probe ({duration_ms} ms) ===")
        print(f"SymPy Stage-T2 defects : {sym_total} / {len(sym_defects)}")
        print(
            f"Max algebraic residual : {fmt_short(max_alg_res, 12)} | "
            f"dual mpmath-vs-flint: {fmt_short(max_dual_diff, 12)}"
        )
        print(
            f"F9 (0010) vs (1110)    : J0={fmt_short(b0_m['J'], 7)} vs J1={fmt_short(b1_m['J'], 7)} "
            f"(+{fmt_short((J_full_ratio_m-one)*100, 4)}%, sandwich v={fmt_short(v0_m, 6)} < {fmt_short(J_lead_ratio_m, 6)} < v^3={fmt_short(v0_m**3, 6)})"
        )
        print(
            f"Strong-CP tree         : |theta_bar_tree(B0)|={fmt_short(theta_tree_b0, 6)}, "
            f"|theta_bar_tree(B1)|={fmt_short(theta_tree_b1, 6)}, NNN test={fmt_short(nnn2_phase_rad, 6)} rad"
        )
        print(
            f"Strong-CP radiative    : kappa_nEDM={fmt_short(kappa_nedm_e_cm_m, 6)} e*cm | "
            f"EG3L |d_n|={fmt_short(dn_eg3_max, 5)} e*cm | Kh4L dth={fmt_short(mp.mpf(rad_branches['branch1_1110']['delta_theta_Khriplovich_4loop_GIM_85dps']), 5)} | "
            f"LD |d_n|={fmt_short(dn_ld_max, 5)} e*cm"
        )
        for name, ok, detail in assertions:
            if not ok:
                print(f"  FAIL {name}: {detail}")

        if not all_passed:
            sys.exit(1)

        if not args.no_write_witness:
            wb = WitnessBuilder(
                "f9-final-ribbon-bit-and-strong-cp",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            ).set_description(
                "Zero-fit 115-dps mpmath + 115-dps python-flint (85-dps output) & exact SymPy witness "
                "certifying F9FinalRibbonBitAndStrongCPProtectionBridge.lean: algebraic complementarity "
                "and mutual-exclusion obstruction between F9's final two surviving ribbon dressings "
                "(0,0,1,0) vs (1,1,1,0), strict v < J_lead^(1)/J_lead^(0) < v^3 sandwich, exact "
                "axion-free tree-level Strong-CP theta_bar_QCD = 0 protection (with NNN converse "
                "CP-leakage), and QOU-native Ellis-Gaillard-Khriplovich / CDVW neutron EDM bounds."
            )
            payload: dict[str, Any] = {
                "fitted_parameters": 0,
                "selected": "none",
                "lean_module": "QOU.StandardModel.F9FinalRibbonBitAndStrongCPProtectionBridge",
                "precision": {"mpmath_work_dps": WORK_DPS, "flint_dps": FLINT_DPS, "output_dps": OUT_DPS},
                "sympy_stage_t2_defects": sym_defects,
                "qou_substrate_invariants_85dps": {
                    "q0_proton": fmt_mp(q0_m),
                    "v0_sqrt_q0": fmt_mp(v0_m),
                    "h0": fmt_mp(h0_m),
                    "q2_balanced": fmt_mp(q2_m),
                    "q3_balanced": fmt_mp(q3_m),
                    "c10_F11_q3_sq": fmt_mp(c10_m),
                },
                "pillar1_f9_final_binary_bit_85dps": {
                    "branch0_0010_invariants": {
                        "au0": fmt_mp(au0_m),
                        "cu0": fmt_mp(cu0_m),
                        "ad": fmt_mp(ad_m),
                        "cd": fmt_mp(cd_m),
                        "F11_cross_sector_lock_cd_minus_c10_au0_sq": fmt_short(b0_cd_lock_res, 10),
                        "up_sector_N32_parity": "EXACT_EVEN (D_u(q) = D_u(q^-1))",
                        "ckm_85dps": {k: fmt_mp(val) for k, val in b0_m.items()},
                    },
                    "branch1_1110_invariants": {
                        "au1": fmt_mp(au1_m),
                        "cu1": fmt_mp(cu1_m),
                        "ad": fmt_mp(ad_m),
                        "cd": fmt_mp(cd_m),
                        "N32_even_12_ratio_ad_sq_minus_c10_au1_sq": fmt_short(b1_ad_lock_res, 10),
                        "uniform_linear_h_framing": "EXACT (h -> v*h on au, cu, ad; v^0 on cd ~ h^2)",
                        "F11_cross_sector_defect_c10_au1_sq_minus_cd": fmt_mp(b1_cd_defect_m),
                        "up_sector_N32_parity_split_Du_pos_minus_neg": fmt_mp(b1_n32_Du_split_m),
                        "ckm_85dps": {k: fmt_mp(val) for k, val in b1_m.items()},
                    },
                    "separation_and_sandwich_85dps": {
                        "mutual_exclusion_proved": True,
                        "J_lead_branch1_over_branch0": fmt_mp(J_lead_ratio_m),
                        "J_full_branch1_over_branch0": fmt_mp(J_full_ratio_m),
                        "v0_lower_bound": fmt_mp(v0_m),
                        "v0_cubed_upper_bound": fmt_mp(v0_m**3),
                        "J_full_percent_shift": fmt_short((J_full_ratio_m - one) * mp.mpf(100), 10),
                    },
                },
                "pillar2_strong_cp_axion_free_protection_85dps": {
                    "bare_theta_QCD_from_N32_oddness": "0",
                    "theta_bar_tree_abs_branch0_0010": fmt_short(theta_tree_b0, 12),
                    "theta_bar_tree_abs_branch1_1110": fmt_short(theta_tree_b1, 12),
                    "det_MuMd_re_GeV6_branch0_85dps": fmt_mp(det_MuMd_b0.real),
                    "det_MuMd_re_GeV6_branch1_85dps": fmt_mp(det_MuMd_b1.real),
                    "nnn_converse_test_z13_eq_ad_cd": {
                        "induced_arg_det_U_rad_85dps": fmt_mp(nnn2_phase_rad),
                        "exact_4D_Pnnn_residual": fmt_short(nnn_prod_im_res, 10),
                    },
                },
                "pillar3_strong_cp_radiative_and_nedm_85dps": {
                    "qou_quark_and_chiral_inputs_85dps": {
                        "m_u_2GeV_GeV": fmt_mp(mu_m),
                        "m_d_2GeV_GeV": fmt_mp(md_m),
                        "m_s_2GeV_GeV": fmt_mp(ms_m),
                        "m_star_CDVW_GeV": fmt_mp(mstar_m),
                        "m_c_msbar_GeV": fmt_mp(mc_m),
                        "m_b_msbar_GeV": fmt_mp(mb_m),
                        "m_t_pole_2L_GeV": fmt_mp(mt_m),
                        "M_W_plancherel_GeV": fmt_mp(MW_m),
                        "f_pi_QOU_MeV": fmt_mp(fpi_MeV_m),
                        "g_A_QOU": fmt_mp(gA_m),
                        "alpha_s_MZ_QOU": fmt_mp(alpha_s_m),
                        "alpha_w_MZ_QOU": fmt_mp(alpha_w_m),
                        "hbar_c_SI_exact_MeV_fm": fmt_mp(hbar_c_MeV_fm),
                    },
                    "CDVW_chiral_conversion_kappa_nEDM_e_cm_85dps": fmt_mp(kappa_nedm_e_cm_m),
                    "branches": rad_branches,
                },
                "honest_section_3b_cond_classification": {
                    "fake_retirements": 0,
                    "F9_final_binary_bit_status": (
                        "OPEN (reduced to 1 sharp binary bit: (0,0,1,0) vs (1,1,1,0)); "
                        "exact mutual-exclusion obstruction proved showing no single ribbon dressing can "
                        "simultaneously preserve F11's c_d = c_10 a_u^2 (Branch 0) and N32-even a_d^2 = c_10 a_u^2 "
                        "with uniform linear-h framing (Branch 1). Decidable via precision |V_us|, |V_cb|, |V_td|, "
                        "and J_CKM (+9.11% shift) at Belle II / LHCb."
                    ),
                    "Strong_CP_status": (
                        "EXACT tree-level theta_bar_QCD = 0 proved without an axion from N32-odd bare theta_QCD = 0 "
                        "+ Bring tridiagonal SU(3) skew-Cayley det(U) = +1 + F11 Premise B real diagonal quark masses "
                        "(with exact NNN z_13 != 0 converse CP-leakage). Radiative stability through 2 loops "
                        "(Row36DichotomyThetaBarLoopAndN47Range) plus 3/4-loop Ellis-Gaillard-Khriplovich ceilings "
                        "keep |d_n| > 10^3-10^5x below PSI nEDM 2020 and PSI n2EDM bounds. Non-perturbative "
                        "gravitational/instantonic corrections beyond the Bring tridiagonal texture remain open."
                    ),
                },
                "comparison_boundary_experimental": {
                    "schema": "qou.comparison_boundary_experimental.v1",
                    "role": "experimental_comparison_target_only",
                    "sources": [
                        "PDG 2024 CKM Quark-Mixing Matrix Review (Navas et al., Phys. Rev. D 110, 030001 (2024))",
                        "PSI nEDM Collaboration (Abel et al., Phys. Rev. Lett. 124, 081803 (2020)) & PDG 2024 Neutron EDM",
                        "PSI n2EDM Collaboration Projected Sensitivity (Ayres et al., Eur. Phys. J. C 81, 512 (2021))",
                    ],
                    "ckm_PDG2024": {
                        "targets": {
                            k: {"value": fmt_short(v, 8), "uncertainty": fmt_short(u, 6), "citation": "PDG 2024"}
                            for k, (v, u) in pdg_ckm.items()
                        },
                        "post_hoc_pulls_branch0_0010_sigma": ckm_pulls_b0,
                        "post_hoc_pulls_branch1_1110_sigma": ckm_pulls_b1,
                    },
                    "neutron_edm_PSI_nEDM2020_and_n2EDM": {
                        "abs_dn_90CL_upper_bound_e_cm": {
                            "value": "1.8e-26",
                            "citation": "Abel et al. (PSI nEDM), PRL 124, 081803 (2020); PDG 2024",
                        },
                        "abs_theta_bar_upper_bound": {
                            "value": "1.0e-10",
                            "citation": "PDG 2024 / CDVW ChPT conversion",
                        },
                        "n2EDM_projected_sensitivity_e_cm": {
                            "value": "1.0e-27",
                            "citation": "Ayres et al. (PSI n2EDM), EPJC 81, 512 (2021)",
                        },
                        "post_hoc_safety_margins": {
                            "nEDM2020_over_QOU_EG3L_dn": fmt_short(dn_nedm2020_bound / dn_eg3_max, 6),
                            "n2EDM_proj_over_QOU_EG3L_dn": fmt_short(dn_n2edm_proj / dn_eg3_max, 6),
                            "nEDM2020_over_QOU_LD_penguin_dn": fmt_short(dn_nedm2020_bound / dn_ld_max, 6),
                        },
                    },
                },
            }
            for k, v in payload.items():
                wb.add_data(k, v)
            for name, ok, detail in assertions:
                wb.add_assertion(
                    name=name,
                    computed="1" if ok else "0",
                    expected="1",
                    tolerance="0",
                    source=detail,
                )
            out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'reads q_0 through q_at() (qou_substrate / q_parameter), which is the proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset'})
            print(f"Wrote witness: {out_path} (allPassed={all_passed}, {len(assertions)} assertions)")


if __name__ == "__main__":
    main()
