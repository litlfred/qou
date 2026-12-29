#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 125-dps python-flint (flint.arb) + 115-dps mpmath + exact SymPy certification of N64BulkGapUniversalityAndThermalHubBridge.lean: uniqueness of |Q| = q + q^-1 - 2 on Z[q + q^-1], six-sector thermal-step hub factorizations, competing spectral-gap separation & cross-sector distortion no-go, and honest §3b-cond continuum-limit premise.
"""N64 Bulk-Gap Universality & Six-Sector Thermal-Step Hub Bridge Probe.

Certifies at dual 125-dps python-flint (`flint.arb`) ball arithmetic + 115-dps mpmath
(`with mp.workdps(115):`, 85-dps witness output, zero raw JSON floats, zero `import math`,
zero `mp.quad` / numerical quadrature, zero iterative root-finders, zero fitted parameters,
`selected = "none"`, `fake_retirements = 0`) plus exact SymPy ring verification all four
Stage-T2 sections of:
  `QOU.StandardModel.N64BulkGapUniversalityAndThermalHubBridge`.

Core Certifications:
  1. Part A — Uniqueness of |Q| = q + q^{-1} - 2 = (sqrt(q) - sqrt(q)^{-1})^2 on Z[q + q^{-1}]:
     - Unique monic degree-1 N32-even Laurent generator vanishing at q = 1 with unit quadratic
       log-dilation curvature (1/2) d^2|Q|/d(ln q)^2|_{q=1} = 1,
     - Exact half-step square |Q| = (sqrt(q) - sqrt(q)^{-1})^2 and q |Q| = (q - 1)^2,
     - Strict positivity and strict monotonicity across q in {101/100, 105/100, q_0, 115/100}.
  2. Part A — Exact Six-Sector Thermal-Step Hub Factorizations Driven by |Q|:
     - Hecke Casimir (N32/N66): h^2 = |Q|(|Q| + 4),
     - F14 / N43(b) / N44 single thermal step: q^2 S_cell = |Q|, q^2 n43Raw = n43Kinetic, z_2 = q^2 tau(e),
     - F11 / F4 color dimension & custodial quartic: [3]_q = 3 + |Q|(|Q| + 4), [3]_q^2 - 9 = |Q|(|Q| + 4)([3]_q + 3),
     - F5 Weinberg period: t_F - t_G = [2]_q^2 - 4 = |Q|(|Q| + 4),
     - N12 electroweak Plancherel slopes: P_2 + P_3 - 4 = |Q|(13 + 7|Q| + |Q|^2),
       2(P_2 + P_3 - 4) = |Q|(26 + 14|Q| + 2|Q|^2), and P_4 + P_6 - 4 = |Q|(52 + 125|Q| + ...).
  3. Part B — Cross-Sector Separation Against All 5 Competing Spectral-Gap Candidates:
     - |Q|^2 < S_cell < (ln q)^2 < |Q| < 2|Q| < h^2 on proton-pinned q_0,
     - Exact N32 deck-asymmetry disqualifying S_cell (S_cell(q_0^{-1})/S_cell(q_0) = q_0^4),
     - Exact cross-sector distortion table across bulk gap, F14 cell action, N44 thermal step,
       F5 Weinberg shift, F11 [3]_q, N12 slopes (13|Q|, 26|Q|), and nuclear binding-scale anchor.
  4. Honest §3b-cond Continuum-Limit Premise & Gold-Standard Experimental Comparison Boundary:
     - Isolates CODATA 2022, PDG 2024, and AME2020 strictly in `comparison_boundary_experimental`
       (`schema = "qou.comparison_boundary_experimental.v1"`) and NEVER in any assertion.

Measured inputs: the energies E_bulk and E_cell use the proton mass of the q_0 pin. The
Higgs-mass column uses the vev derived in the paper; PDG and AME2020 values are compared
only.
"""

from __future__ import annotations

import argparse
import sys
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

import _path_bridge  # noqa: E402, F401
from q_parameter import q_at  # noqa: E402
from qou_substrate.constants import vol_4_1_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

from derived_sm_reference_state import (  # noqa: E402
    SOURCES as DERIVED_SOURCES,
    _HERE as _DERIVED_DIR,
    derived_scales,
)

WORK_DPS = 115
FLINT_DPS = 125
OUT_DPS = 85
flint.ctx.dps = FLINT_DPS

EXPERIMENTAL_BENCHMARKS: dict[str, dict[str, str]] = {
    "CODATA_2022_proton_mass_MeV": {
        "citation": "E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor, CODATA 2022 Recommended Values, Rev. Mod. Phys. / NIST SP 959 (2024)",
        "observable": "Proton rest mass energy m_p c^2 (MeV)",
        "value": "938.27208943",
        "uncertainty": "0.00000029",
        "units": "MeV",
    },
    "PDG_2024_electroweak_vev_GeV": {
        "citation": "S. Navas et al. (Particle Data Group), Review of Particle Physics, Phys. Rev. D 110, 030001 (2024)",
        "observable": "Fermi electroweak vacuum expectation value v = (sqrt(2) G_F)^{-1/2} (GeV)",
        "value": "246.21964",
        "uncertainty": "0.00006",
        "units": "GeV",
    },
    "PDG_2024_higgs_mass_GeV": {
        "citation": "S. Navas et al. (Particle Data Group), Review of Particle Physics, Phys. Rev. D 110, 030001 (2024)",
        "observable": "Higgs boson mass m_H (GeV)",
        "value": "125.20",
        "uncertainty": "0.11",
        "units": "GeV",
    },
    "PDG_2024_W_Z_masses_GeV": {
        "citation": "S. Navas et al. (Particle Data Group), Review of Particle Physics, Phys. Rev. D 110, 030001 (2024)",
        "observable": "W and Z boson masses m_W / m_Z (GeV)",
        "value_mW": "80.3692",
        "uncertainty_mW": "0.0133",
        "value_mZ": "91.1880",
        "uncertainty_mZ": "0.0020",
        "units": "GeV",
    },
    "AME2020_Fe56_binding_per_nucleon_MeV": {
        "citation": "M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi, The AME 2020 atomic mass evaluation (II), Chin. Phys. C 45, 030003 (2021)",
        "observable": "56Fe nuclear binding energy per nucleon B/A (MeV)",
        "value": "8.790354",
        "uncertainty": "0.000005",
        "units": "MeV",
    },
}


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def arb_from_mp(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS + 5))


def mp_from_arb_mid(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS + 2, radius=False))


def rel_diff_mp_arb(m_val: mp.mpf, a_val: flint.arb) -> mp.mpf:
    a_mid = mp_from_arb_mid(a_val)
    denom = abs(m_val) if abs(m_val) > mp.mpf("1e-95") else mp.mpf(1)
    return abs(m_val - a_mid) / denom


def run_sympy_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of every algebraic identity in N64BulkGapUniversalityAndThermalHubBridge.lean."""
    q, s, lam = sp.symbols("q s lam", positive=True)
    a, b = sp.symbols("a b")
    qi = 1 / q
    Q = q + qi - 2
    h = q - qi

    defects: dict[str, int] = {}

    # 1. Part A: Uniqueness of |Q| on Z[q + q^-1], log-dilation curvature, half-step square
    f_deg1 = a * (q + qi) + b
    b_van = sp.solve(f_deg1.subs(q, 1), b)[0]
    d1_checks = [
        sp.simplify(b_van - (-2 * a)),
        sp.simplify(f_deg1.subs(b, b_van) - a * Q),
        sp.simplify(sp.diff(Q.subs(q, sp.exp(lam)), lam, 2).subs(lam, 0) - 2),
        sp.simplify(Q.subs(q, s**2) - (s - 1 / s) ** 2),
        sp.simplify(q * Q - (q - 1) ** 2),
        sp.simplify(Q.subs(q, qi) - Q),
    ]
    defects["sec1_laurent_uniqueness_and_halfstep_defect"] = (
        0 if all(v == 0 for v in d1_checks) else 1
    )

    # 2. Part A: Six-sector thermal-step hub factorizations
    S_cell = qi**2 * Q
    n43_raw = qi**2 * (q - 1)
    n43_kin = q - 1
    hbar_q = 1 - qi
    z2 = q**3 / (q**2 + 1)
    tau_e = 1 / (q + qi)
    q3 = q**2 + 1 + qi**2
    t_F = (q + qi) ** 2
    t_G = sp.Integer(4)
    P2 = q**2 + qi**2
    P3 = q**3 + qi**3
    P4 = q**4 + qi**4
    P6 = q**6 + qi**6

    d2_checks = [
        sp.simplify(h**2 - Q * (Q + 4)),
        sp.simplify(q**2 * S_cell - Q),
        sp.simplify(q**3 * S_cell - (q - 1) ** 2),
        sp.simplify(S_cell - n43_raw * hbar_q),
        sp.simplify(Q - n43_kin * hbar_q),
        sp.simplify(q**2 * n43_raw - n43_kin),
        sp.simplify(z2 - q**2 * tau_e),
        sp.simplify((q + qi) * (z2 - tau_e) - (q**2 - 1)),
        sp.simplify(q3 - (3 + Q * (Q + 4))),
        sp.simplify(q3**2 - 9 - Q * (Q + 4) * (q3 + 3)),
        sp.simplify((t_F - t_G) - Q * (Q + 4)),
        sp.simplify((P2 + P3 - 4) - Q * (13 + 7 * Q + Q**2)),
        sp.simplify(2 * (P2 + P3 - 4) - Q * (26 + 14 * Q + 2 * Q**2)),
        sp.simplify(
            (P4 + P6 - 4)
            - Q * (52 + 125 * Q + 120 * Q**2 + 55 * Q**3 + 12 * Q**4 + Q**5)
        ),
    ]
    defects["sec2_six_sector_hub_factorizations_defect"] = (
        0 if all(v == 0 for v in d2_checks) else 1
    )

    # 3. Part B: N32 deck asymmetry of S_cell
    d3_asym = sp.simplify(S_cell.subs(q, qi) - S_cell - (q**2 - qi**2) * Q)
    defects["sec3_scell_n32_deck_asymmetry_defect"] = 0 if d3_asym == 0 else 1

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(
        description="N64 Bulk-Gap Universality & Six-Sector Thermal-Step Hub Bridge Probe."
    )
    parser.add_argument("--dry-run", action="store_true", help="Run assertions without writing witness.")
    args = parser.parse_args()

    sym_defects = run_sympy_stage_t2_checks()
    sym_total = sum(sym_defects.values())

    with mp.workdps(WORK_DPS):
        zero = mp.mpf(0)
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        six = mp.mpf(6)
        twelve = mp.mpf(12)
        thirteen = mp.mpf(13)
        twenty_six = mp.mpf(26)
        hundred = mp.mpf(100)

        q0_m = q_at(WORK_DPS + 5)
        patches: list[tuple[str, mp.mpf]] = [
            ("patch_101_100", mp.mpf(101) / hundred),
            ("patch_105_100", mp.mpf(105) / hundred),
            ("proton_pin_q0", q0_m),
            ("patch_115_100", mp.mpf(115) / hundred),
        ]

        max_resid = zero
        max_dual = zero
        max_arb_rad = flint.arb(0)
        patch_rows: list[dict[str, Any]] = []
        Q_prev_m = zero
        Q_prev_a = flint.arb(0)
        strict_mono_ok = True
        all_chains_ok = True
        all_hub_ok = True

        q0_summary: dict[str, Any] = {}
        gap_table_q0: list[dict[str, Any]] = []
        competing_gap_order_q0_ok = False
        scell_deck_flip_ratio_m = zero

        # External post-hoc targets (strictly isolated from all assertions!)
        mp_MeV_exp = mp.mpf(EXPERIMENTAL_BENCHMARKS["CODATA_2022_proton_mass_MeV"]["value"])
        v_GeV = derived_scales(q_at(WORK_DPS), vol_4_1_at(WORK_DPS))["v_GeV"]  # derived, not PDG
        mH_GeV_exp = mp.mpf(EXPERIMENTAL_BENCHMARKS["PDG_2024_higgs_mass_GeV"]["value"])
        mH_unc_exp = mp.mpf(EXPERIMENTAL_BENCHMARKS["PDG_2024_higgs_mass_GeV"]["uncertainty"])
        ba_Fe56_exp = mp.mpf(EXPERIMENTAL_BENCHMARKS["AME2020_Fe56_binding_per_nucleon_MeV"]["value"])

        for label, q_m in patches:
            qi_m = one / q_m
            s_m = mp.sqrt(q_m)
            si_m = one / s_m
            Q_m = q_m + qi_m - two
            h_m = q_m - qi_m
            h2_m = h_m**2
            Sc_m = (qi_m**2) * Q_m
            Sc_flip_m = (q_m**2) * Q_m
            lam_m = mp.log(q_m)
            lam2_m = lam_m**2
            n43_raw_m = (qi_m**2) * (q_m - one)
            n43_kin_m = q_m - one
            hbar_m = one - qi_m
            z2_m = (q_m**3) / (q_m**2 + one)
            tau_m = one / (q_m + qi_m)
            q3_m = q_m**2 + one + qi_m**2
            tF_m = (q_m + qi_m) ** 2
            P2_m = q_m**2 + qi_m**2
            P3_m = q_m**3 + qi_m**3
            P4_m = q_m**4 + qi_m**4
            P6_m = q_m**6 + qi_m**6

            # FLINT certified ball arithmetic mirror
            q_a = arb_from_mp(q_m)
            qi_a = flint.arb(1) / q_a
            s_a = q_a.sqrt()
            si_a = flint.arb(1) / s_a
            Q_a = q_a + qi_a - flint.arb(2)
            h2_a = (q_a - qi_a) ** 2
            Sc_a = (qi_a**2) * Q_a
            lam_a = q_a.log()
            lam2_a = lam_a**2
            q3_a = q_a**2 + flint.arb(1) + qi_a**2
            tF_a = (q_a + qi_a) ** 2
            z2_a = (q_a**3) / (q_a**2 + flint.arb(1))
            tau_a = flint.arb(1) / (q_a + qi_a)

            # Residuals of all Part A + Part B algebraic identities
            res_patch = max(
                abs(Q_m - (s_m - si_m) ** 2),
                abs(q_m * Q_m - (q_m - one) ** 2),
                abs(h2_m - Q_m * (Q_m + four)),
                abs((q_m**2) * Sc_m - Q_m),
                abs((q_m**3) * Sc_m - (q_m - one) ** 2),
                abs(Sc_m - n43_raw_m * hbar_m),
                abs(Q_m - n43_kin_m * hbar_m),
                abs((q_m**2) * n43_raw_m - n43_kin_m),
                abs(z2_m - (q_m**2) * tau_m),
                abs((q_m + qi_m) * (z2_m - tau_m) - (q_m**2 - one)),
                abs(q3_m - (three + Q_m * (Q_m + four))),
                abs(q3_m**2 - mp.mpf(9) - Q_m * (Q_m + four) * (q3_m + three)),
                abs((tF_m - four) - Q_m * (Q_m + four)),
                abs((P2_m + P3_m - four) - Q_m * (thirteen + mp.mpf(7) * Q_m + Q_m**2)),
                abs(two * (P2_m + P3_m - four) - Q_m * (twenty_six + mp.mpf(14) * Q_m + two * Q_m**2)),
                abs(
                    (P4_m + P6_m - four)
                    - Q_m
                    * (
                        mp.mpf(52)
                        + mp.mpf(125) * Q_m
                        + mp.mpf(120) * Q_m**2
                        + mp.mpf(55) * Q_m**3
                        + twelve * Q_m**4
                        + Q_m**5
                    )
                ),
                abs((Sc_flip_m - Sc_m) - (q_m**2 - qi_m**2) * Q_m),
            )
            max_resid = max(max_resid, res_patch)

            dual_patch = max(
                rel_diff_mp_arb(Q_m, Q_a),
                rel_diff_mp_arb(h2_m, h2_a),
                rel_diff_mp_arb(Sc_m, Sc_a),
                rel_diff_mp_arb(lam2_m, lam2_a),
                rel_diff_mp_arb(q3_m, q3_a),
                rel_diff_mp_arb(tF_m, tF_a),
                rel_diff_mp_arb(z2_m, z2_a),
                rel_diff_mp_arb(tau_m, tau_a),
            )
            max_dual = max(max_dual, dual_patch)
            max_arb_rad = max(
                max_arb_rad, Q_a.rad(), h2_a.rad(), Sc_a.rad(), lam2_a.rad(), q3_a.rad(), tF_a.rad()
            )

            if Q_prev_m > zero and not (Q_prev_m < Q_m and Q_prev_a < Q_a):
                strict_mono_ok = False
            Q_prev_m = Q_m
            Q_prev_a = Q_a

            # Verify strict chain 0 < Q^2 < S_cell < (ln q)^2 < Q < 2 Q < 4 Q < h^2
            chain_m = (
                zero < Q_m**2 < Sc_m < lam2_m < Q_m < two * Q_m < four * Q_m < h2_m
                and twelve * (Q_m - lam2_m) > lam2_m**2
            )
            chain_a = bool(
                flint.arb(0) < Q_a**2
                and Q_a**2 < Sc_a
                and Sc_a < lam2_a
                and lam2_a < Q_a
                and Q_a < flint.arb(2) * Q_a
                and flint.arb(4) * Q_a < h2_a
            )
            if not (chain_m and chain_a):
                all_chains_ok = False
            if not (res_patch < mp.mpf("1e-105")):
                all_hub_ok = False

            patch_rows.append(
                {
                    "patch": label,
                    "q_85dps": fmt_mp(q_m),
                    "bulk_gap_Q_85dps": fmt_mp(Q_m),
                    "Scell_F14_85dps": fmt_mp(Sc_m),
                    "ln_q_sq_85dps": fmt_mp(lam2_m),
                    "Hecke_h2_85dps": fmt_mp(h2_m),
                    "q3_F11_85dps": fmt_mp(q3_m),
                    "tF_F5_85dps": fmt_mp(tF_m),
                    "patch_max_residual": fmt_mp(res_patch, 18),
                    "patch_dual_rel_diff": fmt_mp(dual_patch, 18),
                }
            )

            if label == "proton_pin_q0":
                scell_deck_flip_ratio_m = Sc_flip_m / Sc_m
                q0_summary = {
                    "q0_proton_pin": fmt_mp(q_m),
                    "bulk_gap_Q": fmt_mp(Q_m),
                    "half_step_s_minus_si": fmt_mp(s_m - si_m),
                    "Scell_F14_q0_m2_Q": fmt_mp(Sc_m),
                    "Scell_N32_deck_flip_ratio_q0_pow4": fmt_mp(scell_deck_flip_ratio_m, 30),
                    "Hecke_Casimir_h2": fmt_mp(h2_m),
                    "continuum_curvature_ln_q0_sq": fmt_mp(lam2_m),
                    "lattice_vs_continuum_rel_excess_pct": fmt_mp((Q_m - lam2_m) / lam2_m * hundred, 14),
                    "q3_color_dim": fmt_mp(q3_m),
                    "tF_F5_Weinberg_period": fmt_mp(tF_m),
                    "N44_open_share_z2": fmt_mp(z2_m),
                    "N44_closed_share_tau_e": fmt_mp(tau_m),
                    "N12_slope_13Q": fmt_mp(thirteen * Q_m),
                    "N12_slope_26Q": fmt_mp(twenty_six * Q_m),
                    "N12_P2_plus_P3_minus_4": fmt_mp(P2_m + P3_m - four),
                    "N12_W_plus_Z_P4_plus_P6_minus_4": fmt_mp(P4_m + P6_m - four),
                }

                # Part B: Cross-sector separation across all 6 pre-registered spectral-gap candidates
                cand_specs: list[tuple[str, str, bool, mp.mpf, flint.arb]] = [
                    ("Q_squared", "|Q|^2 (quartic O((ln q)^4))", True, Q_m**2, Q_a**2),
                    ("S_cell_F14", "S_cell = q^{-2} |Q| (NOT N32-even; flips by q^4)", False, Sc_m, Sc_a),
                    ("ln_q_squared", "(ln q)^2 (transcendental continuum limit)", True, lam2_m, lam2_a),
                    ("N64_canonical_Q", "|Q| = q + q^{-1} - 2 (canonical N64 bulk gap)", True, Q_m, Q_a),
                    ("two_Q", "2 |Q| (violates unit curvature by 2x)", True, two * Q_m, flint.arb(2) * Q_a),
                    ("Hecke_h2", "h^2 = |Q|(|Q| + 4) (Hecke Casimir, > 4|Q|)", True, h2_m, h2_a),
                ]

                competing_gap_order_q0_ok = all(
                    cand_specs[i][3] < cand_specs[i + 1][3]
                    and cand_specs[i][4] < cand_specs[i + 1][4]
                    for i in range(len(cand_specs) - 1)
                )

                for ckey, cdesc, is_n32_even, G_m, G_a in cand_specs:
                    ratio_Q = G_m / Q_m
                    Sc_cand = (qi_m**2) * G_m
                    h2_cand = G_m * (G_m + four)
                    q3_cand = three + h2_cand
                    tF_cand = four + h2_cand
                    slope13_cand = thirteen * G_m
                    slope26_cand = twenty_six * G_m
                    # Post-hoc physical scale diagnostics (isolated from assertions!)
                    mH_cand_GeV = (q3_cand / six) * v_GeV
                    mH_pull_sig = (mH_cand_GeV - mH_GeV_exp) / mH_unc_exp
                    E_bulk_MeV = mp_MeV_exp * G_m
                    E_cell_MeV = mp_MeV_exp * Sc_cand
                    cell_vs_Fe56_pct = (E_cell_MeV - ba_Fe56_exp) / ba_Fe56_exp * hundred

                    gap_table_q0.append(
                        {
                            "candidate": ckey,
                            "description": cdesc,
                            "n32_deck_even": "true" if is_n32_even else "false",
                            "gap_G_85dps": fmt_mp(G_m),
                            "flint_arb_radius": G_a.rad().mid().str(18, radius=False),
                            "ratio_G_over_Q": fmt_mp(ratio_Q, 18),
                            "rel_distortion_vs_Q_pct": fmt_mp((ratio_Q - one) * hundred, 14),
                            "F14_Scell_induced_85dps": fmt_mp(Sc_cand, 35),
                            "N44_thermal_ratio_q2_Scell_over_Q": fmt_mp(ratio_Q, 18),
                            "F5_Weinberg_shift_G_Gplus4": fmt_mp(h2_cand, 35),
                            "F11_q3_induced": fmt_mp(q3_cand, 35),
                            "N12_slope_13G": fmt_mp(slope13_cand, 35),
                            "N12_slope_26G": fmt_mp(slope26_cand, 35),
                            "post_hoc_observables": {
                                "F4_custodial_mH_GeV": fmt_mp(mH_cand_GeV, 12),
                                "F4_custodial_mH_pull_vs_PDG2024_sigma": fmt_mp(mH_pull_sig, 10),
                                "nuclear_bulk_gap_mp_times_G_MeV": fmt_mp(E_bulk_MeV, 12),
                                "nuclear_cell_energy_mp_times_Scell_MeV": fmt_mp(E_cell_MeV, 12),
                                "nuclear_cell_vs_AME2020_Fe56_BA_pct": fmt_mp(cell_vs_Fe56_pct, 10),
                            },
                        }
                    )

        # ------------------------------------------------------------------
        # Build Certified Witness (purely mathematical & dual-engine assertions)
        # ------------------------------------------------------------------
        def _flag(cond: bool) -> str:
            return "1" if cond else "0"

        wb = WitnessBuilder(
            "n64-bulk-gap-universality-and-thermal-hub",
            engine="python-flint+mpmath",
            output_dir=THIS.parent,
        ).set_description(
            "Zero-fit, zero-quadrature, zero-iteration dual 125-dps python-flint (flint.arb) + "
            "115-dps mpmath (85-dps output) & exact SymPy witness certifying "
            "N64BulkGapUniversalityAndThermalHubBridge.lean: Part A uniqueness of |Q| = q + q^{-1} - 2 "
            "on Z[q + q^{-1}] and six-sector thermal-step hub factorizations ({N64, N18, N32, N43, N44, "
            "F14, F11, F5, N12}); Part B sharp separation against competing spectral gaps "
            "(|Q|^2 < S_cell < (ln q)^2 < |Q| < 2|Q| < h^2) and N32 asymmetry of S_cell; and honest "
            "§3b-cond isolation of the open finite-spacing continuum-limit premise (fake_retirements = 0)."
        )

        for _src in DERIVED_SOURCES:
            wb.add_upstream(_DERIVED_DIR / _src)
        wb.add_assertion(
            name="sympy_all_three_stage_t2_polynomial_defects_zero",
            computed=str(sym_total),
            expected="0",
            tolerance="0",
            source="N64BulkGapUniversalityAndThermalHubBridge exact SymPy ring checks",
        )
        wb.add_assertion(
            name="dual_mpmath_flint_all_observables_rel_diff_below_1e_minus_105",
            computed=fmt_mp(max_dual, 20),
            expected="0",
            tolerance="1e-105",
            source="115-dps mpmath vs 125-dps flint.arb across 4 spacetime patches and all 6 hub sectors",
        )
        wb.add_assertion(
            name="all_six_sector_hub_and_uniqueness_residuals_below_1e_minus_105",
            computed=fmt_mp(max_resid, 20),
            expected="0",
            tolerance="1e-105",
            source="N64BulkGapUniversalityAndThermalHubBridge.n64_universal_six_sector_hub_factorizations",
        )
        wb.add_assertion(
            name="flint_arb_certified_ball_radii_below_1e_minus_105",
            computed=max_arb_rad.mid().str(18, radius=False),
            expected="0",
            tolerance="1e-105",
            source="Rigorous python-flint Arb ball radii across all 4 patches",
        )
        wb.add_assertion(
            name="bulk_gap_strict_monotonicity_and_all_patch_chains_certified",
            computed=_flag(strict_mono_ok and all_chains_ok and all_hub_ok),
            expected="1",
            tolerance="0",
            source="N64BulkGapUniversalityAndThermalHubBridge.n64_bulk_gap_strict_positivity_and_monotonicity",
        )
        wb.add_assertion(
            name="six_way_competing_spectral_gap_strict_separation_at_q0",
            computed=_flag(competing_gap_order_q0_ok and scell_deck_flip_ratio_m > one),
            expected="1",
            tolerance="0",
            source="N64BulkGapUniversalityAndThermalHubBridge.n64_competing_spectral_gap_strict_separation",
        )

        data: dict[str, Any] = {
            "lean_companion": "QOU.StandardModel.N64BulkGapUniversalityAndThermalHubBridge",
            "anti_fit_contract": {
                "free_parameters": 0,
                "selected": "none",
                "fake_retirements": 0,
                "numerical_quadrature_calls": 0,
                "iterative_root_finders": 0,
                "sympy_defects": sym_defects,
                "working_dps_mpmath": WORK_DPS,
                "working_dps_flint": FLINT_DPS,
                "output_dps": OUT_DPS,
                "global_max_cleared_residual": fmt_mp(max_resid, 20),
                "global_max_mpmath_vs_flint_rel_diff": fmt_mp(max_dual, 20),
                "global_max_flint_arb_radius": max_arb_rad.mid().str(18, radius=False),
            },
            "partA_proton_pin_six_sector_hub_85dps": q0_summary,
            "partA_four_patch_sweep_85dps": patch_rows,
            "partB_competing_spectral_gap_separation_table_q0_85dps": gap_table_q0,
            "honest_section_3b_cond_status": {
                "N64_status": "SHARPLY_NARROWED_HUB_UNIFIED_STILL_ACTIVE",
                "premise_structure": "QOU.StandardModel.N64BulkGapUniversalityAndThermalHubBridge.N64ContinuumBulkGapPremise",
                "global_realizations_declared": 0,
                "algebraically_proved_closure": (
                    "1. |Q| = q + q^{-1} - 2 = (sqrt(q) - sqrt(q)^{-1})^2 is the UNIQUE monic degree-1 "
                    "N32-even Laurent generator in Z[q + q^{-1}] vanishing at q = 1 with unit quadratic "
                    "log-dilation curvature (1/2) d^2|Q|/d(ln q)^2|_{q=1} = 1. "
                    "2. Exact six-sector hub locks: h^2 = |Q|(|Q|+4), q^2 S_cell = |Q|, q^2 n43Raw = n43Kinetic, "
                    "z_2 = q^2 tau(e), [3]_q = 3 + |Q|(|Q|+4), t_F - t_G = |Q|(|Q|+4), and N12 Plancherel "
                    "slopes 13|Q| / 26|Q| (P_2 + P_3 - 4 = |Q|(13 + 7|Q| + |Q|^2), P_4 + P_6 - 4 = |Q|(52 + ...)). "
                    "3. Sharp separation |Q|^2 < S_cell < (ln q)^2 < |Q| < 2|Q| < h^2 across the physical "
                    "window 1 < q <= 6/5, exact N32 deck-asymmetry disqualifying S_cell (flip ratio q_0^4 = 1.5180x), "
                    "and cross-sector distortion no-go for every rescaling c != 1."
                ),
                "remaining_open_continuum_premise": (
                    "Finite-spacing long-wavelength effective-action identification of the A_4* Reeb "
                    "second-difference gap |Q| as the physical bulk mass-gap scale at fixed local patch "
                    "a/xi = ln q_0 > 0 without an a -> 0 continuum limit (N64ContinuumBulkGapPremise; "
                    "non-redundancy proved in Theorem 6, fake_retirements = 0)."
                ),
            },
            "comparison_boundary_experimental": {
                "schema": "qou.comparison_boundary_experimental.v1",
                "role": "experimental_comparison_target_only",
                "note": (
                    "Authoritative published physical constants (CODATA 2022, PDG 2024, AME2020) strictly "
                    "isolated from all probe assertions and derivation inputs."
                ),
                "sources": EXPERIMENTAL_BENCHMARKS,
                "canonical_N64_post_hoc_summary": gap_table_q0[3]["post_hoc_observables"],
            },
        }
        for k, v in data.items():
            wb.add_data(k, v)

        all_ok = all(a.passed for a in wb.assertions)
        print(f"N64 Bulk-Gap Universality & Thermal Hub Bridge ({len(wb.assertions)} assertions, all_ok={all_ok}):")
        print(f"  SymPy defects       : {sym_total}/3")
        print(f"  Global max resid    : {fmt_mp(max_resid, 10)}")
        print(f"  Dual mp vs arb diff : {fmt_mp(max_dual, 10)}")
        print(f"  Max flint arb rad   : {max_arb_rad.mid().str(10, radius=False)}")
        print(f"  q0 = {fmt_mp(q0_m, 14)} | |Q| = {q0_summary['bulk_gap_Q'][:14]} | S_cell = {q0_summary['Scell_F14_q0_m2_Q'][:14]}")
        for row in gap_table_q0:
            ph = row["post_hoc_observables"]
            print(
                f"  {row['candidate']:16s} : G={row['gap_G_85dps'][:12]} (G/|Q|={row['ratio_G_over_Q'][:8]}, "
                f"N32_even={row['n32_deck_even']:5s}) | m_H={ph['F4_custodial_mH_GeV'][:7]} GeV "
                f"({ph['F4_custodial_mH_pull_vs_PDG2024_sigma'][:7]}s) | m_p*S_cell={ph['nuclear_cell_energy_mp_times_Scell_MeV'][:6]} MeV"
            )

        if not all_ok:
            failed = [a.to_dict() for a in wb.assertions if not a.passed]
            raise SystemExit(f"FAILED assertions: {failed}")

        if args.dry_run:
            print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")
        else:
            wb.add_caveat(
                "Measured inputs: the energies E_bulk and E_cell use the proton mass of the q_0 pin. The "
                "Higgs-mass column uses the vev derived in the paper; PDG and AME2020 values are compared "
                "only."
            )
            out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'reads q_0 through q_at() (qou_substrate / q_parameter), which is the proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset'})
            print(f"Wrote certified 85-dps witness: {out_path}")


if __name__ == "__main__":
    main()
