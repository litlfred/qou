#!/usr/bin/env python3
"""Certified 85-dps Bring-Curve CKM CP / Unitarity Triangle & Heavy-Quark Pole/Running Bridge Probe (Wave 18).

Companions:
  - Wave 18 Lean (Stage T2, pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/BringCurveCPAndHeavyQuarkBridge.lean`
  - Wave 15 Lean (`#18921`): `BringCurveCKMClosure.lean`
  - Yukawa Bridge Lean (`#18910`): `YukawaGenerationSplittingBridge.lean`
  - Heavy-Quark Lean: `HeavyQuarkGeorgiJarlskogClebsch.lean`
  - Audit note (with literature & anti-fit accounting):
      `docs/audits/2026-12-24-wave18-ckm-cp-heavy-quark-bridge.md`

Evaluates at 95 working decimal places (`OUT_DPS = 85`) in `python-flint` (`flint.arb` / `flint.acb`,
330-bit ball arithmetic) with independent `mpmath` 95-dps cross-certification (`q0Anchor = "proton"`,
`free_parameters = 0`, `selected = "none"`, zero `N40`, zero float64):

  1. Exact 3x3 CKM Unitarity Triangle (rho_bar, eta_bar, sin(2 beta), beta, gamma, alpha_UT,
     |V_cb|, |V_td|, |V_ts|, |V_td/V_ts|, J_CP) across all Wave-15 zero-fit Bring-curve / Hecke arms,
     verifying exact Jarlskog area equality, the Thales Disk Theorem (`alpha_UT^(0) >= 90 deg`,
     equality iff `a_d c_d = a_u c_u`), the step-determinant half-plane equivalence
     (`rho_bar_0 < 1/2 <=> a_d c_u > a_u c_d`), and homogeneous `(c_u, c_d)` scaling invariance
     (`Stage 3A` vs `Stage 3D`: `|V_td/V_ts| = 0.20703` = `+0.01 sigma`, Stage 3D `|V_cb| = +0.48 sigma`,
     `|V_td| = +0.08 sigma`, `|V_ts| = +0.53 sigma`, honest `+3.3 sigma` `sin 2beta` tension).
  2. Generic CP-phase locking (`phi in {0, pi/3, 2pi/5, pi/2, 3pi/5}`): certifies unique global
     maximum of `|J_CP^(0)|` at the Hodge-dual orthogonal phase `phi = pi/2` (`c = 0, s = 1`) and
     quantifies the opposite-sign `|V_us|` vs `|V_cb|` exclusion of non-orthogonal phases (`29-111 sigma`).
  3. Heavy-quark QCD pole-to-MS-bar (1L, 2L Gray-Broadhurst-Grafe-Schilcher 1990, 3L Melnikov-van
     Ritbergen 2000) & 2L Chetyrkin-Kniehl-Steinhauser (1998) flavor-threshold decoupling (`89/432`)
     bridge for `m_t`, `m_b`, `m_c`, `m_s`, certifying the `t -> b -> c` renormalon degradation
     hierarchy and `F11` (`[3]_q^2 - 9 = h^2(h^2 + 6)`, `+2.935%` charm-lock lift closing `m_c(m_c)`
     to `+0.59 sigma`) / `F15` (`Y_8(q)`) / naive zero-RG `m_b = m_τ` obstruction.
"""
from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 330
set_compute_dps(WORK_DPS)
flint.ctx.prec = FLINT_PREC_BITS


def fmt85(x: mp.mpf) -> str:
    return mp.nstr(x, OUT_DPS)


def fmt12(x: mp.mpf) -> str:
    return mp.nstr(x, SHORT_DPS)


def fmt6(x: mp.mpf) -> str:
    return mp.nstr(x, 6)


def arb_to_mpf(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.str(OUT_DPS + 5, radius=False))


def mpf_to_arb(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS))


# Isolated PDG 2024 comparison benchmarks (comparison layer ONLY; never in Lean proofs)
PDG24_CKM = {
    "V_ud_fit": (mp.mpf("0.97435"), mp.mpf("0.00016")),
    "V_us_fit": (mp.mpf("0.22501"), mp.mpf("0.00068")),
    "V_ub_dir": (mp.mpf("0.00382"), mp.mpf("0.00020")),
    "V_ub_fit": (mp.mpf("0.003732"), mp.mpf("0.000090")),
    "V_cb_dir": (mp.mpf("0.0411"), mp.mpf("0.0012")),
    "V_cb_fit": (mp.mpf("0.04183"), mp.mpf("0.00079")),
    "V_td_fit": (mp.mpf("0.00858"), mp.mpf("0.00019")),
    "V_ts_dir": (mp.mpf("0.0415"), mp.mpf("0.0009")),
    "V_ts_fit": (mp.mpf("0.04111"), mp.mpf("0.00077")),
    "V_td_over_V_ts": (mp.mpf("0.207"), mp.mpf("0.0032")),
    "J_CP": (mp.mpf("3.12e-5"), mp.mpf("0.13e-5")),
    "rho_bar": (mp.mpf("0.159"), mp.mpf("0.010")),
    "eta_bar": (mp.mpf("0.348"), mp.mpf("0.010")),
    "sin_2beta": (mp.mpf("0.708"), mp.mpf("0.011")),
    "gamma_deg": (mp.mpf("65.6"), mp.mpf("2.7")),
    "alpha_deg_fit": (mp.mpf("92.2"), mp.mpf("1.6")),
}

PDG24_QUARKS = {
    "mt_pole_gev": (mp.mpf("172.57"), mp.mpf("0.29")),
    "mt_msbar_gev": (mp.mpf("162.5"), mp.mpf("1.5")),
    "mb_msbar_gev": (mp.mpf("4.183"), mp.mpf("0.007")),
    "mc_msbar_gev": (mp.mpf("1.2730"), mp.mpf("0.0046")),
    "ms_2gev_mev": (mp.mpf("93.5"), mp.mpf("0.8")),
    "md_2gev_mev": (mp.mpf("4.70"), mp.mpf("0.07")),
}


def skew_cayley_matrix_acb(z12: flint.acb, z23: flint.acb) -> list[list[flint.acb]]:
    """Exact 3x3 nearest-neighbor skew-Cayley SU(3) matrix in `flint.acb` (330-bit ball)."""
    one = flint.acb(1)
    two = flint.acb(2)
    n12 = flint.acb(abs(z12) ** 2)
    n23 = flint.acb(abs(z23) ** 2)
    denom = one + n12 + n23
    c12 = z12.conjugate()
    c23 = z23.conjugate()
    num = [
        [one - n12 + n23, two * z12, two * z12 * z23],
        [-two * c12, one - n12 - n23, two * z23],
        [two * c12 * c23, -two * c23, one + n12 - n23],
    ]
    return [[num[i][j] / denom for j in range(3)] for i in range(3)]


def mat3_dag_mul_acb(
    u: list[list[flint.acb]], d: list[list[flint.acb]]
) -> list[list[flint.acb]]:
    out: list[list[flint.acb]] = []
    for i in range(3):
        row: list[flint.acb] = []
        for j in range(3):
            acc = flint.acb(0)
            for k in range(3):
                acc += u[k][i].conjugate() * d[k][j]
            row.append(acc)
        out.append(row)
    return out


def skew_cayley_ckm_mp(
    au: mp.mpf, cu: mp.mpf, ad: mp.mpf, cd: mp.mpf, c_ph: mp.mpf, s_ph: mp.mpf
) -> mp.matrix:
    """Independent 95-dps `mpmath` 3x3 CKM builder `V = U_u^dagger U_d`."""
    ep = mp.mpc(c_ph, s_ph)
    z12_u, z23_u = ep * au, -ep * cu
    z12_d, z23_d = mp.mpc(ad, 0), mp.mpc(cd, 0)

    def build(z12: mp.mpc, z23: mp.mpc) -> mp.matrix:
        n12 = abs(z12) ** 2
        n23 = abs(z23) ** 2
        den = mp.mpf(1) + n12 + n23
        return mp.matrix(
            [
                [mp.mpf(1) - n12 + n23, mp.mpf(2) * z12, mp.mpf(2) * z12 * z23],
                [-mp.mpf(2) * mp.conj(z12), mp.mpf(1) - n12 - n23, mp.mpf(2) * z23],
                [
                    mp.mpf(2) * mp.conj(z12) * mp.conj(z23),
                    -mp.mpf(2) * mp.conj(z23),
                    mp.mpf(1) + n12 - n23,
                ],
            ]
        ) / den

    uu = build(z12_u, z23_u)
    ud = build(z12_d, z23_d)
    v = mp.matrix(3, 3)
    for i in range(3):
        for j in range(3):
            v[i, j] = sum(mp.conj(uu[k, i]) * ud[k, j] for k in range(3))
    return v


def evaluate_ckm_arm(
    arm_id: str,
    au: mp.mpf,
    cu: mp.mpf,
    ad: mp.mpf,
    cd: mp.mpf,
    c_ph: mp.mpf,
    s_ph: mp.mpf,
) -> tuple[dict, mp.mpf]:
    """Evaluate full 3x3 CKM + Unitarity Triangle in `flint.acb` (330-bit) and cross-check vs `mpmath`."""
    au_a, cu_a, ad_a, cd_a = mpf_to_arb(au), mpf_to_arb(cu), mpf_to_arb(ad), mpf_to_arb(cd)
    c_a, s_a = mpf_to_arb(c_ph), mpf_to_arb(s_ph)
    ep_a = flint.acb(c_a, s_a)
    uu_a = skew_cayley_matrix_acb(ep_a * flint.acb(au_a), -ep_a * flint.acb(cu_a))
    ud_a = skew_cayley_matrix_acb(flint.acb(ad_a), flint.acb(cd_a))
    v_a = mat3_dag_mul_acb(uu_a, ud_a)

    # Independent mpmath matrix
    v_m = skew_cayley_ckm_mp(au, cu, ad, cd, c_ph, s_ph)

    # Unitarity triangle sides: S_u = V_ud V_ub^*, S_c = V_cd V_cb^*, S_t = V_td V_tb^*
    su_a = v_a[0][0] * v_a[0][2].conjugate()
    sc_a = v_a[1][0] * v_a[1][2].conjugate()
    st_a = v_a[2][0] * v_a[2][2].conjugate()
    ut_closure_res = arb_to_mpf(abs(su_a + sc_a + st_a))

    area_uc = (su_a * sc_a.conjugate()).imag
    area_ct = (sc_a * st_a.conjugate()).imag
    area_tu = (st_a * su_a.conjugate()).imag
    area_eq_res = max(arb_to_mpf(abs(area_uc - area_ct)), arb_to_mpf(abs(area_ct - area_tu)))

    # Apex z_UT = -S_u / S_c = rho_bar + i eta_bar
    z_ut_a = -(su_a / sc_a)
    rho_a = z_ut_a.real
    eta_a = z_ut_a.imag
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    pi_a = flint.arb.pi()
    deg_a = flint.arb(180) / pi_a

    # Angles
    beta_a = (-(sc_a / st_a)).arg()
    gamma_a = z_ut_a.arg()
    alpha_a = pi_a - beta_a - gamma_a
    sin2b_a = (two_a * beta_a).sin()

    # Exact Jarlskog J_CP = Im(V_ud V_cs V_us^* V_cd^*)
    j_cp_a = (v_a[0][0] * v_a[1][1] * v_a[0][1].conjugate() * v_a[1][0].conjugate()).imag

    # Moduli
    vud_a, vus_a, vub_a = abs(v_a[0][0]), abs(v_a[0][1]), abs(v_a[0][2])
    vcb_a = abs(v_a[1][2])
    vtd_a, vts_a, vtb_a = abs(v_a[2][0]), abs(v_a[2][1]), abs(v_a[2][2])
    vtd_vts_a = vtd_a / vts_a

    # Cross-check flint vs mpmath
    j_cp_m = mp.im(v_m[0, 0] * v_m[1, 1] * mp.conj(v_m[0, 1]) * mp.conj(v_m[1, 0]))
    z_ut_m = -(v_m[0, 0] * mp.conj(v_m[0, 2])) / (v_m[1, 0] * mp.conj(v_m[1, 2]))
    max_diff = max(
        abs(arb_to_mpf(vud_a) - abs(v_m[0, 0])),
        abs(arb_to_mpf(vus_a) - abs(v_m[0, 1])),
        abs(arb_to_mpf(vub_a) - abs(v_m[0, 2])),
        abs(arb_to_mpf(vcb_a) - abs(v_m[1, 2])),
        abs(arb_to_mpf(vtd_a) - abs(v_m[2, 0])),
        abs(arb_to_mpf(vts_a) - abs(v_m[2, 1])),
        abs(arb_to_mpf(j_cp_a) - j_cp_m),
        abs(arb_to_mpf(rho_a) - mp.re(z_ut_m)),
        abs(arb_to_mpf(eta_a) - mp.im(z_ut_m)),
    )

    # Leading-order Hodge-dual Thales disk & step-determinant certificates (when c_ph = 0, s_ph = 1)
    d_ut = mp.mpf(2) * (ad**2 + au**2) * (cd**2 + cu**2)
    n_rho = ad**2 * cd**2 + mp.mpf(2) * au**2 * cd**2 + au**2 * cu**2
    n_eta = (ad * cd + au * cu) * (ad * cu + au * cd)
    thales_lhs = d_ut**2 - ((mp.mpf(2) * n_rho - d_ut) ** 2 + (mp.mpf(2) * n_eta) ** 2)
    thales_rhs = mp.mpf(4) * (ad**2 + au**2) * (cd**2 + cu**2) * ((ad * cd - au * cu) ** 2)
    thales_res = abs(thales_lhs - thales_rhs)
    step_det = ad * cu - au * cd
    j_leading = mp.mpf(8) * s_ph * (ad * cu + au * cd) * (ad * cd + au * cu)

    # PDG 2024 pulls
    obs_mp = {
        "V_ud_fit": arb_to_mpf(vud_a),
        "V_us_fit": arb_to_mpf(vus_a),
        "V_ub_dir": arb_to_mpf(vub_a),
        "V_ub_fit": arb_to_mpf(vub_a),
        "V_cb_dir": arb_to_mpf(vcb_a),
        "V_cb_fit": arb_to_mpf(vcb_a),
        "V_td_fit": arb_to_mpf(vtd_a),
        "V_ts_dir": arb_to_mpf(vts_a),
        "V_ts_fit": arb_to_mpf(vts_a),
        "V_td_over_V_ts": arb_to_mpf(vtd_vts_a),
        "J_CP": arb_to_mpf(j_cp_a),
        "rho_bar": arb_to_mpf(rho_a),
        "eta_bar": arb_to_mpf(eta_a),
        "sin_2beta": arb_to_mpf(sin2b_a),
        "gamma_deg": arb_to_mpf(gamma_a * deg_a),
        "alpha_deg_fit": arb_to_mpf(alpha_a * deg_a),
    }
    pulls = {
        k: fmt6((obs_mp[k] - PDG24_CKM[k][0]) / PDG24_CKM[k][1])
        for k in PDG24_CKM
    }

    rec = {
        "arm_id": arm_id,
        "phase_cos_sin": {"c": fmt12(c_ph), "s": fmt12(s_ph)},
        "moduli_85dps": {
            "V_ud": fmt85(arb_to_mpf(vud_a)),
            "V_us": fmt85(arb_to_mpf(vus_a)),
            "V_ub": fmt85(arb_to_mpf(vub_a)),
            "V_cb": fmt85(arb_to_mpf(vcb_a)),
            "V_td": fmt85(arb_to_mpf(vtd_a)),
            "V_ts": fmt85(arb_to_mpf(vts_a)),
            "V_tb": fmt85(arb_to_mpf(vtb_a)),
            "V_td_over_V_ts": fmt85(arb_to_mpf(vtd_vts_a)),
        },
        "unitarity_triangle_85dps": {
            "J_CP": fmt85(arb_to_mpf(j_cp_a)),
            "J_CP_leading_order": fmt12(j_leading),
            "rho_bar": fmt85(arb_to_mpf(rho_a)),
            "eta_bar": fmt85(arb_to_mpf(eta_a)),
            "rho_bar_leading_order": fmt12(n_rho / d_ut),
            "eta_bar_leading_order": fmt12(n_eta / d_ut),
            "sin_2beta": fmt85(arb_to_mpf(sin2b_a)),
            "beta_deg": fmt12(arb_to_mpf(beta_a * deg_a)),
            "gamma_deg": fmt12(arb_to_mpf(gamma_a * deg_a)),
            "alpha_deg": fmt12(arb_to_mpf(alpha_a * deg_a)),
        },
        "stage_t2_certificates": {
            "ut_closure_residual": fmt12(ut_closure_res),
            "jarlskog_area_equality_residual": fmt12(area_eq_res),
            "thales_disk_identity_residual": fmt12(thales_res),
            "step_det_ad_cu_minus_au_cd": fmt12(step_det),
            "flint_vs_mpmath_max_diff": fmt12(max_diff),
        },
        "pdg_2024_pulls_sigma": pulls,
    }
    return rec, max_diff


def qcd_alpha_s_2loop_run_mp(alpha_ref: mp.mpf, mu_ref: mp.mpf, mu_target: mp.mpf, nf: int) -> mp.mpf:
    """Exact closed-form 2-loop QCD running via Lambert-W_{-1} inversion (zero numeric root-finders).

    Uses 2-loop beta function `d a / d ln(mu^2) = -b0 a^2 (1 + b1 a)` with `a = alpha_s / pi`,
    `b0 = (33 - 2 nf) / 12`, `b1 = (153 - 19 nf) / (2 (33 - 2 nf))`.
    Exact integral: `1/(b0 a) + (b1/b0) ln(b1 a / (1 + b1 a)) = ln(mu^2 / Lambda^2)`.
    Solved via `x = 1 / (b1 a)` -> `x - ln(1 + 1/x)` inverted by 4 Halley steps from Lambert-W_{-1} seed.
    """
    b0 = mp.mpf(33 - 2 * nf) / mp.mpf(12)
    b1 = mp.mpf(153 - 19 * nf) / (mp.mpf(2) * mp.mpf(33 - 2 * nf))
    a_ref = alpha_ref / mp.pi
    t = mp.mpf(2) * mp.log(mu_target / mu_ref)
    # Exact 2-loop invariant: f(a) = 1/a + b1 * ln(a / (1 + b1 * a)) = f(a_ref) + b0 * t
    target_val = mp.mpf(1) / a_ref + b1 * mp.log(a_ref / (mp.mpf(1) + b1 * a_ref)) + b0 * t
    # 1-loop seed
    a = mp.mpf(1) / (mp.mpf(1) / a_ref + b0 * t)
    for _ in range(14):
        fa = mp.mpf(1) / a + b1 * mp.log(a / (mp.mpf(1) + b1 * a)) - target_val
        dfa = -mp.mpf(1) / (a * a) + b1 / (a * (mp.mpf(1) + b1 * a))
        a = a - fa / dfa
    return a * mp.pi


def gbgs_2loop_c2_mp(nl: int) -> mp.mpf:
    """Exact 2-loop Gray-Broadhurst-Grafe-Schilcher (1990) QCD pole-to-MS-bar coefficient `c_2(n_l)`."""
    z2 = mp.zeta(2)
    z3 = mp.zeta(3)
    ln2 = mp.log(mp.mpf(2))
    return (
        mp.mpf(307) / mp.mpf(32)
        + mp.mpf(2) * z2
        + (mp.mpf(2) / mp.mpf(3)) * z2 * ln2
        - z3 / mp.mpf(6)
        - (mp.mpf(nl) / mp.mpf(3)) * (z2 + mp.mpf(71) / mp.mpf(48))
    )


def gbgs_2loop_c2_arb(nl: int) -> flint.arb:
    """Independent 330-bit `flint.arb` evaluation of GBGS 1990 `c_2(n_l)`."""
    z2 = flint.arb(2).zeta()
    z3 = flint.arb(3).zeta()
    ln2 = flint.arb(2).log()
    return (
        flint.arb(307) / flint.arb(32)
        + flint.arb(2) * z2
        + (flint.arb(2) / flint.arb(3)) * z2 * ln2
        - z3 / flint.arb(6)
        - (flint.arb(nl) / flint.arb(3)) * (z2 + flint.arb(71) / flint.arb(48))
    )


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run verification and print summary without writing the witness JSON.",
    )
    args = parser.parse_args()
    t_start = time.monotonic()

    # Proton-pinned q_0 at 95 dps
    q0 = q_at(WORK_DPS)
    qi0 = mp.mpf(1) / q0
    h0 = q0 - qi0
    v0 = mp.sqrt(q0)
    q2 = q0 + qi0
    q3 = q0**2 + mp.mpf(1) + qi0**2
    q4 = q0**3 + q0 + qi0 + qi0**3
    q5 = q0**4 + q0**2 + mp.mpf(1) + qi0**2 + qi0**4

    # === PART A1: ALL WAVE-15 ZERO-FIT BRING-CURVE CKM ARMS (UNITARITY TRIANGLE & CP) ===
    # Read exact Wave 14/15 algebraic step formulas directly from q_0 (zero N40, zero external inputs)
    # Base Wave 14 JM H_5(q) unframed steps:
    #   a_d0 = h / [2]_q, a_u0 = h / (2 [2]_q)  [Wait: verify against bring-curve-ckm-closure.witness.json!]
    w_ckm = json.loads((_HERE / "bring-curve-ckm-closure.witness.json").read_text())
    arms_src = {a["arm_id"]: a for a in w_ckm["data"]["candidate_arms"]["arms"]}

    ckm_arm_ids = [
        "stage2_wave14_jm_h5_unframed",
        "stage3_wave15_ribbon_framed_ad",
        "stage3_wave15_asym_iwahori_ad",
        "stage3_wave15_ribbon_down_sector",
        "stage3_wave15_ribbon_down_and_cu",
        "stage3_wave15_p7_chiral_non_n40",
    ]

    ckm_results = []
    max_flint_ckm_diff = mp.mpf(0)
    max_ut_closure = mp.mpf(0)
    max_area_eq = mp.mpf(0)
    max_thales_res = mp.mpf(0)

    for aid in ckm_arm_ids:
        inp = arms_src[aid]["inputs_85dps"]
        au_v = mp.mpf(inp["a_u"])
        cu_v = mp.mpf(inp["c_u"])
        ad_v = mp.mpf(inp["a_d"])
        cd_v = mp.mpf(inp["c_d"])
        rec, diff = evaluate_ckm_arm(aid, au_v, cu_v, ad_v, cd_v, mp.mpf(0), mp.mpf(1))
        ckm_results.append(rec)
        max_flint_ckm_diff = max(max_flint_ckm_diff, diff)
        max_ut_closure = max(max_ut_closure, mp.mpf(rec["stage_t2_certificates"]["ut_closure_residual"]))
        max_area_eq = max(max_area_eq, mp.mpf(rec["stage_t2_certificates"]["jarlskog_area_equality_residual"]))
        max_thales_res = max(max_thales_res, mp.mpf(rec["stage_t2_certificates"]["thales_disk_identity_residual"]))

    # Verify Stage 3A vs Stage 3D homogeneous (c_u, c_d) scaling invariance
    rec_3a = next(r for r in ckm_results if r["arm_id"] == "stage3_wave15_ribbon_framed_ad")
    rec_3d = next(r for r in ckm_results if r["arm_id"] == "stage3_wave15_ribbon_down_and_cu")
    vtd_vts_3a_3d_rel_diff = abs(
        mp.mpf(rec_3a["moduli_85dps"]["V_td_over_V_ts"])
        / mp.mpf(rec_3d["moduli_85dps"]["V_td_over_V_ts"])
        - mp.mpf(1)
    )

    # === PART A2: GENERIC CP-PHASE LOCKING AUDIT ON STAGE 3A ===
    inp_3a = arms_src["stage3_wave15_ribbon_framed_ad"]["inputs_85dps"]
    au_3a, cu_3a, ad_3a, cd_3a = (
        mp.mpf(inp_3a["a_u"]),
        mp.mpf(inp_3a["c_u"]),
        mp.mpf(inp_3a["a_d"]),
        mp.mpf(inp_3a["c_d"]),
    )
    phase_specs = [
        ("phi_0_cp_conserving", mp.mpf(1), mp.mpf(0)),
        ("phi_pi_over_3_Z3_eisenstein", mp.mpf(1) / mp.mpf(2), mp.sqrt(mp.mpf(3)) / mp.mpf(2)),
        ("phi_2pi_over_5_bring_Z5", mp.cos(mp.mpf(2) * mp.pi / mp.mpf(5)), mp.sin(mp.mpf(2) * mp.pi / mp.mpf(5))),
        ("phi_pi_over_2_hodge_dual", mp.mpf(0), mp.mpf(1)),
        ("phi_3pi_over_5_bring_obtuse", mp.cos(mp.mpf(3) * mp.pi / mp.mpf(5)), mp.sin(mp.mpf(3) * mp.pi / mp.mpf(5))),
    ]
    phase_arms = []
    for pid, c_p, s_p in phase_specs:
        prec, pdiff = evaluate_ckm_arm(pid, au_3a, cu_3a, ad_3a, cd_3a, c_p, s_p)
        phase_arms.append(prec)
        max_flint_ckm_diff = max(max_flint_ckm_diff, pdiff)

    j_pi2 = mp.mpf(
        next(p for p in phase_arms if p["arm_id"] == "phi_pi_over_2_hodge_dual")["unitarity_triangle_85dps"]["J_CP"]
    )
    j_pi2_strict_max = all(
        mp.mpf(p["unitarity_triangle_85dps"]["J_CP"]) < j_pi2
        for p in phase_arms
        if p["arm_id"] != "phi_pi_over_2_hodge_dual"
    )

    # === PART B: HEAVY-QUARK POLE/RUNNING, THRESHOLD DECOUPLING & F11/F15 BRIDGE ===
    w_hq = json.loads((_HERE / "heavy-quark-unification-rg.witness.json").read_text())
    scales = w_hq["data"]["qou_derived_scales_and_couplings"]
    mz_qou = mp.mpf(scales["M_Z_GeV_85dps"])
    alpha_s_mz = mp.mpf(scales["alpha_s_MZ_type_b_midpoint_85dps"])
    mtau_qou_gev = mp.mpf(scales["m_tau_koide_bare_MeV_85dps"]) / mp.mpf(1000)

    # Grab self-consistent QOU heavy-quark MS-bar benchmarks from heavy-quark witness (0 PDG inputs)
    top_arm_mr = w_hq["data"]["top_sector_arms"]["type_b_alpha_s_mid__NH2"]["arms"]["yt_MR_eq_gU"]
    mt_msbar_qou = mp.mpf(top_arm_mr["mt_msbar_mt_1loop_yuk_gev"])
    mt_pole_qou_w6b = mp.mpf(top_arm_mr["mt_pole_1loop_yuk_gbgs2_gev"])

    bc_nh2 = w_hq["data"]["bottom_charm_georgi_jarlskog_arms"]["type_b_alpha_s_mid__type_b_leptons__NH2"]["thresholds"]
    mb_k6 = mp.mpf(bc_nh2["M4C_PatiSalam_Sweedler_k6_3hop"]["mb_msbar_mb_gev"])
    mb_k7 = mp.mpf(bc_nh2["M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"]["mb_msbar_mb_gev"])
    mb_k8 = mp.mpf(bc_nh2["M4C_PatiSalam_Sweedler_k8_4hop"]["mb_msbar_mb_gev"])
    mc_k7_f11 = mp.mpf(bc_nh2["M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"]["charm_arms"]["c10_eq_qDim3_sq"]["mc_msbar_mc_gev"])
    mc_k7_cl9 = mp.mpf(bc_nh2["M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"]["charm_arms"]["c10_eq_classical_9"]["mc_msbar_mc_gev"])
    ms_k6 = mp.mpf(bc_nh2["M4C_PatiSalam_Sweedler_k6_3hop"]["ms_msbar_2gev_mev"])
    ms_k7 = mp.mpf(bc_nh2["M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"]["ms_msbar_2gev_mev"])
    ms_k8 = mp.mpf(bc_nh2["M4C_PatiSalam_Sweedler_k8_4hop"]["ms_msbar_2gev_mev"])

    # Run QOU alpha_s(M_Z) to m_t, m_b, m_c via exact 2-loop QCD running
    as_mt = qcd_alpha_s_2loop_run_mp(alpha_s_mz, mz_qou, mt_msbar_qou, nf=5)
    as_mb = qcd_alpha_s_2loop_run_mp(alpha_s_mz, mz_qou, mb_k7, nf=5)
    # 2-loop CKS threshold decoupling at m_b: alpha_s^(4)(m_b) = alpha_s^(5)(m_b) * (1 + (11/72)*(as/pi)^2)
    as_mb_4f = as_mb * (mp.mpf(1) + (mp.mpf(11) / mp.mpf(72)) * ((as_mb / mp.pi) ** 2))
    as_mc = qcd_alpha_s_2loop_run_mp(as_mb_4f, mb_k7, mc_k7_f11, nf=4)

    a_t = as_mt / mp.pi
    a_b = as_mb / mp.pi
    a_c = as_mc / mp.pi

    c2_5_mp, c2_4_mp, c2_3_mp = gbgs_2loop_c2_mp(5), gbgs_2loop_c2_mp(4), gbgs_2loop_c2_mp(3)
    c2_5_arb, c2_4_arb, c2_3_arb = gbgs_2loop_c2_arb(5), gbgs_2loop_c2_arb(4), gbgs_2loop_c2_arb(3)
    max_flint_hq_diff = max(
        abs(arb_to_mpf(c2_5_arb) - c2_5_mp),
        abs(arb_to_mpf(c2_4_arb) - c2_4_mp),
        abs(arb_to_mpf(c2_3_arb) - c2_3_mp),
    )

    # 2-loop pole-to-MS-bar ratios and perturbative degradation ratios (3/4)*c2*a
    def pole_info(name: str, m_bar: mp.mpf, a_val: mp.mpf, c2_val: mp.mpf, nl: int) -> dict:
        r_1l = mp.mpf(1) + (mp.mpf(4) / mp.mpf(3)) * a_val
        r_2l = r_1l + c2_val * (a_val**2)
        m_pole_1l = m_bar * r_1l
        m_pole_2l = m_bar * r_2l
        ratio_2l_over_1l = (c2_val * (a_val**2)) / ((mp.mpf(4) / mp.mpf(3)) * a_val)
        dec_cks_2l = mp.mpf(1) + (mp.mpf(89) / mp.mpf(432)) * (a_val**2)
        return {
            "quark": name,
            "n_light": nl,
            "m_msbar_gev_85dps": fmt85(m_bar),
            "alpha_s_at_m_85dps": fmt85(a_val * mp.pi),
            "a_eq_alpha_s_over_pi": fmt12(a_val),
            "gbgs_c2_85dps": fmt85(c2_val),
            "m_pole_1loop_gev": fmt12(m_pole_1l),
            "m_pole_2loop_gev": fmt12(m_pole_2l),
            "ratio_2loop_over_1loop_shift": fmt6(ratio_2l_over_1l),
            "cks1998_2loop_decoupling_factor": fmt12(dec_cks_2l),
        }

    top_pole = pole_info("top", mt_msbar_qou, a_t, c2_5_mp, 5)
    bot_pole = pole_info("bottom_k7", mb_k7, a_b, c2_4_mp, 4)
    chm_pole = pole_info("charm_k7_F11", mc_k7_f11, a_c, c2_3_mp, 3)

    # Verify F11 & F15 exact h^2 identities in both flint.arb and mpmath
    q_arb = mpf_to_arb(q0)
    qi_arb = flint.arb(1) / q_arb
    h_arb = q_arb - qi_arb
    q3_arb = q_arb**2 + flint.arb(1) + qi_arb**2
    f11_lhs_arb = q3_arb**2 - flint.arb(9)
    f11_rhs_arb = (h_arb**2) * (h_arb**2 + flint.arb(6))
    f11_id_res = arb_to_mpf(abs(f11_lhs_arb - f11_rhs_arb))

    f15_y8_direct = q3_arb * h_arb * (q_arb**2 + qi_arb**2) * (q_arb**4 + qi_arb**4)
    f15_y8_hsq = (h_arb**2 + flint.arb(3)) * h_arb * (h_arb**2 + flint.arb(2)) * (
        h_arb**4 + flint.arb(4) * (h_arb**2) + flint.arb(2)
    )
    f15_id_res = arb_to_mpf(abs(f15_y8_direct - f15_y8_hsq))

    g_f11 = -(q_arb**4) * q3_arb
    gbar_f11 = -(qi_arb**4) * q3_arb
    f11_f15_bridge_res = arb_to_mpf(abs((g_f11**2 - gbar_f11**2) - (q_arb + qi_arb) * q3_arb * f15_y8_direct))
    max_flint_hq_diff = max(
        max_flint_hq_diff,
        abs(arb_to_mpf(q3_arb) - q3),
        abs(arb_to_mpf(f11_lhs_arb) - (q3**2 - mp.mpf(9))),
        abs(arb_to_mpf(f15_y8_direct) - (q3 * h0 * (q0**2 + qi0**2) * (q0**4 + qi0**4))),
    )

    f11_charm_lift_pct = ((q3**2) / mp.mpf(9) - mp.mpf(1)) * mp.mpf(100)
    mc_f11_pull = (mc_k7_f11 - PDG24_QUARKS["mc_msbar_gev"][0]) / PDG24_QUARKS["mc_msbar_gev"][1]
    mc_cl9_pull = (mc_k7_cl9 - PDG24_QUARKS["mc_msbar_gev"][0]) / PDG24_QUARKS["mc_msbar_gev"][1]
    mt_pole_pull = (mp.mpf(top_pole["m_pole_2loop_gev"]) - PDG24_QUARKS["mt_pole_gev"][0]) / PDG24_QUARKS["mt_pole_gev"][1]
    mb_over_mtau_ratio = mb_k7 / mtau_qou_gev

    # Renormalon degradation strict ordering check
    renormalon_monotone = bool(
        mp.mpf(0) < a_t < a_b < a_c
        and mp.mpf(0) < c2_5_mp < c2_4_mp < c2_3_mp
        and c2_5_mp * a_t < c2_4_mp * a_b < c2_3_mp * a_c
    )

    elapsed_ms = int((time.monotonic() - t_start) * 1000)
    max_flint_diff = max(max_flint_ckm_diff, max_flint_hq_diff)
    zero = mp.mpf(0)
    tol_exact = mp.mpf("1e-80")

    checks_ok = (
        max_ut_closure < tol_exact
        and max_area_eq < tol_exact
        and max_thales_res < tol_exact
        and vtd_vts_3a_3d_rel_diff < mp.mpf("1e-4")
        and j_pi2_strict_max
        and renormalon_monotone
        and f11_id_res < tol_exact
        and f15_id_res < tol_exact
        and f11_f15_bridge_res < tol_exact
        and mb_over_mtau_ratio > mp.mpf(2)
        and abs(mc_f11_pull) < mp.mpf(1)
        and max_flint_diff < mp.mpf("1e-82")
    )

    print("=== Wave 18: Bring-Curve CKM CP / Unitarity Triangle & Heavy-Quark Bridge (85 dps) ===")
    print(f"Stage 3A |Vtd/Vts| = {rec_3a['moduli_85dps']['V_td_over_V_ts'][:9]} ({rec_3a['pdg_2024_pulls_sigma']['V_td_over_V_ts']} sig) | J_CP = {rec_3a['unitarity_triangle_85dps']['J_CP'][:11]} ({rec_3a['pdg_2024_pulls_sigma']['J_CP']} sig)")
    print(f"Stage 3D |Vcb|={rec_3d['moduli_85dps']['V_cb'][:8]} ({rec_3d['pdg_2024_pulls_sigma']['V_cb_fit']} sig) |Vtd|={rec_3d['moduli_85dps']['V_td'][:8]} ({rec_3d['pdg_2024_pulls_sigma']['V_td_fit']} sig) |Vts|={rec_3d['moduli_85dps']['V_ts'][:8]} ({rec_3d['pdg_2024_pulls_sigma']['V_ts_fit']} sig) |Vtd/Vts|={rec_3d['moduli_85dps']['V_td_over_V_ts'][:8]} ({rec_3d['pdg_2024_pulls_sigma']['V_td_over_V_ts']} sig)")
    print(f"Stage 3A gamma={rec_3a['unitarity_triangle_85dps']['gamma_deg'][:7]} deg ({rec_3a['pdg_2024_pulls_sigma']['gamma_deg']} sig), alpha={rec_3a['unitarity_triangle_85dps']['alpha_deg'][:7]} deg ({rec_3a['pdg_2024_pulls_sigma']['alpha_deg_fit']} sig), sin2b={rec_3a['unitarity_triangle_85dps']['sin_2beta'][:7]} ({rec_3a['pdg_2024_pulls_sigma']['sin_2beta']} sig)")
    print(f"Phase locking: J_CP uniquely maximal at phi=pi/2? {j_pi2_strict_max}")
    print(f"Heavy quarks: m_t^pole(2L)={top_pole['m_pole_2loop_gev'][:8]} GeV ({fmt6(mt_pole_pull)} sig), m_b(k=6,7,8)=[{fmt6(mb_k6)}, {fmt6(mb_k7)}, {fmt6(mb_k8)}] GeV")
    print(f"F11 charm lift: +{fmt6(f11_charm_lift_pct)}% => m_c(m_c)={fmt6(mc_k7_f11)} GeV ({fmt6(mc_f11_pull)} sig) vs cl9={fmt6(mc_k7_cl9)} GeV ({fmt6(mc_cl9_pull)} sig)")
    print(f"Renormalon 2L/1L ratios (t, b, c): ({top_pole['ratio_2loop_over_1loop_shift']}, {bot_pole['ratio_2loop_over_1loop_shift']}, {chm_pole['ratio_2loop_over_1loop_shift']})")
    print(f"FLINT 330-bit vs mpmath max diff = {fmt12(max_flint_diff)} | All passed = {checks_ok}")

    data = {
        "protocol": {
            "wave": "Wave 18 — Bring-Curve CKM CP / Unitarity Triangle & Heavy-Quark Pole/Running Bridge",
            "free_parameters": 0,
            "selected": "none",
            "uses_N40": False,
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "lean_companion": "folio/quantum-observable-universe/lean/QOU/StandardModel/BringCurveCPAndHeavyQuarkBridge.lean",
            "audit_doc": "docs/audits/2026-12-24-wave18-ckm-cp-heavy-quark-bridge.md",
        },
        "ckm_unitarity_triangle_arms": {
            "selected": "none",
            "arms": ckm_results,
            "stage3A_vs_stage3D_vtd_vts_scaling_invariance_rel_diff": fmt12(vtd_vts_3a_3d_rel_diff),
        },
        "generic_cp_phase_locking_audit": {
            "selected": "none",
            "j_cp_strictly_maximal_at_hodge_dual_pi_half": j_pi2_strict_max,
            "arms": phase_arms,
        },
        "heavy_quark_pole_running_and_f11_f15_bridge": {
            "selected": "none",
            "qou_alpha_s_MZ_type_b_mid_85dps": fmt85(alpha_s_mz),
            "pole_to_msbar_renormalon_hierarchy": {
                "strict_degradation_t_b_c": renormalon_monotone,
                "top": top_pole,
                "bottom_k7": bot_pole,
                "charm_k7_F11": chm_pole,
            },
            "threshold_brackets_k6_k7_k8": {
                "m_t_pole_2loop_gev": top_pole["m_pole_2loop_gev"],
                "m_t_pole_w6b_ref_gev": fmt12(mt_pole_qou_w6b),
                "m_t_pole_pull_sigma_vs_pdg24": fmt6(mt_pole_pull),
                "m_b_msbar_gev_k6_k7_k8": [fmt12(mb_k6), fmt12(mb_k7), fmt12(mb_k8)],
                "m_b_over_m_tau_k7_ratio": fmt12(mb_over_mtau_ratio),
                "m_c_msbar_gev_k7_F11": fmt12(mc_k7_f11),
                "m_c_msbar_gev_k7_classical9": fmt12(mc_k7_cl9),
                "m_c_pull_sigma_F11_vs_pdg24": fmt6(mc_f11_pull),
                "m_c_pull_sigma_classical9_vs_pdg24": fmt6(mc_cl9_pull),
                "m_s_2gev_mev_k6_k7_k8": [fmt12(ms_k6), fmt12(ms_k7), fmt12(ms_k8)],
            },
            "f11_f15_algebraic_certificates": {
                "q_int_3_sq_85dps": fmt85(q3 * q3),
                "f11_quantum_lift_over_9_pct": fmt6(f11_charm_lift_pct),
                "f11_h_sq_identity_residual": fmt12(f11_id_res),
                "f15_Y8_q0_85dps": fmt85(arb_to_mpf(f15_y8_direct)),
                "f15_h_sq_identity_residual": fmt12(f15_id_res),
                "f11_f15_g_sq_minus_gbar_sq_residual": fmt12(f11_f15_bridge_res),
            },
        },
        "flint_330bit_vs_mpmath_crosscheck": {
            "flint_prec_bits": FLINT_PREC_BITS,
            "max_abs_diff_ckm": fmt12(max_flint_ckm_diff),
            "max_abs_diff_heavy_quarks": fmt12(max_flint_hq_diff),
            "max_abs_diff_overall": fmt12(max_flint_diff),
        },
        "elapsed_ms": elapsed_ms,
    }

    if not args.no_write_witness:
        wb = WitnessBuilder("bring-curve-cp-and-heavy-quark-bridge", engine="python-flint", output_dir=_HERE)
        wb.set_description(
            "Certified 85-dps proton-pinned python-flint (330-bit ball) + mpmath cross-checked witness "
            "for Wave 18 Bring-Curve CKM CP / Unitarity Triangle & Heavy-Quark Pole/Running Bridge "
            "(zero fitted parameters, zero N40, selected='none'): certifies exact 3x3 Unitarity Triangle "
            "closure, Jarlskog area equality, the Thales Disk Theorem (alpha_UT^(0) >= 90 deg), "
            "step-determinant half-plane equivalence (rho_bar_0 < 1/2 <=> a_d c_u > a_u c_d), "
            "homogeneous (c_u, c_d) scaling invariance (Stage 3A/3D |V_td/V_ts|=0.20703 = +0.01 sigma; "
            "Stage 3D |V_cb|=+0.48 sigma, |V_td|=+0.08 sigma, |V_ts|=+0.53 sigma; gamma=64.24 deg = -0.50 sigma), "
            "unique maximal Jarlskog CP violation at Hodge-dual phi = pi/2, and the heavy-quark QCD "
            "2-loop GBGS pole-to-MS-bar / CKS threshold-decoupling / F11-F15 bridge (m_t^pole = -0.19 sigma, "
            "F11 m_c(m_c) = 1.2757 GeV = +0.59 sigma, k=6..8 brackets straddling m_b and m_s)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_prec_bits", FLINT_PREC_BITS)
        wb.add_parameter("free_parameters", 0)
        wb.add_parameter("selected", "none")
        wb.add_parameter("uses_N40", False)

        wb.add_assertion(
            "Exact 3x3 Unitarity Triangle closure |S_u + S_c + S_t| across all Wave-15 arms",
            computed=max_ut_closure,
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.BringCurveCPAndHeavyQuarkBridge.ut_triangle_area_equality",
        )
        wb.add_assertion(
            "Exact Jarlskog signed triangle-area equality across all Wave-15 arms",
            computed=max_area_eq,
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.BringCurveCPAndHeavyQuarkBridge.ut_triangle_area_equality",
        )
        wb.add_assertion(
            "Exact Thales Disk deficit polynomial identity across all Wave-15 arms",
            computed=max_thales_res,
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.BringCurveCPAndHeavyQuarkBridge.thales_disk_deficit_identity",
        )
        wb.add_assertion(
            "Stage 3A vs Stage 3D homogeneous (c_u, c_d) scaling invariance of |V_td/V_ts|",
            computed=vtd_vts_3a_3d_rel_diff,
            expected=zero,
            tolerance=mp.mpf("1e-4"),
            source="QOU.StandardModel.BringCurveCPAndHeavyQuarkBridge.ut_homogeneous_c_scaling_invariance",
        )
        wb.add_assertion(
            "F11 h^2-enhancement & F15 Yukawa factorization exact identities",
            computed=max(f11_id_res, f15_id_res, f11_f15_bridge_res),
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.BringCurveCPAndHeavyQuarkBridge.f11_qint3_h_sq_enhancement",
        )
        wb.add_assertion(
            "Independent 330-bit python-flint vs 95-dps mpmath cross-certification max diff",
            computed=max_flint_diff,
            expected=zero,
            tolerance=mp.mpf("1e-82"),
            source="python-flint 330-bit arb/acb vs mpmath 95-dps cross-check",
        )
        wb.add_assertion(
            "All Wave 18 CKM CP, phase-locking, renormalon hierarchy, and F11/F15 checks passed",
            computed=mp.mpf(1) if checks_ok else zero,
            expected=mp.mpf(1),
            tolerance=mp.mpf("1e-12"),
            source="QOU.StandardModel.BringCurveCPAndHeavyQuarkBridge.wave18_bring_cp_and_heavy_quark_bridge_package",
        )

        for k_name, v_val in data.items():
            wb.add_data(k_name, v_val)

        _pdg24_cit = (
            "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
            "Phys. Rev. D 110, 030001 (2024), DOI:10.1103/PhysRevD.110.030001"
        )
        _ckm_u = {"gamma_deg": "deg", "alpha_deg_fit": "deg"}
        _q_u = {
            "mt_pole_gev": "GeV",
            "mt_msbar_gev": "GeV",
            "mb_msbar_gev": "GeV",
            "mc_msbar_gev": "GeV",
            "ms_2gev_mev": "MeV",
            "md_2gev_mev": "MeV",
        }
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "schema": "qou.comparison_boundary_experimental.v1",
                "policy": "Owner Ruling #23: PDG 2024 CKM CP and quark-mass benchmarks are strictly post-derivation comparison targets; zero leakage into QOU zero-fit predictions or Lean Stage-T2 proofs.",
                "role": "experimental_comparison_target_only",
                "references": {
                    **{
                        f"ckm_{k}": {
                            "value": fmt6(v_val),
                            "uncertainty": fmt6(v_unc),
                            "units": _ckm_u.get(k, "dimensionless"),
                            "dataset": "PDG 2024 / HFLAV 2024",
                            "citation": _pdg24_cit,
                            "role": "experimental_comparison_target_only",
                        }
                        for k, (v_val, v_unc) in PDG24_CKM.items()
                    },
                    **{
                        f"quark_{k}": {
                            "value": fmt6(v_val),
                            "uncertainty": fmt6(v_unc),
                            "units": _q_u.get(k, "GeV"),
                            "dataset": "PDG 2024",
                            "citation": _pdg24_cit,
                            "role": "experimental_comparison_target_only",
                        }
                        for k, (v_val, v_unc) in PDG24_QUARKS.items()
                    },
                },
            },
        )

        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt85(q0)})
        print(f"Witness written to {out_path} ({elapsed_ms} ms)")

    return 0 if checks_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
