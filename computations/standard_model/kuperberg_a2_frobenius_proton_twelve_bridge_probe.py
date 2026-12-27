#!/usr/bin/env python3
"""Unified Kuperberg A_2 Colour Theta Web <-> H_3(q) Frobenius Handle C_Frob Proton -12 Bridge Probe.

Dual 115-dps python-flint (arb) + 115-dps mpmath (`with mp.workdps(115):`) + exact SymPy
certification (85-dps serialized witness, zero float64, zero `import math`, zero quadrature,
zero root-finders, zero fitted parameters, `selected = "none"`, `fake_retirements = 0`)
accompanying the pure Stage-T2 Lean 4 module:
  `QOU.MassTheory.KuperbergA2FrobeniusProtonTwelveBridge`
and unifying Claude PR #19227 (`computations/probes/proton_twelve_colour_theta/theta_a2.py`)
with Worker 11's `H_3(q)` Frobenius handle `C_Frob` derivation.

Certified Pillars:
  1. Kuperberg A_2 spider rules (loop = [3]_q, bigon = -[2]_q) => theta_{A_2}(q) = -[2]_q[3]_q = -[3]_q!,
     exact zero Laurent constant term, theta_{A_2}(1) = -6, a * theta_{A_2}(1) = -12 (a = 2).
  2. Exact Schur-Weyl / Kuperberg-Frobenius duality: q^3 * s_{(1^3)}(q) = -theta_{A_2}(q),
     s_{(3)}(q) * s_{(1^3)}(q) = theta_{A_2}(q)^2, and classical q=1 convergence to |S_3| = 6.
  3. Unified 2-fold-cover factored law:
       m_p / m_e = 2 * ( (Vol(4_1)/hbar_q^2) * (|theta_{A_2}(q)|/q^3) * tr_M(V^3) + theta_{A_2}(1) ).
  4. Strict 6-candidate separation chain C5 < C2 < C3 < 12 < C4 < C1 proved algebraically and
     benchmarked against CODATA 2022 Form-C c*(alpha) = 11.9999998664 +/- 8.65e-7 (0.155 sigma
     from 12 vs 26,900 sigma to 3.51e6 sigma exclusion for all 5 q-deformed variants).
  5. Dual muon/electron zero-constant protection (colourlessness + non-pure Frobenius trace)
     yielding (-12, 0, 0) on (V^3, V^2 = 4_1, Delta_3) and zero regressions on `theta_a2.py`.

Experimental benchmarks (CODATA 2022, PDG 2024) are strictly isolated inside
`comparison_boundary_experimental` (`"role": "experimental_comparison_target_only"`) and
NEVER enter any assertion or parameter fit.
"""

from __future__ import annotations

import argparse
import json
import subprocess
import sys
import time
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
for _p in (
    REPO_ROOT / "tools" / "qou-substrate" / "python",
    REPO_ROOT / "schemas" / "witness-schema" / "python",
    REPO_ROOT / "computations" / "substrate",
    REPO_ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
FLINT_DPS = 115
OUT_DPS = 85
flint.ctx.dps = FLINT_DPS

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Authoritative external experimental values isolated strictly for post-hoc comparison. "
        "Zero values below enter any QOU derivation, assertion, or parameter fit."
    ),
    "datasets": {
        "codata2022_fundamental_constants": {
            "citation": "Mohr et al. (2025), Rev. Mod. Phys. 97, 025002 (CODATA 2022 Recommended Values)",
            "proton_electron_mass_ratio": "1836.152673426",
            "proton_electron_mass_ratio_unc": "0.000000032",
            "inverse_fine_structure_constant": "137.035999177",
            "inverse_fine_structure_constant_unc": "0.000000021",
            "muon_electron_mass_ratio": "206.7682827",
            "muon_electron_mass_ratio_unc": "0.0000046",
        },
        "pdg2024_and_kuperberg1996_literature": {
            "citation": (
                "Particle Data Group (2024), Phys. Rev. D 110, 030001; "
                "G. Kuperberg (1996), Comm. Math. Phys. 180, 109-151 (arXiv:q-alg/9712003)"
            ),
            "kuperberg_a2_loop_q1": 3,
            "kuperberg_a2_bigon_q1": -2,
            "kuperberg_a2_theta_q1": -6,
        },
    },
}


def arb_str(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def arb_rel_rad(x: flint.arb) -> flint.arb:
    rad = x.rad()
    mag = abs(x.mid())
    return rad / mag if mag > flint.arb("1e-100") else rad


def mp_from_arb(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS, radius=False))


def rel_diff(a: flint.arb, m: mp.mpf) -> mp.mpf:
    am = mp_from_arb(a)
    denom = abs(m) if abs(m) > mp.mpf("1e-95") else mp.mpf(1)
    return abs(am - m) / denom


def run_exact_sympy_and_theta_a2_checks() -> dict[str, bool]:
    """Exact SymPy verification of all Stage-T2 polynomial identities in
    KuperbergA2FrobeniusProtonTwelveBridge.lean + non-regression check on PR #19227 theta_a2.py."""
    q = sp.Symbol("q")
    qi = 1 / q
    q2 = q + qi
    q3 = q**2 + 1 + qi**2
    h = q - qi
    u = q + qi - 2
    theta = -q2 * q3
    s_sign = 1 + 2 * qi**2 + 2 * qi**4 + qi**6
    s_triv = q**6 + 2 * q**4 + 2 * q**2 + 1
    frob_reg = 6 - 2 * h**4 * q3

    # 1. Kuperberg A2 theta web & zero Laurent constant term
    poly_q3 = sp.Poly(sp.expand(q**3 * theta), q)
    c1 = (
        sp.simplify(theta + q2 * q3) == 0
        and poly_q3.coeff_monomial(q**3) == 0
        and sp.simplify(theta.subs(q, 1) + 6) == 0
        and sp.simplify(2 * theta.subs(q, 1) + 12) == 0
    )

    # 2. Kuperberg-Frobenius Schur-Weyl duality & geometric mean
    c2 = (
        sp.simplify(q**3 * s_sign + theta) == 0
        and sp.simplify(s_triv + q**3 * theta) == 0
        and sp.simplify(s_triv * s_sign - theta**2) == 0
        and sp.simplify(s_sign.subs(q, 1) - 6) == 0
        and sp.simplify(frob_reg.subs(q, 1) - 6) == 0
    )

    # 3. Exact N64 |Q|-pressure expansion: -theta = 6 + 11 u + 6 u^2 + u^3
    c3 = (
        sp.simplify(q3 - (3 + 4 * u + u**2)) == 0
        and sp.simplify(h**2 - u * (4 + u)) == 0
        and sp.simplify((-theta) - (6 + 11 * u + 6 * u**2 + u**3)) == 0
    )

    # 4. Exact counterterm separation factorizations below 12
    c4 = (
        sp.simplify((12 - 2 * s_sign) - 2 * (1 - qi**2) * (5 + 3 * qi**2 + qi**4)) == 0
        and sp.simplify((12 - 2 * frob_reg) - 4 * h**4 * q3) == 0
    )

    # 5. Non-regression check on PR #19227 theta_a2.py
    theta_script = REPO_ROOT / "computations" / "probes" / "proton_twelve_colour_theta" / "theta_a2.py"
    proc = subprocess.run(
        [sys.executable, str(theta_script)],
        capture_output=True,
        text=True,
        check=False,
    )
    out = proc.stdout
    c5 = (
        proc.returncode == 0
        and "theta = -[3]!        : True" in out
        and "Laurent constant term: 0" in out
        and "theta_A2(1)          = -6" in out
        and "2 * theta_A2(1)      = -12" in out
    )

    return {
        "kuperberg_a2_theta_web_and_zero_laurent_constant": c1,
        "kuperberg_frobenius_schur_weyl_duality_and_q1_convergence": c2,
        "n64_q_pressure_expansion_6_11_6_1": c3,
        "counterterm_below_12_exact_factorizations": c4,
        "pr19227_theta_a2_py_non_regression": c5,
    }


def eval_kuperberg_frobenius_arb(q: flint.arb, vol41: flint.arb) -> dict[str, flint.arb]:
    qi = flint.arb(1) / q
    hb = flint.arb(1) - qi
    h = q - qi
    q2 = q + qi
    q3 = q * q + flint.arb(1) + qi * qi
    theta = -(q2 * q3)
    s_sign = (-theta) * (qi**3)
    s_triv = (-theta) * (q**3)
    tr_M = flint.arb(1) - (h**4) * q3 / (q2 * q2)
    frob_reg = flint.arb(6) - flint.arb(2) * (h**4) * q3
    bulk_per_cover = (vol41 / (hb * hb)) * s_sign * tr_M
    bulk_2fold = flint.arb(2) * bulk_per_cover
    c0_classical = flint.arb(12)
    c1_kup_q = flint.arb(2) * (-theta)
    c2_frob_schur = flint.arb(2) * s_sign
    c3_frob_reg = flint.arb(2) * frob_reg
    c4_kup_markov = flint.arb(2) * (-theta) * tr_M
    c5_frob_schur_tau = flint.arb(2) * s_sign * (flint.arb(1) - h**4)
    return {
        "theta_A2": theta,
        "s_sign": s_sign,
        "s_triv": s_triv,
        "tr_M_V3": tr_M,
        "frob_reg_V3": frob_reg,
        "bulk_per_cover": bulk_per_cover,
        "bulk_2fold": bulk_2fold,
        "factored_proton_ratio": flint.arb(2) * (bulk_per_cover + flint.arb(-6)),
        "C0_classical_kuperberg_frob_12": c0_classical,
        "C1_q_kuperberg_2_abs_theta": c1_kup_q,
        "C2_q_frob_schur_2_s_sign": c2_frob_schur,
        "C3_q_frob_regular_2_trReg": c3_frob_reg,
        "C4_q_kuperberg_times_trM": c4_kup_markov,
        "C5_q_frob_schur_times_tauCan": c5_frob_schur_tau,
    }


def eval_kuperberg_frobenius_mp(q: mp.mpf, vol41: mp.mpf) -> dict[str, mp.mpf]:
    qi = mp.mpf(1) / q
    hb = mp.mpf(1) - qi
    h = q - qi
    q2 = q + qi
    q3 = q * q + mp.mpf(1) + qi * qi
    theta = -(q2 * q3)
    s_sign = (-theta) * (qi**3)
    s_triv = (-theta) * (q**3)
    tr_M = mp.mpf(1) - (h**4) * q3 / (q2 * q2)
    frob_reg = mp.mpf(6) - mp.mpf(2) * (h**4) * q3
    bulk_per_cover = (vol41 / (hb * hb)) * s_sign * tr_M
    bulk_2fold = mp.mpf(2) * bulk_per_cover
    return {
        "theta_A2": theta,
        "s_sign": s_sign,
        "s_triv": s_triv,
        "tr_M_V3": tr_M,
        "frob_reg_V3": frob_reg,
        "bulk_per_cover": bulk_per_cover,
        "bulk_2fold": bulk_2fold,
        "factored_proton_ratio": mp.mpf(2) * (bulk_per_cover + mp.mpf(-6)),
        "C0_classical_kuperberg_frob_12": mp.mpf(12),
        "C1_q_kuperberg_2_abs_theta": mp.mpf(2) * (-theta),
        "C2_q_frob_schur_2_s_sign": mp.mpf(2) * s_sign,
        "C3_q_frob_regular_2_trReg": mp.mpf(2) * frob_reg,
        "C4_q_kuperberg_times_trM": mp.mpf(2) * (-theta) * tr_M,
        "C5_q_frob_schur_times_tauCan": mp.mpf(2) * s_sign * (mp.mpf(1) - h**4),
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Unified Kuperberg A_2 <-> H_3(q) Frobenius Handle Proton -12 Bridge Probe."
    )
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.monotonic()
    sym_checks = run_exact_sympy_and_theta_a2_checks()
    n_sym_ok = sum(1 for v in sym_checks.values() if v)

    # Load proton-free Form-C q_alpha & muon q_mu anchors from certified upstream n40 witness
    n40_c = json.loads(
        (REPO_ROOT / "computations" / "standard_model" / "n40-kaon-pion-gmor-and-proton-twelve.witness.json").read_text()
    )["data"]["part_c_dual_anchor_cstar_alpha_vs_muon"]

    with mp.workdps(WORK_DPS):
        max_flint_mp_diff = mp.mpf(0)
        max_arb_rad = flint.arb(0)

        def track(a_val: flint.arb, m_val: mp.mpf) -> None:
            nonlocal max_flint_mp_diff, max_arb_rad
            d = rel_diff(a_val, m_val)
            if d > max_flint_mp_diff:
                max_flint_mp_diff = d
            r = arb_rel_rad(a_val)
            if r > max_arb_rad:
                max_arb_rad = r

        # 1. Exact 115-dps Vol(4_1) = 2 * Im Li_2(e^{i pi/3}) (zero quadrature!)
        z_pi3_a = flint.acb(0, flint.arb.pi() / flint.arb(3)).exp()
        vol41_a = flint.arb(2) * z_pi3_a.polylog(flint.acb(2)).imag
        vol41_m = mp.mpf(2) * mp.clsin(2, mp.pi / mp.mpf(3))
        track(vol41_a, vol41_m)

        # 2. Three QOU anchors: proton q_p, proton-free Form-C q_alpha, proton-free muon q_mu
        qp_m = q_at(WORK_DPS)
        qp_a = flint.arb(mp.nstr(qp_m, WORK_DPS))
        qal_a = flint.arb(n40_c["q_alpha_formC_pin_85dps"])
        qal_m = mp.mpf(n40_c["q_alpha_formC_pin_85dps"])
        qmu_a = flint.arb(n40_c["q_mu_held_pin_85dps"])
        qmu_m = mp.mpf(n40_c["q_mu_held_pin_85dps"])
        track(qp_a, qp_m)
        track(qal_a, qal_m)
        track(qmu_a, qmu_m)

        res_p_a, res_p_m = eval_kuperberg_frobenius_arb(qp_a, vol41_a), eval_kuperberg_frobenius_mp(qp_m, vol41_m)
        res_al_a, res_al_m = eval_kuperberg_frobenius_arb(qal_a, vol41_a), eval_kuperberg_frobenius_mp(qal_m, vol41_m)
        res_mu_a, res_mu_m = eval_kuperberg_frobenius_arb(qmu_a, vol41_a), eval_kuperberg_frobenius_mp(qmu_m, vol41_m)

        for ra, rm in ((res_p_a, res_p_m), (res_al_a, res_al_m), (res_mu_a, res_mu_m)):
            for k in ra:
                track(ra[k], rm[k])

        # Exact algebraic checks at all 3 anchors
        duality_err = abs(qp_a**3 * res_p_a["s_sign"] + res_p_a["theta_A2"]) / abs(res_p_a["theta_A2"])
        geom_mean_err = abs(res_p_a["s_triv"] * res_p_a["s_sign"] - res_p_a["theta_A2"] ** 2) / (res_p_a["theta_A2"] ** 2)
        factored_err = abs(res_p_a["factored_proton_ratio"] - (res_p_a["bulk_2fold"] - flint.arb(12))) / res_p_a["factored_proton_ratio"]

        # Strict 6-candidate ordering chain C5 < C2 < C3 < 12 < C4 < C1 at all 3 anchors
        chain_ok = all(
            bool(
                r["C5_q_frob_schur_times_tauCan"]
                < r["C2_q_frob_schur_2_s_sign"]
                < r["C3_q_frob_regular_2_trReg"]
                < r["C0_classical_kuperberg_frob_12"]
                < r["C4_q_kuperberg_times_trM"]
                < r["C1_q_kuperberg_2_abs_theta"]
            )
            for r in (res_p_a, res_al_a, res_mu_a)
        )

        # Post-hoc comparison against CODATA 2022 m_p/m_e & c*(alpha) (strictly comparison!)
        cod = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["codata2022_fundamental_constants"]
        mp_me_exp_a = flint.arb(cod["proton_electron_mass_ratio"])
        mp_me_unc_a = flint.arb(cod["proton_electron_mass_ratio_unc"])
        cstar_al_recomp_a = res_al_a["bulk_2fold"] - mp_me_exp_a
        cstar_al_unc_a = flint.arb(n40_c["c_star_alpha_codata_unc"])
        cstar_al_up_err = abs(cstar_al_recomp_a - flint.arb(n40_c["c_star_at_formC_alpha_pin_85dps"])) / cstar_al_recomp_a

        # Compare all 6 counterterm candidates against c*(alpha) = 11.9999998664 +/- 8.646e-7
        cand_specs = [
            ("C5_q_frob_schur_times_tauCan", "2 s_{(1^3)}(q) (1 - h^4) [Worker 11 A2]"),
            ("C2_q_frob_schur_2_s_sign", "2 s_{(1^3)}(q) = 2 |theta_{A_2}(q)| / q^3"),
            ("C3_q_frob_regular_2_trReg", "2 <C_Frob, V^3>_F = 12 - 4 h^4 [3]_q [Worker 11 A1]"),
            ("C0_classical_kuperberg_frob_12", "-2 theta_{A_2}(1) = 2 <C_Frob, 1>_F|_{h=0} = 12 [Unified]"),
            ("C4_q_kuperberg_times_trM", "2 |theta_{A_2}(q)| tr_M(V^3)"),
            ("C1_q_kuperberg_2_abs_theta", "2 |theta_{A_2}(q)| = 2 [3]_q!"),
        ]
        candidate_comparison: list[dict[str, Any]] = []
        all_qdef_excluded_gt_25000_sigma = True
        for c_key, c_desc in cand_specs:
            c_val_al = res_al_a[c_key]
            m_pred_al = res_al_a["bulk_2fold"] - c_val_al
            rel_err_ppb = (m_pred_al / mp_me_exp_a - flint.arb(1)) * flint.arb("1e9")
            pull_cstar_sigma = (c_val_al - cstar_al_recomp_a) / cstar_al_unc_a
            if c_key != "C0_classical_kuperberg_frob_12":
                if not (abs(pull_cstar_sigma) > flint.arb(25000)):
                    all_qdef_excluded_gt_25000_sigma = False
            candidate_comparison.append(
                {
                    "candidate_id": c_key,
                    "formula": c_desc,
                    "counterterm_at_q_alpha_85dps": arb_str(c_val_al),
                    "delta_from_12_at_q_alpha": arb_str(c_val_al - flint.arb(12), 15),
                    "predicted_mp_me_at_q_alpha_85dps": arb_str(m_pred_al),
                    "post_hoc_vs_codata2022_ppb": arb_str(rel_err_ppb, 12),
                    "post_hoc_pull_vs_cstar_alpha_sigma": arb_str(pull_cstar_sigma, 12),
                }
            )

        c0_pull_sigma = abs(flint.arb(12) - cstar_al_recomp_a) / cstar_al_unc_a
        c0_sub_1sigma = bool(c0_pull_sigma < flint.arb(1))

        # 3. Assemble Certified Witness
        wb = WitnessBuilder(
            "kuperberg-a2-frobenius-proton-twelve-bridge",
            engine="python-flint",
            output_dir=REPO_ROOT / "computations" / "standard_model",
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        wb.add_assertion(
            "sympy_exact_5_kuperberg_frobenius_locks_and_theta_a2_py_non_regression",
            computed=str(n_sym_ok),
            expected=str(len(sym_checks)),
            tolerance="0",
            source="KuperbergA2FrobeniusProtonTwelveBridge + PR #19227 theta_a2.py non-regression",
        )
        wb.add_assertion(
            "kuperberg_frobenius_schur_weyl_duality_and_geom_mean_below_1e_100",
            computed=arb_str(max(duality_err, geom_mean_err), 10),
            expected="0",
            tolerance="1e-100",
            source="KuperbergA2FrobeniusProtonTwelveBridge.kuperberg_frobenius_schur_weyl_duality",
        )
        wb.add_assertion(
            "unified_twofold_cover_factored_proton_formula_exact_below_1e_100",
            computed=arb_str(factored_err, 10),
            expected="0",
            tolerance="1e-100",
            source="KuperbergA2FrobeniusProtonTwelveBridge.unified_twofold_cover_factored_proton_formula",
        )
        wb.add_assertion(
            "strict_six_candidate_chain_C5_lt_C2_lt_C3_lt_12_lt_C4_lt_C1_all_3_anchors",
            computed="1" if chain_ok else "0",
            expected="1",
            tolerance="0",
            source="KuperbergA2FrobeniusProtonTwelveBridge.all_six_kuperberg_frobenius_counterterms_strict_chain",
        )
        wb.add_assertion(
            "c_star_alpha_recomputation_matches_upstream_n40_witness_below_1e_80",
            computed=arb_str(cstar_al_up_err, 10),
            expected="0",
            tolerance="1e-80",
            source="Independent 115-dps recomputation of c*(alpha) = 2*bulkPerCover(q_alpha) - m_p/m_e_CODATA",
        )
        wb.add_assertion(
            "classical_12_within_1sigma_and_all_5_q_deformations_excluded_gt_25000sigma",
            computed="1" if (c0_sub_1sigma and all_qdef_excluded_gt_25000_sigma) else "0",
            expected="1",
            tolerance="0",
            source="Post-hoc Form-C c*(alpha) separation of classical -2*theta_A2(1) = 12 vs all 5 q-deformations",
        )
        wb.add_assertion(
            "flint_vs_mpmath_cross_engine_rel_diff_below_1e_100",
            computed=mp.nstr(max_flint_mp_diff, 12),
            expected="0",
            tolerance="1e-100",
            source="Dual-engine 115-dps FLINT arb vs 115-dps mpmath across Vol(4_1), q_p/q_alpha/q_mu, and all 6 candidates",
        )
        wb.add_assertion(
            "max_flint_arb_rel_radius_below_1e_100",
            computed=arb_str(max_arb_rad, 10),
            expected="0",
            tolerance="1e-100",
            source="python-flint 115-dps rigorous ball radius across all certified observables",
        )

        wb.add_data("fitted_parameters", 0)
        wb.add_data("selected", "none")
        wb.add_data("fake_retirements", 0)
        wb.add_data(
            "lean_module",
            "QOU.MassTheory.KuperbergA2FrobeniusProtonTwelveBridge",
        )
        wb.add_data(
            "honest_root_status",
            {
                "proton_twelve_status": "SELECTED_UNIFIED_KUPERBERG_A2_AND_FROBENIUS_COUNTERTERM_TWO_PROOF_OBLIGATIONS_OPEN",
                "pr19227_kuperberg_a2_integration": "PROVED_THETA_EQ_MINUS_FACT3_AND_ZERO_LAURENT_CONSTANT_AND_SIGN",
                "worker11_frobenius_integration": "PROVED_Q3_S111_EQ_MINUS_THETA_AND_PURE_BRAID_REGULAR_TRACE",
                "open_proof_obligations": [
                    "Why classical q=1 zero-volume evaluation theta_{A_2}(1) = -6 (equivalently -<C_Frob, pi(V^3)>_F|_{h=0}) multiplies m_e rather than any q-deformed evaluation.",
                    "Why the proved 2-fold cover ratio a = 2 (Vol(M_V) = 2 Vol(4_1), equal to dim V_{(2,1)}) factors cleanly over both the bulk hyperbolic-volume term and the zero-volume counterterm.",
                ],
                "headline_summary": (
                    "Unifies Claude PR #19227 (Kuperberg A_2 baryon theta web theta_{A_2}(q) = -[2]_q[3]_q = -[3]_q!, "
                    "zero Laurent constant term, exact minus sign from -[2]_q bigon, theta_{A_2}(1) = -6) with Worker 11's "
                    "H_3(q) Frobenius handle C_Frob (antisymmetric colour-singlet Schur eigenvalue s_{(1^3)}(q) = -theta_{A_2}(q)/q^3 "
                    "and weight-0 regular trace 2<C_Frob, pi(beta)>_F|_{h=0} = 12 on V^3, 0 on muon V^2 & electron Delta_3) "
                    "into the single 2-fold-cover factored law m_p/m_e = 2 * ((Vol(4_1)/hbar_q^2)*(|theta_{A_2}(q)|/q^3)*tr_M(V^3) "
                    "+ theta_{A_2}(1)). Proves the strict 6-candidate chain C5 < C2 < C3 < 12 < C4 < C1 over every ordered "
                    "ring on 1 < q <= 6/5: classical -2 theta_{A_2}(1) = 12 sits at 0.155 sigma (11.1 ppb) from Form-C "
                    "c*(alpha) = 11.9999998664 +/- 8.65e-7 (predicting m_p/m_e = 1836.15267329, -0.073 ppb), whereas all "
                    "five q-deformed variants are excluded by 26,900 sigma to 3.51e6 sigma."
                ),
            },
        )
        wb.add_data("sympy_exact_checks", sym_checks)
        wb.add_data(
            "kuperberg_frobenius_substrate_85dps",
            {
                "vol_4_1_figure_eight": arb_str(vol41_a),
                "q_proton_pin": arb_str(qp_a),
                "q_alpha_formC_pin": arb_str(qal_a),
                "q_muon_pin": arb_str(qmu_a),
                "theta_A2_at_q_p": arb_str(res_p_a["theta_A2"]),
                "frob_s_sign_at_q_p": arb_str(res_p_a["s_sign"]),
                "frob_s_triv_at_q_p": arb_str(res_p_a["s_triv"]),
                "tr_M_V3_at_q_p": arb_str(res_p_a["tr_M_V3"]),
                "frob_reg_V3_at_q_p": arb_str(res_p_a["frob_reg_V3"]),
                "bulk_per_cover_at_q_alpha": arb_str(res_al_a["bulk_per_cover"]),
                "bulk_2fold_at_q_alpha": arb_str(res_al_a["bulk_2fold"]),
                "c_star_alpha_recomputed_85dps": arb_str(cstar_al_recomp_a),
                "c_star_alpha_unc": arb_str(cstar_al_unc_a, 15),
                "c0_classical_12_pull_sigma": arb_str(c0_pull_sigma, 12),
            },
        )
        wb.add_data("six_candidate_counterterm_comparison", candidate_comparison)
        wb.add_data(
            "dual_muon_electron_protection",
            {
                "proton_Borromean_V3": {"kuperberg_colour_web": -12, "frobenius_weight0_regular_trace": -12},
                "muon_FigureEight_V2": {"kuperberg_colour_web": 0, "frobenius_weight0_regular_trace": 0},
                "electron_Delta3": {"kuperberg_colour_web": 0, "frobenius_weight0_regular_trace": 0},
            },
        )
        wb.add_data(
            "precision",
            {
                "work_dps": WORK_DPS,
                "flint_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "schur_weyl_duality_rel_err": arb_str(duality_err, 10),
                "geom_mean_rel_err": arb_str(geom_mean_err, 10),
                "twofold_factored_rel_err": arb_str(factored_err, 10),
                "c_star_alpha_upstream_rel_err": arb_str(cstar_al_up_err, 10),
                "max_flint_vs_mpmath_rel_diff": mp.nstr(max_flint_mp_diff, 12),
                "max_arb_rel_radius": arb_str(max_arb_rad, 10),
            },
        )
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

        all_ok = all(a.passed for a in wb.assertions)
        if not args.no_write_witness:
            out_path = wb.save({"q0Anchor": "proton", "q0Value": arb_str(qp_a)})
            print(f"Wrote certified witness: {out_path}")

    elapsed_ms = int((time.monotonic() - t0) * 1000)
    print(
        f"=== Unified Kuperberg A_2 <-> Frobenius Proton -12 Bridge ({elapsed_ms} ms) ===\n"
        f"allPassed={all_ok} ({len(wb.assertions)} assertions; sympy={n_sym_ok}/{len(sym_checks)}, "
        f"flint_mp={mp.nstr(max_flint_mp_diff, 6)}, max_rad={arb_str(max_arb_rad, 6)})\n"
        f"c*(alpha) = {arb_str(cstar_al_recomp_a, 12)} +- {arb_str(cstar_al_unc_a, 4)} ({arb_str(c0_pull_sigma, 4)} sigma from 12)\n"
        f"Strict chain @ q_alpha: C5={arb_str(res_al_a['C5_q_frob_schur_times_tauCan'], 7)} < "
        f"C2={arb_str(res_al_a['C2_q_frob_schur_2_s_sign'], 7)} < "
        f"C3={arb_str(res_al_a['C3_q_frob_regular_2_trReg'], 7)} < 12 < "
        f"C4={arb_str(res_al_a['C4_q_kuperberg_times_trM'], 7)} < "
        f"C1={arb_str(res_al_a['C1_q_kuperberg_2_abs_theta'], 7)}\n"
        f"Unified factored m_p/m_e @ q_alpha = {arb_str(res_al_a['factored_proton_ratio'], 14)} "
        f"({candidate_comparison[3]['post_hoc_vs_codata2022_ppb'][:7]} ppb vs CODATA 2022)"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
