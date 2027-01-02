#!/usr/bin/env python3
"""Unified F-Table Gaps F3 & F10 (Neutrino Sector): Doublet-Mean O(h^4) Koszul
Normalization, Two-Sector Hodge-Dual PMNS Angles & Octant Flip, and Type-I Seesaw Closure.

Certifies at 160-dps python-flint `arb`/`acb` ball arithmetic cross-checked against 150-dps
`mpmath` inside `with mp.workdps(150):` (120-dps witness output, zero float64, zero AST
float literals, zero quadrature calls, zero fitted parameters, `selected = "none"`,
`fake_retirements = 0`) plus exact SymPy verification of all Stage-T2 ring identities
formalized in `QOU/StandardModel/F3F10NeutrinoDoubletMeanPMNSAndSeesawClosureBridge.lean`:

  - Pillar 1 (F3 Doublet-Mean O(h^4) Koszul Normalization & m_1-Suppression):
    exact Bring/Koszul alternating 5-term sandwich
    `4 h^2 - h^4 < r_inv < 4 h^2 - h^4 + h^6/4 < r_0 = 4 h^2 < r_mul = 4 h^2 + h^4`,
    exact O(h^6) & O(h^8) remainders, geometric-mean lock `r_inv r_mul = r_0^2`,
    exact `m_1`-suppression `(1 - r_1^2)(r^2 - R_nu) = r_1^2(1 - r^2) > 0` across all 5
    merged `#21770` normal-ordering arms vs `NuFIT 6.0` (IC24/IC19, isolated boundary).
  - Pillar 2 (F10 Unified Two-Sector Hodge-Dual PMNS Matrix, a_nu-Invariant Jarlskog & Octant Flip):
    full `3x3` skew-Cayley `U_PMNS = U_e(z12_e, z23_e)^dag U_nu(z12_nu, z23_nu) U_TBM`
    reconstructed independently in `flint.acb` (160 dps) and `mpmath` (150 dps) across all 5
    canonical `#21809` arms, proving exact unitarity `< 1e-145`, exact `a_nu`-invariance of
    `J_CP` across 4 distinct `a_nu` values, exact pure-`1-2` lower-octant lock
    `sin^2 theta_23 = (1 - 2 s_13)/(2 - 2 s_13) = 0.48925455`, exact `2-3` skew-Cayley
    octant-flip identity, and `< 1e-80` cross-certification against `#21809`.
  - Pillar 3 (F10 Type-I Seesaw M_nu = -m_D^T M_R^{-1} m_D Closure, Scale Invariance & F3-F10 Link):
    exact `2x2` determinant identity `M_1 M_2 det(M_nu) = (det m_D)^2`, exact `3x3`
    normal-ordering `F3`-`F10` Dirac-to-light mass ratio `m_{D,2}/m_{D,3} = 4 h_0/[2]_q`,
    and exact invariance of all dimensionless mass ratios `m_2/m_3, m_1/m_3, R_nu` across
    three `N70`/SO(10) seesaw scales `M_R in {Lambda_13, M_NR^{2L}, Lambda_14}`, cleanly
    isolating the single irreducible absolute Majorana seesaw scale `M_R` (Volume II).

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`
  - All external oscillation measurements (NuFIT 6.0 IC24/IC19) are strictly isolated
    to `comparison_boundary_experimental` and never enter any assertion.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from flint import acb, arb, ctx
from mpmath import mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 150
FLINT_DPS = 160
OUT_DPS = 120

ctx.dps = FLINT_DPS


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def cayley_su3_flint(z12: acb, z23: acb) -> list[list[acb]]:
    one = acb(1)
    two = acb(2)
    n12 = acb(z12.real ** 2 + z12.imag ** 2)
    n23 = acb(z23.real ** 2 + z23.imag ** 2)
    denom = one + n12 + n23
    c12 = z12.conjugate()
    c23 = z23.conjugate()
    return [
        [(one - n12 + n23) / denom, (two * z12) / denom, (two * z12 * z23) / denom],
        [(-two * c12) / denom, (one - n12 - n23) / denom, (two * z23) / denom],
        [(two * c12 * c23) / denom, (-two * c23) / denom, (one + n12 - n23) / denom],
    ]


def mat3_mul_flint(a: list[list[acb]], b: list[list[acb]]) -> list[list[acb]]:
    out: list[list[acb]] = []
    for i in range(3):
        row: list[acb] = []
        for j in range(3):
            s = acb(0)
            for k in range(3):
                s = s + a[i][k] * b[k][j]
            row.append(s)
        out.append(row)
    return out


def mat3_dag_flint(a: list[list[acb]]) -> list[list[acb]]:
    return [[a[j][i].conjugate() for j in range(3)] for i in range(3)]


def mat3_unit_err_flint(u: list[list[acb]]) -> arb:
    prod = mat3_mul_flint(mat3_dag_flint(u), u)
    best = arb(0)
    for i in range(3):
        for j in range(3):
            diff = prod[i][j] - (acb(1) if i == j else acb(0))
            val = abs(diff)
            if val > best:
                best = val
    return best


def cayley_su3_mp(z12: mp.mpc, z23: mp.mpc) -> mp.matrix:
    one = mp.mpf(1)
    two = mp.mpf(2)
    n12 = mp.re(z12) ** 2 + mp.im(z12) ** 2
    n23 = mp.re(z23) ** 2 + mp.im(z23) ** 2
    denom = one + n12 + n23
    return mp.matrix(
        [
            [one - n12 + n23, two * z12, two * z12 * z23],
            [-two * mp.conj(z12), one - n12 - n23, two * z23],
            [two * mp.conj(z12) * mp.conj(z23), -two * mp.conj(z23), one + n12 - n23],
        ]
    ) / denom


def mat3_dag_mp(a: mp.matrix) -> mp.matrix:
    out = mp.matrix(3, 3)
    for i in range(3):
        for j in range(3):
            out[i, j] = mp.conj(a[j, i])
    return out


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of all Stage-T2 ring identities in
    F3F10NeutrinoDoubletMeanPMNSAndSeesawClosureBridge.lean."""
    h_s, r1_s, rA_s, rB_s = sp.symbols("h r1 rA rB", positive=True)
    s13_s, ae_s, c_s, uR_s, uI_s, vR_s, vI_s = sp.symbols("s13 ae c uRe uIm vRe vIm", real=True)
    M1_s, M2_s, a_s, b_s, cc_s, d_s = sp.symbols("M1 M2 a b cc d", real=True)
    MR_s, lam_s, mD1_s, mD2_s, mD3_s = sp.symbols("MR lam mD1 mD2 mD3", positive=True)

    defects: dict[str, int] = {}

    # 1. F3 Bring/Koszul O(h^4), O(h^6), O(h^8) and geometric-mean identities
    q2sq = 4 + h_s ** 2
    rInv = 16 * h_s ** 2 / q2sq
    r0 = 4 * h_s ** 2
    rMul = q2sq * h_s ** 2
    defects["f3_oh4_koszul_series_defect"] = (
        0
        if (
            sp.simplify(rMul - r0 - h_s ** 4) == 0
            and sp.simplify(q2sq * (r0 - rInv) - 4 * h_s ** 4) == 0
            and sp.simplify(q2sq * (rInv - (4 * h_s ** 2 - h_s ** 4)) - h_s ** 6) == 0
            and sp.simplify(q2sq * (16 * h_s ** 2 - 4 * h_s ** 4 + h_s ** 6 - 4 * rInv) - h_s ** 8) == 0
            and sp.simplify(rInv * rMul - r0 ** 2) == 0
            and sp.simplify(q2sq * (rInv + rMul - 2 * r0) - h_s ** 6) == 0
        )
        else 1
    )

    # 2. F3 m1-suppression & sensitivity monotonicity
    RA = (rA_s ** 2 - r1_s ** 2) / (1 - r1_s ** 2)
    RB = (rB_s ** 2 - r1_s ** 2) / (1 - r1_s ** 2)
    defects["f3_m1_suppression_defect"] = (
        0
        if (
            sp.simplify((1 - r1_s ** 2) * (rA_s ** 2 - RA) - r1_s ** 2 * (1 - rA_s ** 2)) == 0
            and sp.simplify((1 - r1_s ** 2) * (RB - RA) - (rB_s - rA_s) * (rB_s + rA_s)) == 0
        )
        else 1
    )

    # 3. F10 pure 1-2 lower-octant lock
    s23 = (1 - 2 * s13_s) / (2 * (1 - s13_s))
    defects["f10_lower_octant_lock_defect"] = (
        0 if sp.simplify((1 - s13_s) * (1 - 2 * s23) - s13_s) == 0 else 1
    )

    # 4. F10 2-3 skew-Cayley octant-asymmetry transformation
    uR_p = (1 - c_s ** 2) * uR_s + 2 * c_s * vR_s
    uI_p = (1 - c_s ** 2) * uI_s + 2 * c_s * vI_s
    vR_p = -2 * c_s * uR_s + (1 - c_s ** 2) * vR_s
    vI_p = -2 * c_s * uI_s + (1 - c_s ** 2) * vI_s
    defects["f10_23_skew_cayley_octant_flip_defect"] = (
        0
        if (
            sp.expand(
                (uR_p ** 2 + uI_p ** 2)
                + (vR_p ** 2 + vI_p ** 2)
                - (1 + c_s ** 2) ** 2 * ((uR_s ** 2 + uI_s ** 2) + (vR_s ** 2 + vI_s ** 2))
            )
            == 0
            and sp.expand(
                (uR_p ** 2 + uI_p ** 2)
                - (vR_p ** 2 + vI_p ** 2)
                - (
                    ((1 - c_s ** 2) ** 2 - 4 * c_s ** 2) * ((uR_s ** 2 + uI_s ** 2) - (vR_s ** 2 + vI_s ** 2))
                    + 8 * c_s * (1 - c_s ** 2) * (uR_s * vR_s + uI_s * vI_s)
                )
            )
            == 0
        )
        else 1
    )

    # 5. F10 2x2 determinant & 3x3 scale-invariance seesaw identities
    s11 = -(M2_s * a_s ** 2 + M1_s * cc_s ** 2)
    s22 = -(M2_s * b_s ** 2 + M1_s * d_s ** 2)
    s12 = -(M2_s * a_s * b_s + M1_s * cc_s * d_s)
    m1, m2, m3 = mD1_s ** 2 / MR_s, mD2_s ** 2 / MR_s, mD3_s ** 2 / MR_s
    m1p, m2p, m3p = mD1_s ** 2 / (lam_s * MR_s), mD2_s ** 2 / (lam_s * MR_s), mD3_s ** 2 / (lam_s * MR_s)
    defects["f10_seesaw_2x2_3x3_closure_defect"] = (
        0
        if (
            sp.expand(s11 * s22 - s12 ** 2 - M1_s * M2_s * (a_s * d_s - b_s * cc_s) ** 2) == 0
            and sp.simplify(mD3_s ** 2 * m2 - mD2_s ** 2 * m3) == 0
            and sp.simplify(m2p * m3 - m2 * m3p) == 0
            and sp.simplify(m1p * m3 - m1 * m3p) == 0
        )
        else 1
    )

    return defects


def _load_json(rel_path: str) -> dict:
    with (REPO_ROOT / rel_path).open("r", encoding="utf-8") as fh:
        return json.load(fh)


def main() -> None:
    parser = argparse.ArgumentParser(description="Unified F3 & F10 Neutrino Sector Closure Bridge")
    parser.add_argument(
        "--write",
        action="store_true",
        help="Write the certified 120-dps witness JSON to computations/standard_model/",
    )
    args = parser.parse_args()

    w_21857 = _load_json(
        "computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json"
    )["data"]
    w_21770 = _load_json(
        "computations/standard_model/light-top-quark-and-neutrino-mass-bridge.witness.json"
    )["data"]
    w_21809 = _load_json(
        "computations/standard_model/hodge-dual-pmns-and-baryon-pion-cloud-bridge.witness.json"
    )["data"]

    q0_str = w_21857["proton_pinned_q0_differential_constants_85dps"]["q0"]
    arms_21770 = w_21770["pillar2_neutrino_splitting_and_0nubb"]["arms"]
    arms_21809_map = {a["arm_id"]: a for a in w_21809["pillar_a1_hodge_dual_two_sector_pmns"]["arms"]}
    sweedler_21809 = w_21809["pillar_a2_so10_54_vs_45_and_n70_seesaw"]["qou_sweedler_ladder"]
    m3_q0_meV_str = arms_21770[0]["spectrum_at_QOU_LR_k14_m3_meV"]["m3_meV_85dps"]

    cross_engine_pairs: list[tuple[str, arb, mp.mpf]] = []

    def record_pair(label: str, f_val: arb, m_val: mp.mpf) -> None:
        cross_engine_pairs.append((label, f_val, m_val))

    with mp.workdps(WORK_DPS):
        # =====================================================================
        # Proton-Pinned Substrate Invariants
        # =====================================================================
        q0_f = arb(q0_str)
        q0_m = mp.mpf(q0_str)
        v0_f = q0_f.sqrt()
        v0_m = mp.sqrt(q0_m)
        h0_f = q0_f - arb(1) / q0_f
        h0_m = q0_m - mp.mpf(1) / q0_m
        q2_f = q0_f + arb(1) / q0_f
        q2_m = q0_m + mp.mpf(1) / q0_m
        q3_f = q0_f ** 2 + arb(1) + arb(1) / (q0_f ** 2)
        q3_m = q0_m ** 2 + mp.mpf(1) + mp.mpf(1) / (q0_m ** 2)
        ad_f = h0_f / q2_f
        ad_m = h0_m / q2_m
        au_f = h0_f / (q2_f * q3_f)
        au_m = h0_m / (q2_m * q3_m)
        cd_f = ad_f ** 2
        cd_m = ad_m ** 2

        for lbl, fv, mv in [
            ("v0", v0_f, v0_m),
            ("h0", h0_f, h0_m),
            ("q2", q2_f, q2_m),
            ("q3", q3_f, q3_m),
            ("a_d", ad_f, ad_m),
            ("a_u", au_f, au_m),
        ]:
            record_pair(lbl, fv, mv)

        # =====================================================================
        # PILLAR 1: F3 Bring/Koszul O(h^4) Normalization & m_1-Suppression Audit
        # =====================================================================
        r_inv_f = arb(16) * (h0_f ** 2) / (q2_f ** 2)
        r_inv_m = mp.mpf(16) * (h0_m ** 2) / (q2_m ** 2)
        r_0_f = arb(4) * (h0_f ** 2)
        r_0_m = mp.mpf(4) * (h0_m ** 2)
        r_mul_f = (q2_f ** 2) * (h0_f ** 2)
        r_mul_m = (q2_m ** 2) * (h0_m ** 2)

        koszul_oh4_f = arb(4) * (h0_f ** 2) - (h0_f ** 4)
        koszul_oh4_m = mp.mpf(4) * (h0_m ** 2) - (h0_m ** 4)
        koszul_oh6_f = koszul_oh4_f + (h0_f ** 6) / arb(4)
        koszul_oh6_m = koszul_oh4_m + (h0_m ** 6) / mp.mpf(4)
        rem_oh6_f = r_inv_f - koszul_oh4_f
        rem_oh6_m = r_inv_m - koszul_oh4_m
        rem_oh8_f = koszul_oh6_f - r_inv_f
        rem_oh8_m = koszul_oh6_m - r_inv_m
        geom_mean_res_f = abs(r_inv_f * r_mul_f - r_0_f ** 2) / (r_0_f ** 2)

        # NuFIT 6.0 isolated benchmarks: IC24 0.0298 +/- 0.0008, IC19 0.0295 +/- 0.0008
        nufit_ic24_R_f = arb("0.0298")
        nufit_ic24_sig_f = arb("0.0008")
        nufit_ic19_R_f = arb("0.0295")
        nufit_ic19_sig_f = arb("0.0008")
        nufit_ic24_R_m = mp.mpf("0.0298")
        nufit_ic24_sig_m = mp.mpf("0.0008")

        R_inv_f, R_0_f, R_mul_f = r_inv_f ** 2, r_0_f ** 2, r_mul_f ** 2
        R_inv_m, R_0_m, R_mul_m = r_inv_m ** 2, r_0_m ** 2, r_mul_m ** 2

        for lbl, fv, mv in [
            ("F3_r_inv_k_minus_1", r_inv_f, r_inv_m),
            ("F3_r_0_k_0", r_0_f, r_0_m),
            ("F3_r_mul_k_plus_1", r_mul_f, r_mul_m),
            ("F3_koszul_oh4_lower", koszul_oh4_f, koszul_oh4_m),
            ("F3_koszul_oh6_upper", koszul_oh6_f, koszul_oh6_m),
            ("F3_remainder_oh6", rem_oh6_f, rem_oh6_m),
            ("F3_remainder_oh8", rem_oh8_f, rem_oh8_m),
            ("F3_Rnu_k_minus_1_m1_0", R_inv_f, R_inv_m),
            ("F3_Rnu_k_0_m1_0", R_0_f, R_0_m),
            ("F3_Rnu_k_plus_1_m1_0", R_mul_f, R_mul_m),
        ]:
            record_pair(lbl, fv, mv)

        # Evaluate m_1-suppression across all 5 merged #21770 arms
        f3_m1_arms_out: dict[str, dict[str, str]] = {}
        all_m1_suppressed = True
        max_21770_cross_err_f = arb(0)
        for arm in arms_21770:
            aid = arm["arm_id"]
            r_arm_f = arb(arm["r_eq_m2_over_m3_85dps"])
            rho_arm_f = arb(arm["rho_eq_m1_over_m2_85dps"])
            r1_arm_f = r_arm_f * rho_arm_f
            R_arm_f = (r_arm_f ** 2 - r1_arm_f ** 2) / (arb(1) - r1_arm_f ** 2)

            r_arm_m = mp.mpf(arm["r_eq_m2_over_m3_85dps"])
            rho_arm_m = mp.mpf(arm["rho_eq_m1_over_m2_85dps"])
            r1_arm_m = r_arm_m * rho_arm_m
            R_arm_m = (r_arm_m ** 2 - r1_arm_m ** 2) / (mp.mpf(1) - r1_arm_m ** 2)

            ref_R_f = arb(arm["r_nu_dm21_over_dm31_85dps"])
            cross_e = abs(R_arm_f - ref_R_f) / ref_R_f
            if cross_e > max_21770_cross_err_f:
                max_21770_cross_err_f = cross_e
            if rho_arm_f > arb(0) and not bool(R_arm_f < r_arm_f ** 2):
                all_m1_suppressed = False

            pull_ic24_f = (R_arm_f - nufit_ic24_R_f) / nufit_ic24_sig_f
            pull_ic24_m = (R_arm_m - nufit_ic24_R_m) / nufit_ic24_sig_m
            pull_ic19_f = (R_arm_f - nufit_ic19_R_f) / nufit_ic19_sig_f
            record_pair(f"F3_21770_{aid}_Rnu", R_arm_f, R_arm_m)
            record_pair(f"F3_21770_{aid}_pull_IC24", pull_ic24_f, pull_ic24_m)

            f3_m1_arms_out[aid] = {
                "r_m2_over_m3": fmt_arb(r_arm_f, 35),
                "rho_m1_over_m2": fmt_arb(rho_arm_f, 35),
                "R_nu_dm21_over_dm31": fmt_arb(R_arm_f),
                "m1_suppression_r2_minus_Rnu": fmt_arb(r_arm_f ** 2 - R_arm_f, 30),
                "pull_sigma_NuFIT60_IC24_isolated": fmt_arb(pull_ic24_f, 15),
                "pull_sigma_NuFIT60_IC19_isolated": fmt_arb(pull_ic19_f, 15),
            }

        # =====================================================================
        # PILLAR 2: F10 Unified Two-Sector Hodge-Dual PMNS Matrix Reconstruction
        # =====================================================================
        s2_f, s3_f, s6_f = acb(arb(2).sqrt()), acb(arb(3).sqrt()), acb(arb(6).sqrt())
        u_tbm_f = [
            [s2_f / s3_f, acb(1) / s3_f, acb(0)],
            [-acb(1) / s6_f, acb(1) / s3_f, acb(1) / s2_f],
            [acb(1) / s6_f, -acb(1) / s3_f, acb(1) / s2_f],
        ]
        s2_m, s3_m, s6_m = mp.sqrt(2), mp.sqrt(3), mp.sqrt(6)
        u_tbm_m = mp.matrix(
            [
                [s2_m / s3_m, mp.mpf(1) / s3_m, mp.mpf(0)],
                [-mp.mpf(1) / s6_m, mp.mpf(1) / s3_m, mp.mpf(1) / s2_m],
                [mp.mpf(1) / s6_m, -mp.mpf(1) / s3_m, mp.mpf(1) / s2_m],
            ]
        )

        # Canonical two-sector Hodge-dual arms from q_0 (zero C_5 phase, zero fitted params)
        ae_hodge_f = ad_f / v0_f
        ae_hodge_m = ad_m / v0_m
        an_hodge_f = au_f / v0_f
        an_hodge_m = au_m / v0_m
        z23_cupA_f = -au_f * v0_f
        z23_cupA_m = -au_m * v0_m

        pmns_arm_specs = [
            (
                "Hodge_Pure_12_exact_theorem_point",
                acb(0, -ae_hodge_f), acb(0), acb(-an_hodge_f, 0), acb(0),
                mp.mpc(0, -ae_hodge_m), mp.mpc(0), mp.mpc(-an_hodge_m, 0), mp.mpc(0),
            ),
            (
                "Hodge_Cup_A_upper",
                acb(0, -ae_hodge_f), acb(z23_cupA_f, 0), acb(-an_hodge_f, 0), acb(0),
                mp.mpc(0, -ae_hodge_m), mp.mpc(z23_cupA_m, 0), mp.mpc(-an_hodge_m, 0), mp.mpc(0),
            ),
            (
                "Hodge_Cup_C_upper",
                acb(0, -ae_hodge_f), acb(-au_f, 0), acb(-an_hodge_f, 0), acb(0),
                mp.mpc(0, -ae_hodge_m), mp.mpc(-au_m, 0), mp.mpc(-an_hodge_m, 0), mp.mpc(0),
            ),
            (
                "Hodge_Cup_G_lower_stage4A",
                acb(0, -ad_f), acb(-cd_f, 0), acb(-an_hodge_f, 0), acb(z23_cupA_f / arb(2), 0),
                mp.mpc(0, -ad_m), mp.mpc(-cd_m, 0), mp.mpc(-an_hodge_m, 0), mp.mpc(z23_cupA_m / mp.mpf(2), 0),
            ),
            (
                "Single_Sector_Hodge_Obstruction_Control",
                acb(0, -ad_f), acb(0), acb(0), acb(0),
                mp.mpc(0, -ad_m), mp.mpc(0), mp.mpc(0), mp.mpc(0),
            ),
        ]

        pmns_out: dict[str, dict[str, str]] = {}
        pmns_obs_f: dict[str, dict[str, arb]] = {}
        max_unit_err_f = arb(0)
        max_21809_cross_err_f = arb(0)
        deg_f = arb(180) / arb.pi()
        deg_m = mp.mpf(180) / mp.pi

        for aid, ze12_f, ze23_f, zn12_f, zn23_f, ze12_m, ze23_m, zn12_m, zn23_m in pmns_arm_specs:
            u_f = mat3_mul_flint(
                mat3_mul_flint(mat3_dag_flint(cayley_su3_flint(ze12_f, ze23_f)), cayley_su3_flint(zn12_f, zn23_f)),
                u_tbm_f,
            )
            u_m = mat3_dag_mp(cayley_su3_mp(ze12_m, ze23_m)) * cayley_su3_mp(zn12_m, zn23_m) * u_tbm_m

            u_err_f = mat3_unit_err_flint(u_f)
            if u_err_f > max_unit_err_f:
                max_unit_err_f = u_err_f

            ue2_sq_f = u_f[0][1].real ** 2 + u_f[0][1].imag ** 2
            ue3_sq_f = u_f[0][2].real ** 2 + u_f[0][2].imag ** 2
            um3_sq_f = u_f[1][2].real ** 2 + u_f[1][2].imag ** 2
            s13_f = ue3_sq_f
            c13_f = arb(1) - s13_f
            s12_f = ue2_sq_f / c13_f
            s23_f = um3_sq_f / c13_f
            J_f = (u_f[0][0] * u_f[1][1] * u_f[0][1].conjugate() * u_f[1][0].conjugate()).imag

            ue2_sq_m = abs(u_m[0, 1]) ** 2
            ue3_sq_m = abs(u_m[0, 2]) ** 2
            um3_sq_m = abs(u_m[1, 2]) ** 2
            s13_m = ue3_sq_m
            c13_m = mp.mpf(1) - s13_m
            s12_m = ue2_sq_m / c13_m
            s23_m = um3_sq_m / c13_m
            J_m = mp.im(u_m[0, 0] * u_m[1, 1] * mp.conj(u_m[0, 1]) * mp.conj(u_m[1, 0]))

            # Exact delta_CP via sin(delta) and cos(delta) (|U_mu1|^2 identity)
            um1_sq_f = u_f[1][0].real ** 2 + u_f[1][0].imag ** 2
            um1_sq_m = abs(u_m[1, 0]) ** 2
            j_den_f = (s12_f * (arb(1) - s12_f) * s23_f * (arb(1) - s23_f) * s13_f).sqrt() * c13_f
            j_den_m = mp.sqrt(s12_m * (mp.mpf(1) - s12_m) * s23_m * (mp.mpf(1) - s23_m) * s13_m) * c13_m
            sin_d_f = J_f / j_den_f
            sin_d_m = J_m / j_den_m
            cos_num_f = um1_sq_f - s12_f * (arb(1) - s23_f) - (arb(1) - s12_f) * s23_f * s13_f
            cos_num_m = um1_sq_m - s12_m * (mp.mpf(1) - s23_m) - (mp.mpf(1) - s12_m) * s23_m * s13_m
            cos_den_f = arb(2) * (s12_f * (arb(1) - s12_f) * s23_f * (arb(1) - s23_f) * s13_f).sqrt()
            cos_den_m = mp.mpf(2) * mp.sqrt(s12_m * (mp.mpf(1) - s12_m) * s23_m * (mp.mpf(1) - s23_m) * s13_m)
            cos_d_f = cos_num_f / cos_den_f
            cos_d_m = cos_num_m / cos_den_m
            delta_deg_f = arb.atan2(sin_d_f, cos_d_f) * deg_f
            if delta_deg_f < arb(0):
                delta_deg_f = delta_deg_f + arb(360)
            delta_deg_m = mp.atan2(sin_d_m, cos_d_m) * deg_m
            if delta_deg_m < mp.mpf(0):
                delta_deg_m = delta_deg_m + mp.mpf(360)

            for lbl, fv, mv in [
                (f"PMNS_{aid}_s13", s13_f, s13_m),
                (f"PMNS_{aid}_s12", s12_f, s12_m),
                (f"PMNS_{aid}_s23", s23_f, s23_m),
                (f"PMNS_{aid}_J", J_f, J_m),
                (f"PMNS_{aid}_delta_deg", delta_deg_f, delta_deg_m),
            ]:
                record_pair(lbl, fv, mv)

            # Cross-certify against #21809 witness
            ref_obs = arms_21809_map[aid]["observables_85dps"]
            for ok, fv in [
                ("sin2_theta13", s13_f),
                ("sin2_theta12", s12_f),
                ("sin2_theta23", s23_f),
                ("J_CP_PMNS", J_f),
                ("delta_CP_deg", delta_deg_f),
            ]:
                ref_v = arb(ref_obs[ok])
                ce = abs(fv - ref_v) / abs(ref_v)
                if ce > max_21809_cross_err_f:
                    max_21809_cross_err_f = ce

            pmns_obs_f[aid] = {"s13": s13_f, "s12": s12_f, "s23": s23_f, "J": J_f, "delta_deg": delta_deg_f}
            pmns_out[aid] = {
                "sin2_theta13": fmt_arb(s13_f),
                "sin2_theta12": fmt_arb(s12_f),
                "sin2_theta23": fmt_arb(s23_f),
                "J_CP_PMNS": fmt_arb(J_f),
                "delta_CP_deg": fmt_arb(delta_deg_f, 35),
                "unitarity_max_err": fmt_arb(u_err_f, 20),
            }

        # Verify exact pure-1-2 lower-octant lock & exact a_nu-invariance of J_CP across 4 a_nu values
        p12 = pmns_obs_f["Hodge_Pure_12_exact_theorem_point"]
        pure12_octant_res_f = abs(
            (arb(1) - p12["s13"]) * (arb(1) - arb(2) * p12["s23"]) - p12["s13"]
        )
        J_closed_f = -ae_hodge_f * (arb(1) - ae_hodge_f ** 2) / (arb(3) * (arb(1) + ae_hodge_f ** 2) ** 2)
        max_jarlskog_an_inv_err_f = arb(0)
        for an_test in (arb(0), an_hodge_f, au_f, ad_f):
            u_t = mat3_mul_flint(
                mat3_mul_flint(mat3_dag_flint(cayley_su3_flint(acb(0, -ae_hodge_f), acb(0))), cayley_su3_flint(acb(-an_test, 0), acb(0))),
                u_tbm_f,
            )
            J_t = (u_t[0][0] * u_t[1][1] * u_t[0][1].conjugate() * u_t[1][0].conjugate()).imag
            err_t = abs(J_t - J_closed_f) / abs(J_closed_f)
            if err_t > max_jarlskog_an_inv_err_f:
                max_jarlskog_an_inv_err_f = err_t

        # =====================================================================
        # PILLAR 3: F10 Type-I Seesaw Closure, Scale Invariance & F3-F10 Link
        # =====================================================================
        # Exact F3-F10 Dirac mass ratio m_{D,2} / m_{D,3} = sqrt(r_inv) = 4 h_0 / [2]_q = 4 a_d
        dirac_ratio_23_f = arb(4) * h0_f / q2_f
        dirac_ratio_23_m = mp.mpf(4) * h0_m / q2_m
        f3_f10_dirac_link_res_f = abs(dirac_ratio_23_f ** 2 - r_inv_f) / r_inv_f
        record_pair("F3_F10_mD2_over_mD3_4ad", dirac_ratio_23_f, dirac_ratio_23_m)

        # Verify 2x2 Type-I seesaw determinant identity M_1 M_2 det(M_nu) = (det m_D)^2
        # using exact QOU scales (Lambda_13, Lambda_14) and non-diagonal m_D
        Lam13_GeV_f = arb(sweedler_21809["Lambda_13_GeV"])
        Lam14_GeV_f = arb(sweedler_21809["Lambda_14_MR_GeV"])
        MNR_2L_GeV_f = arb(sweedler_21809["MNR_at_2L_MR_and_Lam15_GeV"])
        Lam13_GeV_m = mp.mpf(sweedler_21809["Lambda_13_GeV"])
        Lam14_GeV_m = mp.mpf(sweedler_21809["Lambda_14_MR_GeV"])
        MNR_2L_GeV_m = mp.mpf(sweedler_21809["MNR_at_2L_MR_and_Lam15_GeV"])

        mD3_ref_GeV_f = (Lam14_GeV_f * (arb(m3_q0_meV_str) / (arb(10) ** 12))).sqrt()
        mD3_ref_GeV_m = mp.sqrt(Lam14_GeV_m * (mp.mpf(m3_q0_meV_str) / (mp.mpf(10) ** 12)))
        mD2_ref_GeV_f = dirac_ratio_23_f * mD3_ref_GeV_f
        mD2_ref_GeV_m = dirac_ratio_23_m * mD3_ref_GeV_m
        # Reference m_1 / m_2 from #21770 F3_markov_m1_over_m2_q3inv2: rho = 1 / [3]_q^2
        rho_q3inv2_f = arb(1) / (q3_f ** 2)
        rho_q3inv2_m = mp.mpf(1) / (q3_m ** 2)
        mD1_ref_GeV_f = rho_q3inv2_f.sqrt() * mD2_ref_GeV_f
        mD1_ref_GeV_m = mp.sqrt(rho_q3inv2_m) * mD2_ref_GeV_m

        for lbl, fv, mv in [
            ("seesaw_mD3_at_Lam14_GeV", mD3_ref_GeV_f, mD3_ref_GeV_m),
            ("seesaw_mD2_at_Lam14_GeV", mD2_ref_GeV_f, mD2_ref_GeV_m),
            ("seesaw_mD1_at_Lam14_GeV", mD1_ref_GeV_f, mD1_ref_GeV_m),
        ]:
            record_pair(lbl, fv, mv)

        # Non-diagonal 2x2 seesaw determinant check
        a22_f, b22_f, c22_f, d22_f = mD2_ref_GeV_f, ad_f * mD3_ref_GeV_f, au_f * mD2_ref_GeV_f, mD3_ref_GeV_f
        Mnu_11_f = -(a22_f ** 2 / Lam13_GeV_f + c22_f ** 2 / Lam14_GeV_f)
        Mnu_22_f = -(b22_f ** 2 / Lam13_GeV_f + d22_f ** 2 / Lam14_GeV_f)
        Mnu_12_f = -(a22_f * b22_f / Lam13_GeV_f + c22_f * d22_f / Lam14_GeV_f)
        det_Mnu_f = Mnu_11_f * Mnu_22_f - Mnu_12_f ** 2
        det_rhs_f = (a22_f * d22_f - b22_f * c22_f) ** 2 / (Lam13_GeV_f * Lam14_GeV_f)
        seesaw_2x2_det_res_f = abs(det_Mnu_f - det_rhs_f) / abs(det_rhs_f)

        # Verify exact scale invariance of (m2/m3, m1/m3, R_nu) across 3 seesaw scales M_R
        scale_invariance_out: dict[str, dict[str, str]] = {}
        R_ref_q3inv2_f = (r_inv_f ** 2 - (r_inv_f * rho_q3inv2_f) ** 2) / (arb(1) - (r_inv_f * rho_q3inv2_f) ** 2)
        max_scale_inv_err_f = arb(0)
        for s_lbl, MR_f, MR_m in [
            ("Lambda_13_1p61e10_GeV", Lam13_GeV_f, Lam13_GeV_m),
            ("M_NR_2L_3p57e10_GeV", MNR_2L_GeV_f, MNR_2L_GeV_m),
            ("Lambda_14_6p94e10_GeV", Lam14_GeV_f, Lam14_GeV_m),
        ]:
            m1_s_f = (mD1_ref_GeV_f ** 2 / MR_f) * (arb(10) ** 12)
            m2_s_f = (mD2_ref_GeV_f ** 2 / MR_f) * (arb(10) ** 12)
            m3_s_f = (mD3_ref_GeV_f ** 2 / MR_f) * (arb(10) ** 12)
            R_s_f = (m2_s_f ** 2 - m1_s_f ** 2) / (m3_s_f ** 2 - m1_s_f ** 2)

            m1_s_m = (mD1_ref_GeV_m ** 2 / MR_m) * (mp.mpf(10) ** 12)
            m2_s_m = (mD2_ref_GeV_m ** 2 / MR_m) * (mp.mpf(10) ** 12)
            m3_s_m = (mD3_ref_GeV_m ** 2 / MR_m) * (mp.mpf(10) ** 12)
            R_s_m = (m2_s_m ** 2 - m1_s_m ** 2) / (m3_s_m ** 2 - m1_s_m ** 2)

            inv_err = abs(R_s_f - R_ref_q3inv2_f) / R_ref_q3inv2_f
            if inv_err > max_scale_inv_err_f:
                max_scale_inv_err_f = inv_err
            record_pair(f"seesaw_{s_lbl}_m3_meV", m3_s_f, m3_s_m)
            record_pair(f"seesaw_{s_lbl}_R_nu", R_s_f, R_s_m)

            scale_invariance_out[s_lbl] = {
                "M_R_GeV": fmt_arb(MR_f, 20),
                "m1_meV": fmt_arb(m1_s_f, 25),
                "m2_meV": fmt_arb(m2_s_f, 25),
                "m3_meV": fmt_arb(m3_s_f, 25),
                "m2_over_m3": fmt_arb(m2_s_f / m3_s_f, 35),
                "R_nu_dm21_over_dm31": fmt_arb(R_s_f, 35),
                "scale_invariance_rel_err": fmt_arb(inv_err, 20),
            }

        # Max dual-engine cross-check relative discrepancy across ALL recorded quantities
        max_cross_rel_err_f = arb(0)
        max_cross_label = ""
        for label, f_val, m_val in cross_engine_pairs:
            m_as_arb = arb(mp.nstr(m_val, WORK_DPS + 5))
            denom = abs(f_val)
            rel_err = abs(f_val - m_as_arb) / denom if denom > arb(0) else abs(f_val - m_as_arb)
            if rel_err > max_cross_rel_err_f:
                max_cross_rel_err_f = rel_err
                max_cross_label = label

    sympy_defects = run_symbolic_stage_t2_checks()

    wb = WitnessBuilder(
        "f3-f10-neutrino-doublet-mean-pmns-and-seesaw-closure",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Unified F-Table Gaps F3 & F10 (Neutrino Sector): Bring/Koszul O(h^4) doublet-mean "
        "alternating sandwich, two-sector Hodge-dual 3x3 PMNS & octant flip, and Type-I "
        "seesaw closure + scale invariance (160/150/120-dps, zero fitted parameters)"
    )

    wb.add_assertion(
        name="sympy_all_five_stage_t2_ring_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="F3F10NeutrinoDoubletMeanPMNSAndSeesawClosureBridge (SymPy exact verification)",
    )
    wb.add_assertion(
        name="flint_160dps_vs_mpmath_150dps_cross_engine_agreement_below_1e_minus_135",
        computed=fmt_arb(max_cross_rel_err_f, 20),
        expected="0",
        tolerance="1e-135",
        source=f"Independent python-flint (160 dps) vs mpmath (150 dps) across {len(cross_engine_pairs)} quantities (worst: {max_cross_label})",
    )
    wb.add_assertion(
        name="f3_bring_koszul_5term_alternating_sandwich_and_geom_mean_exact",
        computed=_flag(
            bool(koszul_oh4_f < r_inv_f < koszul_oh6_f < r_0_f < r_mul_f)
            and bool(R_inv_f < R_0_f < R_mul_f)
            and bool(geom_mean_res_f < arb("1e-145"))
        ),
        expected="1",
        tolerance="0",
        source="F3F10NeutrinoDoubletMeanPMNSAndSeesawClosureBridge.f3_oh4_koszul_normalization_and_alternating_sandwich",
    )
    wb.add_assertion(
        name="f3_m1_suppression_strict_and_21770_cross_certified_within_1e_minus_80",
        computed=_flag(all_m1_suppressed and bool(max_21770_cross_err_f < arb("1e-80"))),
        expected="1",
        tolerance="0",
        source="F3F10NeutrinoDoubletMeanPMNSAndSeesawClosureBridge.f3_mass_splitting_ratio_m1_suppression_and_monotonicity",
    )
    wb.add_assertion(
        name="f10_full_3x3_pmns_unitarity_jarlskog_an_invariance_and_pure12_octant_lock",
        computed=fmt_arb(max(max_unit_err_f, max_jarlskog_an_inv_err_f, pure12_octant_res_f), 20),
        expected="0",
        tolerance="1e-145",
        source="F3F10NeutrinoDoubletMeanPMNSAndSeesawClosureBridge.f10_hodge_dual_12_lower_octant_and_jarlskog_lock",
    )
    wb.add_assertion(
        name="f10_21809_five_pmns_arms_cross_certified_within_1e_minus_80",
        computed=fmt_arb(max_21809_cross_err_f, 20),
        expected="0",
        tolerance="1e-80",
        source="Cross-witness verification of all 5 two-sector Hodge-dual PMNS arms against merged #21809",
    )
    wb.add_assertion(
        name="f10_pure12_lower_octant_vs_cupA_upper_octant_strict_separation",
        computed=_flag(
            bool(pmns_obs_f["Hodge_Cup_G_lower_stage4A"]["s23"] < pmns_obs_f["Hodge_Pure_12_exact_theorem_point"]["s23"] < arb(1) / arb(2))
            and bool(arb(1) / arb(2) < pmns_obs_f["Hodge_Cup_C_upper"]["s23"] < pmns_obs_f["Hodge_Cup_A_upper"]["s23"])
        ),
        expected="1",
        tolerance="0",
        source="F3F10NeutrinoDoubletMeanPMNSAndSeesawClosureBridge.f10_skew_cayley_23_octant_flip_identity",
    )
    wb.add_assertion(
        name="f10_seesaw_2x2_det_3x3_scale_invariance_and_f3_dirac_link_exact",
        computed=fmt_arb(max(seesaw_2x2_det_res_f, max_scale_inv_err_f, f3_f10_dirac_link_res_f), 20),
        expected="0",
        tolerance="1e-145",
        source="F3F10NeutrinoDoubletMeanPMNSAndSeesawClosureBridge.f10_typeI_seesaw_3x3_scale_invariance_and_f3_link",
    )

    data = {
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "Reads proton-pinned q_0 from merged #21857, neutrino mass arms from merged #21770, "
            "and Hodge-dual PMNS / N70 seesaw anchors from merged #21809 without calling q_at."
        ),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "lean_module": "QOU.StandardModel.F3F10NeutrinoDoubletMeanPMNSAndSeesawClosureBridge",
        "f_table_closure_status": {
            "F3": (
                "Narrowed & algebraically closed on the custodial bidoublet O(h^4) Koszul series "
                "(exact 5-term alternating sandwich + m_1-suppression); continuum tau_Phi readout "
                "selecting k = -1 stays explicitly quarantined in F3ContinuumNormalizationPremise (fake_retirements = 0)."
            ),
            "F10": (
                "Unified across #21770 and #21809 (3x3 skew-Cayley PMNS unitarity, a_nu-invariant "
                "Jarlskog, pure-1-2 lower-octant lock, 2-3 octant flip, 2x2/3x3 Type-I seesaw closure "
                "& exact seesaw-scale invariance of ratios); irreducible absolute Majorana scale M_R "
                "(Volume II) and DUNE/Hyper-K-decidable 2-3 octant bit stay explicitly quarantined "
                "in F10SeesawScaleAndOctantPremise (fake_retirements = 0)."
            ),
        },
        "upstream_witnesses": {
            "21857": "computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json",
            "21770": "computations/standard_model/light-top-quark-and-neutrino-mass-bridge.witness.json",
            "21809": "computations/standard_model/hodge-dual-pmns-and-baryon-pion-cloud-bridge.witness.json",
            "q0_proton_pinned": q0_str,
            "max_cross_err_vs_21770": fmt_arb(max_21770_cross_err_f, 20),
            "max_cross_err_vs_21809": fmt_arb(max_21809_cross_err_f, 20),
        },
        "precision_contract": {
            "flint_internal_dps": FLINT_DPS,
            "mpmath_internal_dps": WORK_DPS,
            "witness_output_dps": OUT_DPS,
            "dual_engine_certified_quantities": len(cross_engine_pairs),
            "flint_vs_mpmath_max_rel_err": fmt_arb(max_cross_rel_err_f, 20),
            "flint_vs_mpmath_worst_quantity": max_cross_label,
        },
        "sympy_stage_t2_defects": sympy_defects,
        "pillar1_f3_oh4_koszul_and_m1_suppression_120dps": {
            "h0": fmt_arb(h0_f),
            "q2": fmt_arb(q2_f),
            "koszul_oh4_lower_4h2_minus_h4": fmt_arb(koszul_oh4_f),
            "r_inv_k_minus_1_16h2_over_q2sq": fmt_arb(r_inv_f),
            "koszul_oh6_upper_4h2_minus_h4_plus_h6_over_4": fmt_arb(koszul_oh6_f),
            "r_0_k_0_4h2": fmt_arb(r_0_f),
            "r_mul_k_plus_1_q2sq_h2": fmt_arb(r_mul_f),
            "remainder_oh6_exact": fmt_arb(rem_oh6_f, 35),
            "remainder_oh8_exact": fmt_arb(rem_oh8_f, 35),
            "R_nu_m1_zero_k_minus_1": fmt_arb(R_inv_f),
            "R_nu_m1_zero_k_0": fmt_arb(R_0_f),
            "R_nu_m1_zero_k_plus_1": fmt_arb(R_mul_f),
            "qou_21770_five_arms_m1_suppression": f3_m1_arms_out,
        },
        "pillar2_f10_hodge_dual_pmns_120dps": {
            "pure12_lower_octant_lock_residual": fmt_arb(pure12_octant_res_f, 20),
            "jarlskog_a_nu_invariance_max_rel_err_4_points": fmt_arb(max_jarlskog_an_inv_err_f, 20),
            "max_3x3_unitarity_err": fmt_arb(max_unit_err_f, 20),
            "arms": pmns_out,
        },
        "pillar3_f10_typeI_seesaw_and_f3_link_120dps": {
            "F3_F10_Dirac_ratio_mD2_over_mD3_4ad": fmt_arb(dirac_ratio_23_f),
            "F3_F10_dirac_link_rel_err": fmt_arb(f3_f10_dirac_link_res_f, 20),
            "seesaw_2x2_determinant_rel_err": fmt_arb(seesaw_2x2_det_res_f, 20),
            "seesaw_3x3_scale_invariance_max_rel_err": fmt_arb(max_scale_inv_err_f, 20),
            "scale_invariance_table": scale_invariance_out,
        },
        "comparison_boundary_experimental": {
            "note": (
                "All external oscillation data (NuFIT 6.0 IC24/IC19) are strictly isolated here "
                "and never enter any assertion."
            ),
            "NuFIT_6p0_IC24_NO": (
                "Delta m^2_21/Delta m^2_31 = 0.0298 +/- 0.0008, sin^2 theta_13 = 0.02195 +/- 0.00058, "
                "sin^2 theta_12 = 0.308 +/- 0.012, sin^2 theta_23 = 0.561 (+0.012/-0.015) (JHEP 12, 216, 2024)"
            ),
            "NuFIT_6p0_IC19_NO": (
                "Delta m^2_21/Delta m^2_31 = 0.0295 +/- 0.0008, sin^2 theta_23 = 0.470 (+0.017/-0.013)"
            ),
            "F3_ladder_pulls_m1_0_vs_IC24": {
                "k_minus_1_r_inv": fmt_arb((R_inv_f - nufit_ic24_R_f) / nufit_ic24_sig_f, 12),
                "k_0_r_0": fmt_arb((R_0_f - nufit_ic24_R_f) / nufit_ic24_sig_f, 12),
                "k_plus_1_r_mul": fmt_arb((R_mul_f - nufit_ic24_R_f) / nufit_ic24_sig_f, 12),
            },
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Unified F3 & F10 Neutrino Sector Closure Bridge:")
    print(
        f"  F3 O(h^4)    : {fmt_arb(koszul_oh4_f, 8)} < r_inv={fmt_arb(r_inv_f, 8)} < {fmt_arb(koszul_oh6_f, 8)} "
        f"< r_0={fmt_arb(r_0_f, 8)} < r_mul={fmt_arb(r_mul_f, 8)}"
    )
    print(
        f"  F3 NuFIT 6.0 : R_nu(k=-1, m1=0) = {fmt_arb(R_inv_f, 7)} (+{fmt_arb((R_inv_f - nufit_ic24_R_f) / nufit_ic24_sig_f, 4)}s IC24), "
        f"with q3^-2 m1 = {f3_m1_arms_out['F3_markov_m1_over_m2_q3inv2']['R_nu_dm21_over_dm31'][:8]} "
        f"({f3_m1_arms_out['F3_markov_m1_over_m2_q3inv2']['pull_sigma_NuFIT60_IC24_isolated'][:6]}s IC24)"
    )
    print(
        f"  F10 PMNS     : Pure12 s23={fmt_arb(pmns_obs_f['Hodge_Pure_12_exact_theorem_point']['s23'], 8)} (<0.5), "
        f"CupA s23={fmt_arb(pmns_obs_f['Hodge_Cup_A_upper']['s23'], 8)} (>0.5), "
        f"CupG s23={fmt_arb(pmns_obs_f['Hodge_Cup_G_lower_stage4A']['s23'], 8)}, "
        f"J a_nu-inv err = {fmt_arb(max_jarlskog_an_inv_err_f, 6)}"
    )
    print(
        f"  F10 Seesaw   : m_D2/m_D3 = 4 a_d = {fmt_arb(dirac_ratio_23_f, 8)}, "
        f"2x2 det err = {fmt_arb(seesaw_2x2_det_res_f, 6)}, "
        f"3x3 M_R scale-inv err = {fmt_arb(max_scale_inv_err_f, 6)}"
    )
    print(
        f"  Cross-Engine : {len(cross_engine_pairs)} quantities, max |flint - mpmath| rel err = "
        f"{fmt_arb(max_cross_rel_err_f, 6)} ({max_cross_label})"
    )

    if args.write:
        out_path = wb.save(
            extra={
                "q0Anchor": "proton",
                "q0AnchorReason": data["q0AnchorReason"],
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
            }
        )
        print(f"Wrote certified 120-dps witness: {out_path}")
    else:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")


if __name__ == "__main__":
    main()
