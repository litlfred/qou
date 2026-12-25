#!/usr/bin/env python3
"""110/85-dps certified python-flint + SymPy probe for Hard-Root Attack #7 (N18, N26, N5):
Multiplicative-Trace Extensivity (N18), Minimal Non-Split Pure-Braid Ground State (N26),
& Exhaustive S_3 Monotone Frohman-Gelca Spectral Ordering + Koide 49/4 Bound (N5).

Companion Lean 4 module (Stage T2 constructive over [CommRing R] / [IsStrictOrderedRing R],
0 sorry, 0 custom axioms, 0 local-classical, 0 by_contra, 0 Matrix, 0 [Field], 0 R/C/Q):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/N18N26N5TraceExtensivityAndFGOrderingAttack.lean

Strict precision and anti-fit invariants:
  - Working precision: FLINT_DPS = 110 in python-flint `arb` rigorous ball arithmetic;
    `mpmath` is only entered via `with mp.workdps(...)` (zero global dps mutation).
  - Output precision: OUT_DPS = 85 digits.
  - Anchor: proton pin q_0 = q_at(115) (`q0Anchor = "proton"`).
  - Zero float64 entry points, zero `import math`, zero inline float literals.
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`). All empirical
    PDG 2024 charged-lepton masses live strictly in COMPARISON_BOUNDARY.
"""

from __future__ import annotations

import sys
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
from flint import arb  # noqa: E402
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 110
FLINT_DPS = 110
OUT_DPS = 85
Q_PIN_DPS = 115

# Strictly isolated empirical comparison boundary (NEVER enters any model formula)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_m_e_mev": "0.51099895000",
    "pdg2024_m_mu_mev": "105.6583755",
    "pdg2024_m_tau_mev": "1776.93",
}

ALL_S3_PERMS: list[list[int]] = [
    [1, 2, 3],
    [1, 3, 2],
    [2, 1, 3],
    [2, 3, 1],
    [3, 1, 2],
    [3, 2, 1],
]


def arb_str(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def arb_sci(x: arb, digits: int = 8) -> str:
    return x.str(digits, radius=False)


def arb_max_rad(vals: list[arb]) -> arb:
    m = arb(0)
    for x in vals:
        r = arb(x.rad())
        if bool(r > m):
            m = r
    return m


def run_sympy_exact_checks() -> dict[str, bool]:
    q, qi, a, b, c, lam, c1, c2 = sp.symbols("q qi a b c lam c1 c2")

    def zero_mod_inv(expr: sp.Expr) -> bool:
        return sp.simplify(expr.subs(qi, 1 / q)) == 0

    checks: dict[str, bool] = {}
    # N18 cleared non-extensive defects
    checks["n18_quadratic_defect"] = (
        sp.expand(lam * (c1 + c2) ** 2 - (lam * c1**2 + lam * c2**2) - 2 * lam * c1 * c2) == 0
    )
    checks["n18_saturating_cleared_defect"] = (
        sp.expand(
            lam * c1 * (1 + c2) * (1 + c1 + c2)
            + lam * c2 * (1 + c1) * (1 + c1 + c2)
            - lam * (c1 + c2) * (1 + c1) * (1 + c2)
            - lam * c1 * c2 * (c1 + c2 + 2)
        )
        == 0
    )
    # N26 Plancherel step & electron separation
    checks["n26_P2_minus_P0"] = zero_mod_inv((q**2 + qi**2) - 2 - (q - qi) ** 2)
    checks["n26_P4_minus_P2"] = zero_mod_inv((q**4 + qi**4) - (q**2 + qi**2) - (q**2 - 1) * (q**2 - qi**4))
    checks["n26_P6_minus_P4"] = zero_mod_inv((q**6 + qi**6) - (q**4 + qi**4) - (q**2 - 1) * (q**4 - qi**6))
    # N5 Frohman-Gelca both parities
    checks["n5_C2_minus_C1"] = zero_mod_inv((q**2 + qi**2) - (q + qi) - (q - 1) * (q - qi**2))
    checks["n5_C3_minus_C2"] = zero_mod_inv((q**3 + qi**3) - (q**2 + qi**2) - (q - 1) * (q**2 - qi**3))
    checks["n5_W2_minus_W1"] = zero_mod_inv((q**2 - qi**2) - (q - qi) - (q - 1) * (q + qi**2))
    checks["n5_W3_minus_W2"] = zero_mod_inv((q**3 - qi**3) - (q**2 - qi**2) - (q - 1) * (q**2 + qi**3))
    # N5 Koide quadratic & convexity certificate
    f_k = c**2 - 4 * (a + b) * c + (a**2 + b**2 - 4 * a * b)
    checks["n5_koide_quadratic"] = (
        sp.expand(3 * (a**2 + b**2 + c**2) - 2 * (a + b + c) ** 2 - f_k) == 0
    )
    checks["n5_koide_49_over_4_convexity"] = (
        sp.expand(
            10 * b * f_k
            - (
                (c - b) * (4 * a**2 - 72 * a * b - 3 * b**2)
                + (7 * b - 2 * c) * (2 * a**2 - 16 * a * b - 4 * b**2)
                - 5 * b * (c - b) * (7 * b - 2 * c)
            )
        )
        == 0
    )
    return checks


def eval_patch(label: str, q: arb) -> dict[str, Any]:
    qi = arb(1) / q
    h = q - qi

    # N18: exponential readout phi(x) = q^x on quadratic & saturating countermodels at (lam=1, c1=2, c2=3)
    log_q = q.log()
    c1, c2 = arb(2), arb(3)
    quad_sum = (c1 + c2) ** 2
    quad_sep = c1**2 + c2**2
    phi_quad_union = (log_q * quad_sum).exp()
    phi_quad_prod = (log_q * quad_sep).exp()
    quad_ratio = phi_quad_union / phi_quad_prod  # = q^(2*2*3) = q^12 > 1
    res_n18_quad = abs(quad_ratio - q**12)

    f1 = c1 / (arb(1) + c1)
    f2 = c2 / (arb(1) + c2)
    f12 = (c1 + c2) / (arb(1) + c1 + c2)
    phi_sat_union = (log_q * f12).exp()
    phi_sat_prod = (log_q * (f1 + f2)).exp()
    sat_ratio = phi_sat_union / phi_sat_prod  # < 1 strictly

    # N26: Plancherel trace P_{2g} for g = 0..6
    p_vals = [q ** (2 * g) + qi ** (2 * g) for g in range(7)]
    n26_mono_ok = all(bool(p_vals[g] < p_vals[g + 1]) for g in range(6))
    res_n26_p20 = abs((p_vals[1] - p_vals[0]) - h * h)
    # Specht (2,1) electron vs meson
    electron_tr = arb(0)
    meson_tr = p_vals[1]
    n26_elec_ok = bool(meson_tr > arb(2)) and bool(meson_tr > electron_tr)

    # N5: C_FG(g) and W_FG(g) for g = 1, 2, 3 across all 6 S_3 permutations
    c_fg = {g: q**g + qi**g for g in (1, 2, 3)}
    w_fg = {g: q**g - qi**g for g in (1, 2, 3)}
    res_c21 = abs((c_fg[2] - c_fg[1]) - (q - arb(1)) * (q - qi**2))
    res_c32 = abs((c_fg[3] - c_fg[2]) - (q - arb(1)) * (q**2 - qi**3))
    res_w21 = abs((w_fg[2] - w_fg[1]) - (q - arb(1)) * (q + qi**2))
    res_w32 = abs((w_fg[3] - w_fg[2]) - (q - arb(1)) * (q**2 + qi**3))

    s3_surviving_c = [
        p for p in ALL_S3_PERMS if bool(c_fg[p[0]] < c_fg[p[1]]) and bool(c_fg[p[1]] < c_fg[p[2]])
    ]
    s3_surviving_w = [
        p for p in ALL_S3_PERMS if bool(w_fg[p[0]] < w_fg[p[1]]) and bool(w_fg[p[1]] < w_fg[p[2]])
    ]
    s3_unique_ok = (s3_surviving_c == [[1, 2, 3]]) and (s3_surviving_w == [[1, 2, 3]])

    residuals = [res_n18_quad, res_n26_p20, res_c21, res_c32, res_w21, res_w32]
    max_res = arb(0)
    for r in residuals:
        if bool(r > max_res):
            max_res = r

    tracked = [
        q, qi, h, phi_quad_union, phi_quad_prod, quad_ratio,
        phi_sat_union, phi_sat_prod, sat_ratio,
        *p_vals, c_fg[1], c_fg[2], c_fg[3], w_fg[1], w_fg[2], w_fg[3],
    ]
    max_rad = arb_max_rad(tracked)

    strict_ok = (
        bool(phi_quad_union > phi_quad_prod)
        and bool(phi_sat_union < phi_sat_prod)
        and n26_mono_ok
        and n26_elec_ok
        and s3_unique_ok
    )

    return {
        "label": label,
        "q": arb_str(q),
        "n18_quad_multiplicative_violation_ratio_q12": arb_str(quad_ratio, 20),
        "n18_sat_multiplicative_violation_ratio": arb_str(sat_ratio, 20),
        "n26_P0_unlink": arb_str(p_vals[0], 18),
        "n26_P2_meson_min": arb_str(p_vals[1], 24),
        "n26_P4_excited": arb_str(p_vals[2], 24),
        "n26_P6_excited": arb_str(p_vals[3], 24),
        "n26_meson_minus_unlink_h2": arb_str(p_vals[1] - p_vals[0], 24),
        "n5_C_FG_1_2_3": [arb_str(c_fg[1], 20), arb_str(c_fg[2], 20), arb_str(c_fg[3], 20)],
        "n5_W_FG_1_2_3": [arb_str(w_fg[1], 20), arb_str(w_fg[2], 20), arb_str(w_fg[3], 20)],
        "n5_s3_unique_identity_both_parities": s3_unique_ok,
        "all_strict_inequalities_ok": strict_ok,
        "max_algebraic_residual": arb_sci(max_res),
        "max_flint_arb_radius": arb_sci(max_rad),
        "_max_res_arb": max_res,
        "_max_rad_arb": max_rad,
    }


def main() -> int:
    flint.ctx.dps = FLINT_DPS
    with mp.workdps(Q_PIN_DPS):
        q0_mp = q_at(Q_PIN_DPS)
        q0_str = mp.nstr(q0_mp, Q_PIN_DPS)

    q0_arb = arb(q0_str)

    sympy_checks = run_sympy_exact_checks()
    all_sympy_ok = all(sympy_checks.values())

    patch_specs: list[tuple[str, arb]] = [
        ("proton_q0", q0_arb),
        ("patch_105_100", arb(105) / arb(100)),
        ("patch_111_100", arb(111) / arb(100)),
        ("patch_120_100", arb(120) / arb(100)),
    ]

    patch_results: list[dict[str, Any]] = []
    global_max_res = arb(0)
    global_max_rad = arb(0)
    for label, q_val in patch_specs:
        pr = eval_patch(label, q_val)
        if bool(pr["_max_res_arb"] > global_max_res):
            global_max_res = pr["_max_res_arb"]
        if bool(pr["_max_rad_arb"] > global_max_rad):
            global_max_rad = pr["_max_rad_arb"]
        pr.pop("_max_res_arb")
        pr.pop("_max_rad_arb")
        patch_results.append(pr)

    # N5 Koide exact root from PDG (m_e, m_mu) boundary comparison vs universal 49/4 = 12.25 bound
    me = arb(COMPARISON_BOUNDARY["pdg2024_m_e_mev"])
    mmu = arb(COMPARISON_BOUNDARY["pdg2024_m_mu_mev"])
    mtau_pdg = arb(COMPARISON_BOUNDARY["pdg2024_m_tau_mev"])
    a_k = me.sqrt()
    b_k = mmu.sqrt()
    # Exact Koide upper root: c = 2(a + b) + sqrt(3(a + b)^2 + 6 a b)
    c_koide = arb(2) * (a_k + b_k) + (arb(3) * ((a_k + b_k) ** 2) + arb(6) * a_k * b_k).sqrt()
    mtau_koide = c_koide * c_koide
    koide_res = abs(arb(3) * (a_k**2 + b_k**2 + c_koide**2) - arb(2) * ((a_k + b_k + c_koide) ** 2))
    koide_ratio_tau_over_mu = mtau_koide / mmu
    koide_bound_ok = (
        bool(koide_res < arb("1e-95"))
        and bool(arb(4) * mtau_koide > arb(49) * mmu)
        and bool(koide_ratio_tau_over_mu > arb(12))
    )
    if bool(koide_res > global_max_res):
        global_max_res = koide_res
    koide_rad = arb_max_rad([a_k, b_k, c_koide, mtau_koide, koide_ratio_tau_over_mu])
    if bool(koide_rad > global_max_rad):
        global_max_rad = koide_rad

    wb = WitnessBuilder(
        "n18-n26-n5-trace-extensivity-and-fg-ordering-attack",
        engine="python-flint",
        output_dir=_HERE.parent,
    )
    wb.set_description(
        "110/85-dps certified python-flint + SymPy witness for Hard-Root Attack #7 (N18, N26, N5): "
        "multiplicative-trace extensivity derivation & countermodel elimination (N18), unique "
        "minimal non-split 2-strand pure-braid ground state sigma_0^2 & Specht (2,1) electron "
        "separation (N26), and exhaustive 3!=6 S_3 monotone Frohman-Gelca ordering uniqueness + "
        "universal Koide bound 4 m_tau > 49 m_mu (N5)."
    )
    wb.set_audit_only(
        "docs/audits/2026-12-24-attack-n18-n26-n5-trace-extensivity-and-fg-ordering.md"
    )
    wb.set_output_dps(OUT_DPS)
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")

    wb.add_assertion(
        "sympy_exact_n18_n26_n5_identities",
        computed=str(sum(1 for v in sympy_checks.values() if v)),
        expected=str(len(sympy_checks)),
        tolerance="0",
        source="11 exact SymPy polynomial identities over Q for N18, N26, N5",
    )
    wb.add_assertion(
        "all_4_patches_n18_n26_n5_strict_separation",
        computed=str(sum(1 for p in patch_results if p["all_strict_inequalities_ok"])),
        expected=str(len(patch_results)),
        tolerance="0",
        source="N18 countermodel elimination, N26 ground-state minimality, N5 S_3 uniqueness across 4 patches",
    )
    wb.add_assertion(
        "n5_koide_exact_root_and_universal_49_over_4_bound",
        computed="1" if koide_bound_ok else "0",
        expected="1",
        tolerance="0",
        source="Universal Koide bound 4 m_tau > 49 m_mu (12.25x > 2x) verified at physical (e, mu)",
    )
    wb.add_assertion(
        "max_algebraic_residual_below_1e_95",
        computed=arb_sci(global_max_res),
        expected="0",
        tolerance="1e-95",
        source="python-flint 110-dps algebraic identity residuals",
    )
    wb.add_assertion(
        "max_flint_arb_ball_radius_below_1e_95",
        computed=arb_sci(global_max_rad),
        expected="0",
        tolerance="1e-95",
        source="python-flint 110-dps rigorous arb ball radius",
    )

    wb.add_data("fitted_parameters", 0)
    wb.add_data("selected", "none")
    wb.add_data("work_dps", WORK_DPS)
    wb.add_data("flint_dps", FLINT_DPS)
    wb.add_data("output_dps", OUT_DPS)
    wb.add_data("sympy_exact_checks", sympy_checks)
    wb.add_data(
        "n5_koide_separation",
        {
            "universal_lower_bound_m_tau_over_m_mu": "12.25",
            "single_volume_rule_upper_bound": "2.0",
            "min_violation_factor": "6.125",
            "m_tau_koide_mev": arb_str(mtau_koide, 18),
            "m_tau_pdg2024_mev": COMPARISON_BOUNDARY["pdg2024_m_tau_mev"],
            "m_tau_koide_over_m_mu": arb_str(koide_ratio_tau_over_mu, 18),
            "koide_residual": arb_sci(koide_res),
        },
    )
    wb.add_data("patches", patch_results)
    wb.add_data("comparison_boundary_pdg2024", COMPARISON_BOUNDARY)
    wb.add_data("max_algebraic_residual", arb_sci(global_max_res))
    wb.add_data("max_flint_arb_radius", arb_sci(global_max_rad))

    out_path = wb.save({"q0Anchor": "proton", "q0Value": arb_str(q0_arb)})
    all_ok = all(a.passed for a in wb.assertions)
    print(f"Wrote certified witness: {out_path}")
    print(f"allPassed={all_ok} ({len(wb.assertions)} assertions)")
    print(f"max_alg_res={arb_sci(global_max_res)}, max_flint_rad={arb_sci(global_max_rad)}")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
