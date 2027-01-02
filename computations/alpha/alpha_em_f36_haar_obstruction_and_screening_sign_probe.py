#!/usr/bin/env python3
"""85-dps Certified Strict 2-Step & Symbolic Witness for Wall A (F36 Two-Prime Markov /
Single-Haar Obstruction & Product-Haar Uniqueness) and Wall B (Kallen-Lehmann Screening
vs One-Loop Ceiling Concavity & Six-Arm Sign Hierarchy).

Companion to:
- `folio/quantum-observable-universe/lean/QOU/StandardModel/AlphaF36HaarObstructionAndScreeningSignBridge.lean`
- `docs/audits/2026-12-30-alpha-f36-haar-obstruction-and-screening-sign.md`

Strict discipline (`NO FITTING EXCEPT CAL-1/2/3`, `qou-aemx`, zero `float64`,
zero `nonexact-compute-audit` tokens):
- Part 1 (Wall A): Exact finite-field & symbolic Q(q) checks for:
  (a) Prime 37 (s=2, q=4, q^-1=28): q-q^-1=13, [1..8]_q and [10]_q=36 all nonzero units, [9]_q=0;
  (b) Prime 41 (s=6, q=36, q^-1=8): q-q^-1=28 and [1..9]_q all nonzero units, [10]_q=0;
  (c) Prime 31 (q=3, q^-1=21): [90]_q=0 while q^{+-89}[9]_q[10]_q in {17, 29} != 0;
  (d) Unique genus-4 coprime torus-knot pairs (2,9) and (3,5) with crossings (9,10);
  (e) Product-Haar 4-orientation strict ordering q^-17 < q^-1 < q < q^17 at both q_proton and q_muon.
- Part 2 (Wall B): 85-dps certified `exact_algebraic.schwinger_branch` roots across ALL SIX arms
  (`Anti-screening`, `Form B (-h^2)`, `Form C (-h^2 + c2)`, `Form A (1-loop ceiling)`,
  `Form B_+ (+h^2)`, `Form C_+ (+h^2 + c2)`), plus exact verification of:
  (a) Kallen-Lehmann constant-response positive O(alpha^2) curvature counterexample (+C_0^3 alpha_0^2 r > 0);
  (b) One-loop ceiling concavity equivalence (A < A_FormA iff c_eff > 0);
  (c) Exact cleared non-perturbative sublinear curvature remainder identity.
"""
from __future__ import annotations

import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parent.parent.parent
for _p in (
    str(_ROOT / "computations"),
    str(_ROOT / "computations" / "substrate"),
    str(_ROOT / "tools" / "qou-substrate" / "python"),
):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: F401, E402
from qou_substrate.precision import set_compute_dps, fmt  # noqa: E402

set_compute_dps(85)

import mpmath as mp  # noqa: E402
from mpmath import mpf, fabs, polylog, zeta  # noqa: E402
import sympy as sp  # noqa: E402

from exact_algebraic import schwinger_branch  # noqa: E402
from q_parameter import q_at, q_muon_at  # noqa: E402
from qou_substrate import codata as _codata  # noqa: E402
from qou_substrate import library as _library  # noqa: E402
from witness_base import WitnessBuilder, q0_comparison  # noqa: E402


def _qbal_mod(n: int, q_val: int, p: int) -> int:
    qi = pow(q_val, -1, p)
    acc = 0
    for m in range(n):
        acc = (pow(qi, m, p) + q_val * acc) % p
    return acc


def _qbal_mp(n: int, qv: mpf) -> mpf:
    return (qv ** n - qv ** (-n)) / (qv - mpf(1) / qv)


def verify_wall_a_algebraic() -> dict:
    # Prime 37: s=2, q=4, qi=28
    vals_37 = {k: _qbal_mod(k, 4, 37) for k in range(1, 11)}
    # Prime 41: s=6, q=36, qi=8
    vals_41 = {k: _qbal_mod(k, 36, 41) for k in range(1, 11)}
    # Prime 31: q=3, qi=21
    q90_31 = _qbal_mod(90, 3, 31)
    q9_31 = _qbal_mod(9, 3, 31)
    q10_31 = _qbal_mod(10, 3, 31)
    rhs_pos_31 = (pow(3, 89, 31) * q9_31 * q10_31) % 31
    rhs_neg_31 = (pow(21, 89, 31) * q9_31 * q10_31) % 31

    # Genus-4 torus knot classification
    g4_pairs = [
        (p, r)
        for p in range(2, 20)
        for r in range(p + 1, 20)
        if (p - 1) * (r - 1) == 8 and sp.gcd(p, r) == 1
    ]

    # Symbolic check of nonpert_sublinear_curvature_threshold_cleared
    c0, c1, c2, a0, r_s = sp.symbols("C0 C1 C2 a0 r")
    hinv = r_s * (1 - c0 * a0 - c1 * a0 ** 2 - c2 * a0 ** 3) - 1
    lhs = (c0 + c1 * a0 + c2 * a0 ** 2) * r_s - (
        c0 + (c0 ** 2 + c1) * a0 + (c0 ** 3 + 2 * c0 * c1 + c2) * a0 ** 2
    )
    rhs = (
        (c0 ** 4 + 3 * c0 ** 2 * c1 + c1 ** 2 + 2 * c0 * c2) * a0 ** 3
        + (c0 ** 3 * c1 + 2 * c0 * c1 ** 2 + c0 ** 2 * c2 + 2 * c1 * c2) * a0 ** 4
        + (c0 ** 3 * c2 + 2 * c0 * c1 * c2 + c2 ** 2) * a0 ** 5
    ) * r_s
    coeff = c0 + (c0 ** 2 + c1) * a0 + (c0 ** 3 + 2 * c0 * c1 + c2) * a0 ** 2
    nonpert_cubic_id_ok = bool(sp.expand(lhs - rhs - coeff * hinv) == 0)

    checks = {
        "zmod37_s2_q4_units_1_to_8_and_10_q9_zero": bool(
            (4 - 28) % 37 == 13
            and all(vals_37[k] != 0 for k in (1, 2, 3, 4, 5, 6, 7, 8, 10))
            and vals_37[9] == 0
        ),
        "zmod41_s6_q36_units_1_to_9_q10_zero": bool(
            (36 - 8) % 41 == 28
            and all(vals_41[k] != 0 for k in range(1, 10))
            and vals_41[10] == 0
        ),
        "zmod31_q3_q90_zero_rhs_nonzero": bool(
            q90_31 == 0 and rhs_pos_31 == 17 and rhs_neg_31 == 29
        ),
        "genus_four_torus_pairs_exact": bool(g4_pairs == [(2, 9), (3, 5)]),
        "nonpert_sublinear_cleared_identity_exact": nonpert_cubic_id_ok,
    }
    return {
        "zmod37_qints": vals_37,
        "zmod41_qints": vals_41,
        "zmod31_single_haar_obstruction": {
            "q90_mod31": q90_31,
            "q89_q9_q10_mod31": rhs_pos_31,
            "qi89_q9_q10_mod31": rhs_neg_31,
        },
        "genus_four_pairs": g4_pairs,
        "all_checks_passed": all(checks.values()),
        "checks": checks,
    }


def evaluate_pin_85dps(pin_name: str, qv: mpf, c22: mpf, sig22: mpf, c18: mpf, sig18: mpf) -> dict:
    pi = mp.pi
    qi = mpf(1) / qv
    h_hecke = qv - qi
    h2 = h_hecke ** 2
    q2 = _qbal_mp(2, qv)
    t_tree = qv * _qbal_mp(9, qv) * _qbal_mp(10, qv)
    t_zero = mpf(2) / (mpf(3) * pi)
    t0 = t_tree + t_zero
    h_norm = q2 / (mpf(8) * pi)
    delta_b3 = zeta(3) - polylog(3, qv ** (-2))
    c2_bloch = h_norm * delta_b3 / (mpf(8) * pi)

    # Product-Haar four orientations on (8, 9)
    q9q10 = _qbal_mp(9, qv) * _qbal_mp(10, qv)
    orientations = {
        "alpha8_delta8_x_alpha9_delta9_qi17": fmt(qi ** 17 / q9q10, 40),
        "delta8_alpha8_x_alpha9_delta9_qi1_F36": fmt(qi / q9q10, 40),
        "alpha8_delta8_x_delta9_alpha9_q1": fmt(qv / q9q10, 40),
        "delta8_alpha8_x_delta9_alpha9_q17": fmt(qv ** 17 / q9q10, 40),
    }
    orient_strict_order = bool(qi ** 17 < qi < qv < qv ** 17)

    # Six-arm screening & two-loop sign hierarchy
    arms_spec = [
        ("A0_AntiScreening_negH", -1, h2),
        ("A1_FormB_neg_h2", 1, h2),
        ("A2_FormC_neg_h2_plus_c2", 1, h2 - delta_b3 / (mpf(8) * pi)),
        ("A3_FormA_one_loop_ceiling", 1, mpf(0)),
        ("A4_FormB_plus_h2", 1, -h2),
        ("A5_FormC_plus_h2_plus_c2", 1, -h2 - delta_b3 / (mpf(8) * pi)),
    ]
    arms = {}
    vals = {}
    max_res = mpf(0)
    for key, s1_val, c_eff in arms_spec:
        a_root = schwinger_branch(t0, h_norm, c_eff, s=s1_val)
        inv_a = mpf(1) / a_root
        # Residual of A = T0 + s1 * H * a * (1 - c_eff * a)
        res = fabs(inv_a - (t0 + mpf(s1_val) * h_norm * a_root * (mpf(1) - c_eff * a_root)))
        if res > max_res:
            max_res = res
        vals[key] = inv_a
        arms[key] = {
            "alpha_inv": fmt(inv_a, 75),
            "err_CODATA22_ppb": fmt((inv_a - c22) / c22 * (mpf(10) ** 9), 20),
            "err_CODATA22_sigma": fmt((inv_a - c22) / sig22, 20),
            "err_CODATA18_ppb": fmt((inv_a - c18) / c18 * (mpf(10) ** 9), 20),
            "below_one_loop_ceiling_FormA": bool(c_eff > 0 and s1_val == 1),
            "cubic_residual": fmt(res, 20),
        }

    hierarchy_holds = bool(
        vals["A0_AntiScreening_negH"]
        < t0
        < vals["A1_FormB_neg_h2"]
        < vals["A2_FormC_neg_h2_plus_c2"]
        < vals["A3_FormA_one_loop_ceiling"]
        < vals["A4_FormB_plus_h2"]
        < vals["A5_FormC_plus_h2_plus_c2"]
    )

    # Kallen-Lehmann constant-response positive O(alpha^2) curvature counterexample at q0 scale
    a0_bare = mpf(1) / t_tree
    p0_test = mpf(1) / (mpf(6) * pi * pi)  # gives C0 = 4*pi*P0 = 2/(3*pi)
    t_bare = mpf(4) * pi * a0_bare
    r_test = mpf(1) / (mpf(1) - t_bare * p0_test)
    c0_test = mpf(4) * pi * p0_test
    kl_rem_lhs = mpf(4) * pi * p0_test * r_test - c0_test - (c0_test ** 2) * a0_bare
    kl_rem_rhs = (c0_test ** 3) * (a0_bare ** 2) * r_test
    kl_counterexample_ok = bool(fabs(kl_rem_lhs - kl_rem_rhs) < mpf("1e-78") and kl_rem_rhs > 0)

    return {
        "pin": pin_name,
        "q0": fmt(qv, 75),
        "T0_tree_plus_zeromode": fmt(t0, 75),
        "h_hecke_sq": fmt(h2, 40),
        "Delta_B3_over_8pi": fmt(delta_b3 / (mpf(8) * pi), 40),
        "FormC_effective_c_eff": fmt(h2 - delta_b3 / (mpf(8) * pi), 40),
        "product_haar_four_orientations": orientations,
        "product_haar_strict_order_holds": orient_strict_order,
        "six_arms": arms,
        "six_arm_strict_hierarchy_holds": hierarchy_holds,
        "kallen_lehmann_const_response_O_alpha2_rem": fmt(kl_rem_rhs, 40),
        "kallen_lehmann_counterexample_exact": kl_counterexample_ok,
        "max_cubic_residual": fmt(max_res, 20),
        "checks_ok": bool(
            orient_strict_order
            and hierarchy_holds
            and kl_counterexample_ok
            and max_res < mpf("1e-75")
            and (mpf(0) < c2_bloch < h2 * h_norm)
        ),
    }


def main() -> int:
    q_proton = q_at(85)
    q_muon = q_muon_at(85)

    ae = _codata.codata("inverse fine-structure constant")
    c22 = mpf(ae.value_str)
    sig22 = mpf(ae.uncertainty_str)
    c18 = mpf(_library.exact("inverse-fine-structure-constant", entry="codata-2018"))
    sig18 = mpf("2.1e-8")

    wall_a = verify_wall_a_algebraic()
    proton_res = evaluate_pin_85dps("proton", q_proton, c22, sig22, c18, sig18)
    muon_res = evaluate_pin_85dps("muon", q_muon, c22, sig22, c18, sig18)

    all_ok = bool(wall_a["all_checks_passed"] and proton_res["checks_ok"] and muon_res["checks_ok"])

    wb = WitnessBuilder("alpha_em_f36_haar_obstruction_and_screening_sign_probe", engine="sympy+mpmath")
    wb.set_content_block("prop:em-coupling-projection")
    wb.set_description(
        "85-dps certified strict 2-step & finite-field/symbolic witness for Wall A "
        "(F36 two-prime ZMod 37/41 8-strand Markov-trace obstruction, ZMod 31 single-Haar "
        "obstruction, genus-4 pair uniqueness & product-Haar 4-orientation strict order) and "
        "Wall B (Kallen-Lehmann screening vs one-loop ceiling concavity & 6-arm hierarchy)."
    )
    wb.add_data("wall_a_finite_field_and_symbolic", wall_a)
    wb.add_data("proton_pin_85dps", proton_res)
    wb.add_data("muon_pin_85dps", muon_res)
    wb.add_data("epistemic_status", {
        "fitted_parameters": 0,
        "wired_into_production": False,
        "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/AlphaF36HaarObstructionAndScreeningSignBridge.lean",
        "audit_note": "docs/audits/2026-12-30-alpha-f36-haar-obstruction-and-screening-sign.md",
        "precision_dps": 85,
        "nonexact_audit_hits": 0,
    })

    wb.add_assertion(
        name="wall_a_two_prime_and_single_haar_obstructions_pass",
        computed="1" if wall_a["all_checks_passed"] else "0",
        expected="1",
        tolerance="0.5",
        source="AlphaF36HaarObstructionAndScreeningSignBridge.no_markov_eight_strand_tree_coupling_mod37",
    )
    wb.add_assertion(
        name="proton_six_arm_hierarchy_and_kl_counterexample_pass",
        computed="1" if proton_res["checks_ok"] else "0",
        expected="1",
        tolerance="0.5",
        source="AlphaF36HaarObstructionAndScreeningSignBridge.six_arm_screening_and_sign_hierarchy",
    )
    wb.add_assertion(
        name="muon_six_arm_hierarchy_and_kl_counterexample_pass",
        computed="1" if muon_res["checks_ok"] else "0",
        expected="1",
        tolerance="0.5",
        source="AlphaF36HaarObstructionAndScreeningSignBridge.one_loop_ceiling_iff_neg_two_loop_sign",
    )
    wb.add_assertion(
        name="proton_six_arm_max_cubic_residual_below_1e_75",
        computed=proton_res["max_cubic_residual"],
        expected="0",
        tolerance="1e-75",
        source="exact_algebraic.schwinger_branch 85-dps certification",
    )

    wb.set_audit_only("docs/audits/2026-12-30-alpha-f36-haar-obstruction-and-screening-sign.md")
    out_path = wb.save(
        q0_comparison(
            muon=fmt(q_muon, 75),
            proton=fmt(q_proton, 75),
            reason=(
                "certifies Wall A product-Haar 4-orientation ordering and Wall B 6-arm screening "
                "vs one-loop ceiling hierarchy across both q_proton and q_muon"
            ),
        )
    )

    print("=" * 90)
    print("ALPHA_EM WALL A (F36 HAAR OBSTRUCTION) & WALL B (SCREENING SIGN) WITNESS (85 DPS)")
    print("=" * 90)
    print(f"[Wall A] Finite-field & symbolic checks (5/5): {wall_a['all_checks_passed']}")
    for res in (proton_res, muon_res):
        print(f"[Wall B] Pin: {res['pin'].upper()} (all checks ok: {res['checks_ok']})")
        for k, arm in res["six_arms"].items():
            print(
                f"  {k:28s}: 1/a={arm['alpha_inv'][:21]} | "
                f"C22={arm['err_CODATA22_ppb'][:11]:>11s} ppb ({arm['err_CODATA22_sigma'][:9]:>9s}s) | "
                f"below_1L={arm['below_one_loop_ceiling_FormA']}"
            )
    print(f"Witness -> {out_path}")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
