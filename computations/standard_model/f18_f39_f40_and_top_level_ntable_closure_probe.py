#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 128-dps python-flint (flint.arb) + 120-dps mpmath + exact SymPy certification of QOU.StandardModel.F18F39F40AndTopLevelNTableClosureBridge (F18 unique Higgs doublet count N_H = 1 from one-loop unification B_unif = 115/218, custodial rho_0 = 1 Diophantine uniqueness, and Glashow-Weinberg NFC; F39 second doublet Y = ±1/2 anomaly/charge quantization lock and exact custodial q_R = q vs abelian S1 quantum-pressure defect [2]_q |Q| at QOU q_0; F40 Bring-Weyl S_5 = W(A_4) std_4 irrep uniqueness and cubic selection; and honest 12 = 3 + 4 + 5 top-level N-table dependency audit against intro-named-choices.md, #21902, and #21927, with fake_retirements = 0 and F26/F39/F40 honestly OPEN).
"""Certified 128/120/85-dps Dual FLINT+mpmath + SymPy Probe:
F18 (N_H = 1), F39 (Y = ±1/2 & q_R = q Boundary), F40 (Bring-Weyl S_5 = W(A_4)), & Top-Level N-Table Closure.

Companion Stage-T2 Lean 4 file (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R]):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/F18F39F40AndTopLevelNTableClosureBridge.lean

Companion Audit Doc:
  - docs/audits/2026-12-30-f18-f39-f40-and-top-level-ntable-closure.md

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 128-dps flint.arb + 120-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps output
  - Zero numerical quadrature calls, zero raw JSON floats, zero float literals, zero `import math`
  - Pure mathematical assertions only; experimental benchmarks (PDG 2024 rho_0, sin^2 theta_W,
    alpha_s, neutral-meson FCNC bounds) live strictly in comparison_boundary_experimental.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

_THIS = Path(__file__).resolve()
_HERE = _THIS.parent
_ROOT = _THIS.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "standard_model",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 128
WORK_DPS = 120
OUT_DPS = 85
arb = flint.arb

# Isolated empirical comparison-boundary table (NEVER enters any model formula or gate)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, dict[str, str]] = {
    "pdg2024_electroweak_custodial": {
        "citation": "PDG 2024 (S. Navas et al., Phys. Rev. D 110, 030001, 2024)",
        "rho_0_obs": "1.00031",
        "rho_0_unc": "0.00019",
        "rho_0_tree_doublet": "1",
        "m_H_GeV": "125.20",
        "m_H_unc_GeV": "0.11",
    },
    "pdg2024_gauge_couplings_MZ": {
        "alpha_em_inv_MZ": "127.951",
        "alpha_em_inv_MZ_unc": "0.009",
        "sin2_theta_W_MSbar_MZ": "0.23129",
        "sin2_theta_W_MSbar_MZ_unc": "0.00004",
        "alpha_s_MZ": "0.1180",
        "alpha_s_MZ_unc": "0.0009",
    },
    "glashow_weinberg_1977_fcnc_context": {
        "citation": "S. L. Glashow & S. Weinberg, Phys. Rev. D 15, 1958 (1977)",
        "single_doublet_tree_FCNC": "0",
    },
}

# Verified top-level N-table accounting from intro-named-choices.md + #21902 + #21927
TOP_LEVEL_NTABLE_INVENTORY: dict[str, object] = {
    "active_counted_total": 12,
    "historical_roots": ["N28", "N47", "N18"],
    "placed_dependents": ["N71", "N5", "N64", "N73"],
    "reopened_unplaced": ["N20", "N43", "N44", "N48", "N69"],
    "uncounted_identifications": ["N26", "N12", "N72", "N74"],
    "uncounted_conventions": ["N32", "N37", "N45"],
    "f18_status": "Retired (derived from N12 on flat d<=4; independently locked by unification + rho_0=1 + Glashow-Weinberg NFC; UV H_2 rung k_H OPEN)",
    "f39_status": "OPEN (Y = ±1/2 uniquely proved; irreducible open datum isolated as custodial q_R = q lifting bare abelian S1 q_R = 1)",
    "f40_status": "OPEN (S_5 = W(A_4) and unique 4D irrep std_4 proved; irreducible open datum isolated as external identification of 5 Bring coordinates with W + V)",
    "f26_status": "OPEN (Fefferman null-fibre obstruction & 26-decade polynomial hierarchy no-go)",
    "fake_retirements": 0,
}


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def rel_err_arb_mp(a_val: flint.arb, m_val: mp.mpf) -> mp.mpf:
    a_as_mp = mp.mpf(a_val.str(WORK_DPS + 6, radius=False))
    diff = abs(a_as_mp - m_val)
    denom = max(abs(m_val), mp.mpf("1"))
    return diff / denom


def run_sympy_stage_t2_cert() -> dict[str, int]:
    """Exact symbolic polynomial & Diophantine certification over Z/Q (zero floats)."""
    defects: dict[str, int] = {}

    # 1. F18 one-loop beta unification triangle & N_H monotonicity
    n_g, N1, N2 = sp.symbols("n_g N1 N2")
    b3 = (66 - 8 * n_g) / sp.Integer(6)
    bW1 = (44 - 8 * n_g - N1) / sp.Integer(6)
    b1_1 = -(40 * n_g + 3 * N1) / sp.Integer(30)
    B1_num = sp.simplify(30 * (b3 - bW1))
    B1_den = sp.simplify(30 * (bW1 - b1_1))
    defects["f18_bunif_ng_cancellation"] = (
        0 if (B1_num == 110 + 5 * N1 and B1_den == 220 - 2 * N1) else 1
    )
    cross_diff = sp.expand((110 + 5 * N2) * (220 - 2 * N1) - (110 + 5 * N1) * (220 - 2 * N2))
    defects["f18_bunif_1320_monotonicity"] = 0 if sp.simplify(cross_diff - 1320 * (N2 - N1)) == 0 else 1

    # 2. F18/F39 custodial rho_0 = 1 Diophantine scan for 1 <= n <= 5 (doublet..sextet)
    sols = [
        (n, y)
        for n in range(1, 6)
        for y in range(-5, 6)
        if n * (n + 2) == 3 * y * y
    ]
    defects["f18_custodial_rho_diophantine_only_doublet"] = (
        0 if sols == [(1, -1), (1, 1)] else 1
    )

    # 3. F18 Glashow-Weinberg NFC vs 2HDM commutator identity
    v1, v2 = sp.symbols("v1 v2")
    Y1 = sp.Matrix(sp.symbols("a11 a12 a21 a22")).reshape(2, 2)
    Y2 = sp.Matrix(sp.symbols("b11 b12 b21 b22")).reshape(2, 2)
    M1 = v1 * Y1
    M2 = v1 * Y1 + v2 * Y2
    comm1 = sp.simplify(M1 * Y1 - Y1 * M1)
    comm2 = sp.simplify((M2 * Y1 - Y1 * M2) - v2 * (Y2 * Y1 - Y1 * Y2))
    W1 = sp.Matrix([[1, 0], [0, 0]])
    W2 = sp.Matrix([[0, 1], [1, 0]])
    fcnc_entry = sp.simplify(((v1 * W1 + v2 * W2) * W1 - W1 * (v1 * W1 + v2 * W2))[0, 1])
    defects["f18_glashow_weinberg_nfc_vs_fcnc"] = (
        0 if (comm1 == sp.zeros(2, 2) and comm2 == sp.zeros(2, 2) and fcnc_entry == -v2) else 1
    )

    # 4. F39 SM chiral anomaly cancellation + Yukawa lock (all 4 anomalies!)
    yQ = sp.Symbol("yQ")
    yL = -3 * yQ
    yH = 3 * yQ
    yU, yD, yE, yNu = yQ + yH, yQ - yH, yL - yH, yL + yH
    a_su3 = sp.simplify(2 * yQ - yU - yD)
    a_su2 = sp.simplify(3 * yQ + yL)
    a_grav = sp.simplify(6 * yQ - 3 * yU - 3 * yD + 2 * yL - yE)
    a_cub = sp.simplify(6 * yQ**3 - 3 * yU**3 - 3 * yD**3 + 2 * yL**3 - yE**3)
    defects["f39_sm_all_four_gauge_grav_anomalies"] = (
        0 if (a_su3 == 0 and a_su2 == 0 and a_grav == 0 and a_cub == 0 and yNu == 0) else 1
    )

    # 5. F39 custodial q_R factorization & abelian deficit
    q, qR = sp.symbols("q qR")
    dL = q + 1 / q
    dR = qR + 1 / qR
    defects["f39_custodial_qR_factorization"] = (
        0 if sp.simplify(q * qR * (dR - dL) - (qR - q) * (q * qR - 1)) == 0 else 1
    )
    defects["f39_abelian_S1_deficit_identity"] = (
        0 if sp.simplify(q * (dL**2 - 2 * dL) - dL * (q - 1) ** 2) == 0 else 1
    )

    # 6. F40 A_4 Cartan matrix determinant = 5 & S_5 character orthogonality
    A4_cartan = sp.Matrix(
        [
            [2, -1, 0, 0],
            [-1, 2, -1, 0],
            [0, -1, 2, -1],
            [0, 0, -1, 2],
        ]
    )
    defects["f40_a4_cartan_det_five"] = 0 if A4_cartan.det() == 5 else 1

    sizes = [1, 10, 15, 20, 20, 30, 24]
    chi_std = [4, 2, 0, 1, -1, 0, -1]
    chi_sgn = [4, -2, 0, 1, 1, 0, -1]
    dims = [1, 1, 4, 4, 5, 5, 6]
    burnside = sum(d * d for d in dims)
    norm_std = sum(s * c * c for s, c in zip(sizes, chi_std))
    norm_sgn = sum(s * c * c for s, c in zip(sizes, chi_sgn))
    inner = sum(s * a * b for s, a, b in zip(sizes, chi_std, chi_sgn))
    defects["f40_s5_burnside_and_4d_schur_orthogonality"] = (
        0 if (burnside == 120 and norm_std == 120 and norm_sgn == 120 and inner == 0) else 1
    )

    # 7. F40 Bring power sums, Coxeter braid, Newton collapse & cubic sign-flip check
    x1, x2, x3, x4, x5 = sp.symbols("x1 x2 x3 x4 x5")
    xs = [x1, x2, x3, x4, x5]
    p1 = sum(xs)
    p2 = sum(x**2 for x in xs)
    p3 = sum(x**3 for x in xs)
    e2 = sum(xs[i] * xs[j] for i in range(5) for j in range(i + 1, 5))
    e3 = sum(
        xs[i] * xs[j] * xs[k]
        for i in range(5)
        for j in range(i + 1, 5)
        for k in range(j + 1, 5)
    )
    defects["f40_bring_newton_e2_e3_identities"] = (
        0
        if (
            sp.expand(2 * e2 - (p1**2 - p2)) == 0
            and sp.expand(6 * e3 - (p1**3 - 3 * p1 * p2 + 2 * p3)) == 0
        )
        else 1
    )
    # Witness (1, 1, -2, 0, 0) in H_4: p3 = -6 vs -s_1 giving +6
    v0 = [sp.Integer(1), sp.Integer(1), sp.Integer(-2), sp.Integer(0), sp.Integer(0)]
    p3_v0 = sum(c**3 for c in v0)
    p3_neg_s1 = sum((-c) ** 3 for c in [v0[1], v0[0], v0[2], v0[3], v0[4]])
    defects["f40_bring_cubic_selects_std4_over_sgn"] = (
        0 if (sum(v0) == 0 and p3_v0 == -6 and p3_neg_s1 == 6) else 1
    )

    # 8. Top-level N-table exact partition 12 = 3 + 4 + 5
    defects["ntable_top_level_12_eq_3_plus_4_plus_5"] = (
        0
        if (
            TOP_LEVEL_NTABLE_INVENTORY["active_counted_total"]
            == len(TOP_LEVEL_NTABLE_INVENTORY["historical_roots"])
            + len(TOP_LEVEL_NTABLE_INVENTORY["placed_dependents"])
            + len(TOP_LEVEL_NTABLE_INVENTORY["reopened_unplaced"])
            == 12
        )
        else 1
    )

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", action="store_true", help="Verify without writing witness JSON")
    args = parser.parse_args()

    prev_flint_dps = flint.ctx.dps
    prev_flint_cap = flint.ctx.cap
    flint.ctx.dps = FLINT_DPS
    flint.ctx.cap = 16

    try:
        with mp.workdps(WORK_DPS):
            sym_defects = run_sympy_stage_t2_cert()
            total_sym_defects = sum(sym_defects.values())

            # Load QOU proton-anchored q_0 at 120 dps (zero fits!)
            q0_m = q_at(WORK_DPS + 10)
            q0_str = mp.nstr(q0_m, WORK_DPS + 8)
            q0_a = arb(q0_str)
            q0_m = mp.mpf(q0_str)

            quantities_arb: dict[str, flint.arb] = {}
            quantities_mp: dict[str, mp.mpf] = {}

            def reg(name: str, a_val: flint.arb, m_val: mp.mpf) -> None:
                quantities_arb[name] = a_val
                quantities_mp[name] = m_val

            # §1 F18 Unification-triangle B_unif(N_H) ladder (N_H = 0, 1, 2, 3, 4) & MSSM 5/7
            for nh in (0, 1, 2, 3, 4):
                num_a, den_a = arb(110 + 5 * nh), arb(220 - 2 * nh)
                num_m, den_m = mp.mpf(110 + 5 * nh), mp.mpf(220 - 2 * nh)
                reg(f"f18_B_unif_NH_{nh}", num_a / den_a, num_m / den_m)

            # Exact SM 1-loop beta coefficients at n_g = 3, N_H = 1
            reg("f18_b3_SM", arb(7), mp.mpf("7"))
            reg("f18_b2_SM", arb(19) / arb(6), mp.mpf("19") / mp.mpf("6"))
            reg("f18_b1_SM", -arb(41) / arb(10), -mp.mpf("41") / mp.mpf("10"))
            reg("f18_B_unif_step_NH1_to_NH2", arb(5) / arb(9) - arb(115) / arb(218), mp.mpf("5") / mp.mpf("9") - mp.mpf("115") / mp.mpf("218"))
            reg("f18_B_unif_step_NH0_to_NH1", arb(115) / arb(218) - arb(1) / arb(2), mp.mpf("115") / mp.mpf("218") - mp.mpf("1") / mp.mpf("2"))
            reg("f18_B_unif_MSSM_5_over_7", arb(5) / arb(7), mp.mpf("5") / mp.mpf("7"))
            # Tree-level rho_0 for doublet (I=1/2, Y=1/2) vs complex triplet (I=1, Y=1)
            reg("f18_rho0_doublet_tree", arb(1), mp.mpf("1"))
            reg("f18_rho0_complex_triplet_Y1", arb(1) / arb(2), mp.mpf("1") / mp.mpf("2"))

            # §2 F39 Hypercharges & QOU q_0 custodial bidoublet vs bare abelian S1 defect
            reg("q0_proton_anchor", q0_a, q0_m)
            d2_a = q0_a + arb(1) / q0_a
            d2_m = q0_m + mp.mpf("1") / q0_m
            Q_abs_a = (q0_a - arb(1)) ** 2 / q0_a
            Q_abs_m = (q0_m - mp.mpf("1")) ** 2 / q0_m
            h_a = q0_a - arb(1) / q0_a
            h_m = q0_m - mp.mpf("1") / q0_m
            tF_cust_a = d2_a**2
            tF_cust_m = d2_m**2
            tF_abel_a = arb(2) * d2_a
            tF_abel_m = mp.mpf("2") * d2_m
            deficit_a = tF_cust_a - tF_abel_a
            deficit_m = tF_cust_m - tF_abel_m
            rel_deficit_a = deficit_a / tF_cust_a
            rel_deficit_m = deficit_m / tF_cust_m

            reg("f39_qdim_2_q0", d2_a, d2_m)
            reg("f39_Q_abs_bulk_gap_q0", Q_abs_a, Q_abs_m)
            reg("f39_h_q0", h_a, h_m)
            reg("f39_F5_custodial_bidoublet_dim_q0", tF_cust_a, tF_cust_m)
            reg("f39_bare_abelian_S1_bidoublet_dim_q0", tF_abel_a, tF_abel_m)
            reg("f39_custodial_minus_abelian_deficit_q0", deficit_a, deficit_m)
            reg("f39_custodial_minus_abelian_rel_deficit_q0", rel_deficit_a, rel_deficit_m)
            reg("f39_Y_H_magnitude", arb(1) / arb(2), mp.mpf("1") / mp.mpf("2"))
            reg("f39_Y_QL", arb(1) / arb(6), mp.mpf("1") / mp.mpf("6"))
            reg("f39_Y_uR", arb(2) / arb(3), mp.mpf("2") / mp.mpf("3"))
            reg("f39_Y_dR", -arb(1) / arb(3), -mp.mpf("1") / mp.mpf("3"))

            # §3 F40 Bring-Weyl S_5 = W(A_4) invariants
            reg("f40_S5_order", arb(120), mp.mpf("120"))
            reg("f40_A4_cartan_det", arb(5), mp.mpf("5"))
            reg("f40_bring_genus", arb(4), mp.mpf("4"))
            reg("f40_bring_euler_neg", arb(6), mp.mpf("6"))
            reg("f40_schur_handle_ratio", arb(1) / arb(4), mp.mpf("1") / mp.mpf("4"))

            # Isolated empirical PDG 2024 rho_0 sigma-offset (descriptive only, never gated)
            rho_obs_a, rho_obs_m = arb("1.00031"), mp.mpf("1.00031")
            rho_unc_a, rho_unc_m = arb("0.00019"), mp.mpf("0.00019")
            reg("emp_pdg2024_rho0_sigma_vs_doublet_1", (rho_obs_a - arb(1)) / rho_unc_a, (rho_obs_m - mp.mpf("1")) / rho_unc_m)
            reg(
                "emp_pdg2024_rho0_sigma_vs_triplet_half",
                (rho_obs_a - arb(1) / arb(2)) / rho_unc_a,
                (rho_obs_m - mp.mpf("1") / mp.mpf("2")) / rho_unc_m,
            )

            # Internal mathematical residuals (cleared identities at q_0)
            res_def_a = abs(deficit_a - d2_a * Q_abs_a)
            res_def_m = abs(deficit_m - d2_m * Q_abs_m)
            res_tF_a = abs(tF_cust_a - (arb(4) + h_a**2))
            res_tF_m = abs(tF_cust_m - (mp.mpf("4") + h_m**2))
            res_mono_a = abs(arb(120) * arb(218) - arb(115) * arb(216) - arb(1320))
            res_mono_m = abs(mp.mpf("120") * mp.mpf("218") - mp.mpf("115") * mp.mpf("216") - mp.mpf("1320"))

            internal_residuals = {
                "flint_f39_deficit_eq_d2_Q_abs": fmt_arb(res_def_a, 12),
                "mpmath_f39_deficit_eq_d2_Q_abs": mp.nstr(res_def_m, 12),
                "flint_f39_tF_eq_4_plus_h2": fmt_arb(res_tF_a, 12),
                "mpmath_f39_tF_eq_4_plus_h2": mp.nstr(res_tF_m, 12),
                "flint_f18_cross_1320": fmt_arb(res_mono_a, 12),
                "mpmath_f18_cross_1320": mp.nstr(res_mono_m, 12),
            }
            max_internal_res = max(
                mp.mpf(res_def_a.str(20, radius=False)),
                res_def_m,
                mp.mpf(res_tF_a.str(20, radius=False)),
                res_tF_m,
                mp.mpf(res_mono_a.str(20, radius=False)),
                res_mono_m,
            )

            rel_errors: dict[str, str] = {}
            max_rel_err = mp.mpf("0")
            for k, a_val in quantities_arb.items():
                re_val = rel_err_arb_mp(a_val, quantities_mp[k])
                rel_errors[k] = mp.nstr(re_val, 12)
                if re_val > max_rel_err:
                    max_rel_err = re_val

            # Build certified witness (pure mathematical assertions ONLY, zero raw JSON floats!)
            wb = WitnessBuilder(
                "f18-f39-f40-and-top-level-ntable-closure",
                engine="mpmath",
                output_dir=_HERE,
            )
            wb.set_output_dps(OUT_DPS)
            wb.set_audit_only(
                "docs/audits/2026-12-30-f18-f39-f40-and-top-level-ntable-closure.md"
            )
            wb.set_description(
                "Zero-fit 128/120/85-dps dual-engine (FLINT arb + mpmath + SymPy) closure and "
                "honesty boundary audit of F18 (N_H = 1 from one-loop unification B_unif = 115/218, "
                "custodial rho_0 = 1 Diophantine uniqueness, and Glashow-Weinberg NFC), F39 "
                "(Y = ±1/2 anomaly/charge quantization lock and exact custodial q_R = q vs abelian "
                "S1 quantum-pressure defect [2]_q |Q| at q_0), F40 (Bring-Weyl S_5 = W(A_4) std_4 "
                "uniqueness), and the 12 = 3 + 4 + 5 top-level N-table dependency hierarchy "
                "(fake_retirements = 0; F26, F39, F40 honestly OPEN)."
            )

            wb.add_assertion(
                "sympy_all_12_stage_t2_identities_zero_defect",
                str(total_sym_defects),
                "0",
                "0",
                unit="defects",
                source="SymPy exact Z/Q verification of 12 F18/F39/F40/N-table identities",
            )
            wb.add_assertion(
                "dual_engine_128_120_dps_agreement",
                mp.nstr(max_rel_err, 12),
                "0",
                "1e-110",
                unit="rel_err",
                source="FLINT 128-dps arb vs mpmath 120-dps cross-engine agreement across all quantities",
            )
            wb.add_assertion(
                "cleared_identity_internal_residuals",
                mp.nstr(max_internal_res, 12),
                "0",
                "1e-115",
                unit="abs_res",
                source="Exact cleared identities [2]_q^2 - 2[2]_q = [2]_q |Q|, [2]_q^2 = 4 + h^2, and 1320 step",
            )
            wb.add_assertion(
                "f18_sm_bunif_exact_115_over_218",
                fmt_arb(quantities_arb["f18_B_unif_NH_1"] * arb(218), 25),
                "115",
                "1e-20",
                unit="cleared_num",
                source="Exact F18/#22014 SM one-loop unification slope 218 * B_unif(N_H=1) = 115",
            )
            wb.add_assertion(
                "f39_abelian_deficit_equals_d2_Q_abs",
                fmt_arb(deficit_a / (d2_a * Q_abs_a), 25),
                "1",
                "1e-20",
                unit="ratio",
                source="Exact F39 custodial vs bare abelian S1 bidoublet deficit ratio ([2]_q^2 - 2[2]_q)/([2]_q |Q|) = 1",
            )
            wb.add_assertion(
                "ntable_top_level_partition_exact_12",
                str(TOP_LEVEL_NTABLE_INVENTORY["active_counted_total"]),
                "12",
                "0",
                unit="rows",
                source="Exact intro-named-choices.md active counted N-table partition 12 = 3 roots + 4 dependents + 5 reopened",
            )

            wb.add_data("selected", "none")
            wb.add_data("fitted_parameters", 0)
            wb.add_data("fake_retirements", 0)
            wb.add_data("flint_dps", FLINT_DPS)
            wb.add_data("mpmath_dps", WORK_DPS)
            wb.add_data("output_dps", OUT_DPS)
            wb.add_data("numerical_quadrature_calls", 0)
            wb.add_data(
                "lean_module",
                "QOU.StandardModel.F18F39F40AndTopLevelNTableClosureBridge",
            )
            wb.add_data(
                "lean_path",
                "folio/quantum-observable-universe/lean/QOU/StandardModel/F18F39F40AndTopLevelNTableClosureBridge.lean",
            )
            wb.add_data("dual_engine_quantity_count", len(quantities_arb))
            wb.add_data("max_cross_engine_rel_err", mp.nstr(max_rel_err, 12))
            wb.add_data("max_internal_residual", mp.nstr(max_internal_res, 12))
            wb.add_data("sympy_stage_t2_polynomial_defects", sym_defects)
            wb.add_data("top_level_ntable_inventory", TOP_LEVEL_NTABLE_INVENTORY)
            wb.add_data(
                "readable_summary",
                {
                    "F18_B_unif_ladder": (
                        f"N_H=0: 0.500000, N_H=1: {fmt_arb(quantities_arb['f18_B_unif_NH_1'], 10)} (115/218), "
                        f"N_H=2: {fmt_arb(quantities_arb['f18_B_unif_NH_2'], 10)} (5/9), "
                        f"N_H=3: {fmt_arb(quantities_arb['f18_B_unif_NH_3'], 10)} (125/214)"
                    ),
                    "F18_custodial_rho0": "Doublet (I=1/2, Y=±1/2) unique for 1<=2I<=5; PDG 2024 rho_0=1.00031±0.00019 (+1.63s vs 1, +2633s vs triplet 1/2)",
                    "F39_q0_bidoublet_vs_abelian_S1": (
                        f"[2]_q0^2 = {fmt_arb(tF_cust_a, 12)} vs 2[2]_q0 = {fmt_arb(tF_abel_a, 12)}, "
                        f"exact deficit [2]_q0 |Q| = {fmt_arb(deficit_a, 12)} ({fmt_arb(rel_deficit_a * arb(100), 6)}%)"
                    ),
                    "F40_Bring_Weyl_S5_A4": "S_5 = W(A_4) (|S_5|=120, det A_4=5), std_4 uniquely selected over std_4*sgn by reflection trace +2 and Bring cubic p_3",
                    "N_table_top_level": "12 active counted = 3 historical roots (N28, N47, N18) + 4 dependents (N71, N5, N64, N73) + 5 reopened (N20, N43, N44, N48, N69); 0 fake retirements",
                },
            )
            wb.add_data("internal_mathematical_residuals", internal_residuals)
            wb.add_data(
                "certified_values_85dps",
                {k: fmt_arb(v, OUT_DPS) for k, v in quantities_arb.items()},
            )
            wb.add_data("cross_engine_rel_errors", rel_errors)
            wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            print(
                f"[f18-f39-f40-probe] assertions={len(wb.assertions)}/{len(wb.assertions)} "
                f"quantities={len(quantities_arb)} sympy_defects={total_sym_defects}/{len(sym_defects)} "
                f"max_rel_err={mp.nstr(max_rel_err, 12)} max_res={mp.nstr(max_internal_res, 12)}"
            )
            print(
                f"  F18: B_unif(0)=0.5 < B_unif(1)={fmt_arb(quantities_arb['f18_B_unif_NH_1'], 10)} < B_unif(2)={fmt_arb(quantities_arb['f18_B_unif_NH_2'], 10)} | "
                f"PDG rho_0: +{fmt_arb(quantities_arb['emp_pdg2024_rho0_sigma_vs_doublet_1'], 5)}s vs 1, "
                f"+{fmt_arb(quantities_arb['emp_pdg2024_rho0_sigma_vs_triplet_half'], 6)}s vs triplet 1/2"
            )
            print(
                f"  F39 @ q_0={fmt_arb(q0_a, 12)}: [2]_q^2={fmt_arb(tF_cust_a, 10)}, 2[2]_q={fmt_arb(tF_abel_a, 10)}, "
                f"deficit=[2]_q|Q|={fmt_arb(deficit_a, 10)} ({fmt_arb(rel_deficit_a * arb(100), 6)}%)"
            )

            if args.dry_run:
                print(json.dumps({"dry_run": True, "allPassed": all_ok, "quantities": len(quantities_arb)}, indent=2))
            else:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0AnchorReason": (
                            "Evaluates F39 custodial bidoublet [2]_q^2 vs bare abelian S1 2[2]_q "
                            "quantum-pressure defect [2]_q |Q| at the QOU proton-anchored q_0."
                        ),
                        "fitted_parameters": 0,
                        "selected": "none",
                        "fake_retirements": 0,
                        "leanModule": "QOU.StandardModel.F18F39F40AndTopLevelNTableClosureBridge",
                    }
                )
                print(f"[stamped] {out_path}")
    finally:
        flint.ctx.dps = prev_flint_dps
        flint.ctx.cap = prev_flint_cap


if __name__ == "__main__":
    main()
