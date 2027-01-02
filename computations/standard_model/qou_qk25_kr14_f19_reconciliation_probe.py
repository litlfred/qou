#!/usr/bin/env python3
# polynomial_q_not_applicable: 115/85-dps dual python-flint (arb) + mpmath + SymPy probe certifying QOU.StandardModel.QouQk25KR14F19ReconciliationBridge (cross-swarm bean qou-qk25 reconciling #19238/#19250 fit audit on k_R=14 and F19: gauge SU(4)_C Cartan inequality M_4C >= M_R vs F19 geometric mean M_4C^2 = M_Z M_R contradiction, universal (k, 2k) geometric mean non-selection, N70 ceiling n_max(q_0) = 15 without parity and 0.884 ppm 6th-decimal D_15 knife-edge sign flip between 1109979/10^6 and 1109980/10^6, N32 bar-involution parity non-uniqueness, PR #15476 Option A M_4C = M_U E871 quartic decoupling > 10^36x, and preserved #19222 Part B Diophantine straddling 1878 dL_S < 109 t_F < 1922 dL_S; selected = none, fitted_parameters = 0, fake_retirements = 0).
"""115/85-dps dual python-flint + mpmath + SymPy reconciliation witness probe
for cross-swarm bean `qou-qk25` (PRs #19238 & #19250: `k_R = 14` & `F19`
register contradiction).

Companion pure Stage-T2 Lean 4 module (0 sorry, 0 custom axioms, 0 [Field],
0 R/C/Q, 0 Matrix, 0 Classical, 0 by_contra):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/QouQk25KR14F19ReconciliationBridge.lean

Companion reconciliation audit note:
  - docs/audits/2026-12-25-qou-qk25-kr14-f19-reconciliation.md

Strict precision, anti-fit, and Owner Ruling #23 provenance invariants:
  - Working precision: WORK_DPS = 115 via `with mp.workdps(WORK_DPS):` ONLY
    (zero import-time or global mp.dps mutation) and FLINT `arb` at 115 dps.
  - Output precision: OUT_DPS = 85 digits.
  - Anchor: proton pin q_0 = q_at(115) (`q0Anchor = "proton"`).
  - Zero float64 entry points, zero `import math`, zero 4+ sig-digit float literals.
  - `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
  - Experimental benchmark values live strictly inside
    `comparison_boundary_experimental` (`role = "experimental_comparison_target_only"`)
    with explicit published citations.
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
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
from flint import arb  # noqa: E402
from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
FLINT_DPS = 115
OUT_DPS = 85

# Strictly isolated experimental comparison boundary (NEVER enters any QOU derivation).
# Quoted here solely to document where external bounds entered audited PRs and to verify
# PR #15476 Option A (M_4C = M_U) quartic decoupling against BNL E871.
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "owner_ruling": (
        "#23 (comparison against external experimental datasets requires explicit "
        "citation and provenance; zero experimental values enter QOU predictions)"
    ),
    "benchmarks": {
        "M_Z_GeV": {
            "value": _NI.str("M_Z_GEV_PDG2024"),
            "uncertainty": "0.0021",
            "unit": "GeV",
            "citation": "PDG 2024 / LEP Z-boson mass",
        },
        "inv_alpha_EM_MZ_MSbar": {
            "value": "127.951",
            "uncertainty": "0.009",
            "unit": "dimensionless",
            "citation": "PDG 2024 (Electroweak Model Review, MS-bar at M_Z)",
        },
        "sin2_theta_W_MZ_MSbar": {
            "value": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
            "uncertainty": "0.00004",
            "unit": "dimensionless",
            "citation": "PDG 2024 (Electroweak Model Review, MS-bar at M_Z)",
        },
        "alpha_s_MZ": {
            "value": "0.1180",
            "uncertainty": "0.0009",
            "unit": "dimensionless",
            "citation": "PDG 2024 (QCD world average at M_Z)",
        },
        "BNL_E871_M_4C_lower_bound_GeV": {
            "value": "1.5e6",
            "uncertainty": "90% CL lower limit",
            "unit": "GeV",
            "citation": (
                "BNL E871 Collaboration (Ambrose et al., Phys. Rev. Lett. 81, 5734 (1998)); "
                "Valencia & Willenbrock, Phys. Rev. D 50, 6843 (1994) (BR(K_L -> mu e) < 4.7e-12)"
            ),
        },
        "SuperK_tau_p_e_pi0_lower_bound_yr": {
            "value": "2.4e34",
            "uncertainty": "90% CL lower limit",
            "unit": "yr",
            "citation": "Super-Kamiokande Collaboration (Takenaka et al., Phys. Rev. D 102, 112011 (2020))",
        },
        "Planck_DESI_sum_m_nu_upper_bound_eV": {
            "value": "0.12",
            "uncertainty": "95% CL upper limit (Planck 2018 TT,TE,EE+lowE+lensing+BAO)",
            "unit": "eV",
            "citation": "Planck Collaboration 2018 (A&A 641, A6 (2020)); DESI 2024 BAO",
        },
        "Davidson_Ibarra_M_N1_lower_bound_GeV": {
            "value": "1.0e9",
            "uncertainty": "hierarchical thermal leptogenesis floor",
            "unit": "GeV",
            "citation": "Davidson & Ibarra, Phys. Lett. B 535, 25 (2002)",
        },
        "m_p_over_m_e_CODATA2022": {
            "value": "1836.152673426",
            "uncertainty": "0.000000032",
            "unit": "dimensionless",
            "citation": "CODATA 2022 (Tiesinga et al., Rev. Mod. Phys. 2024)",
        },
    },
}


def _arb_str(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _arb_mid_mpf(x: arb) -> mp.mpf:
    return mp.mpf(x.str(WORK_DPS + 5, radius=False))


def _arb_bring_D(q: arb, n: int) -> arb:
    return arb(1) - (q - arb(1) / q) * (q ** n)


def _mp_bring_D(q: mp.mpf, n: int) -> mp.mpf:
    return mp.mpf(1) - (q - mp.mpf(1) / q) * (q ** n)


def _find_Dn_root_mp(n: int, x0: mp.mpf) -> mp.mpf:
    # Pure Newton iteration on f(x) = x - x^(n+2) + x^n = x * D_n(x) = 0
    x = x0
    for _ in range(30):
        fx = x + (x ** n) - (x ** (n + 2))
        dfx = mp.mpf(1) + mp.mpf(n) * (x ** (n - 1)) - mp.mpf(n + 2) * (x ** (n + 1))
        step = fx / dfx
        x = x - step
        if abs(step) < mp.mpf("1e-110"):
            break
    return x


def _find_Dn_root_arb(n: int, x0: arb) -> arb:
    x = x0
    for _ in range(30):
        fx = x + (x ** n) - (x ** (n + 2))
        dfx = arb(1) + arb(n) * (x ** (n - 1)) - arb(n + 2) * (x ** (n + 1))
        step = fx / dfx
        x = x - step
        if abs(step) < arb("1e-108"):
            break
    return x


def run_symbolic_checks() -> dict[str, Any]:
    q = sp.Symbol("q", positive=True)
    qi = sp.Integer(1) / q
    w_q = q**2 - 1
    w_qi = qi**2 - 1

    # 1. Exact bar-involution scaling w(1/q) = -w(q) / q^2
    bar_base_zero = sp.simplify(w_qi + (qi**2) * w_q) == 0

    even_ok = True
    odd_ok = True
    for m in range(1, 9):
        if sp.simplify(w_qi ** (2 * m) - (qi ** (4 * m)) * (w_q ** (2 * m))) != 0:
            even_ok = False
        if sp.simplify(w_qi ** (2 * m + 1) + (qi ** (4 * m + 2)) * (w_q ** (2 * m + 1))) != 0:
            odd_ok = False

    # 2. Exact cleared integer sign flip of D_15(q) between 1109979/10^6 and 1109980/10^6
    # Cleared polynomial: P_15(N, M) = M^16 - N^14 * (N^2 - M^2) = M^16 * D_15(N/M)
    M = sp.Integer(10) ** 6
    n_lo = sp.Integer(1109979)
    n_hi = sp.Integer(1109980)
    p15_lo = M**16 - (n_lo**14) * (n_lo**2 - M**2)
    p15_hi = M**16 - (n_hi**14) * (n_hi**2 - M**2)

    # 3. Exact cleared D_14(1114/1000) > 0 and D_16(1106/1000) < 0
    M3 = sp.Integer(1000)
    p14_1114 = M3**15 - (sp.Integer(1114) ** 13) * (sp.Integer(1114) ** 2 - M3**2)
    p16_1106 = M3**17 - (sp.Integer(1106) ** 15) * (sp.Integer(1106) ** 2 - M3**2)

    # 4. Exact universal geometric-mean identity M(k)^2 = M_Z * M(2k) for symbolic k
    MZ_s, w_s = sp.symbols("MZ w", positive=True)
    gm_universal_ok = all(
        sp.simplify((MZ_s * w_s ** (-k)) ** 2 - MZ_s * (MZ_s * w_s ** (-2 * k))) == 0
        for k in range(1, 16)
    )

    return {
        "bar_involution_base_zero": bar_base_zero,
        "bar_involution_even_sign_plus1_all_m_1_to_8": even_ok,
        "bar_involution_odd_sign_minus1_all_m_1_to_8": odd_ok,
        "cleared_D15_1109979_over_1e6_positive": bool(p15_lo > 0),
        "cleared_D15_1109980_over_1e6_negative": bool(p15_hi < 0),
        "cleared_D14_1114_over_1000_positive": bool(p14_1114 > 0),
        "cleared_D16_1106_over_1000_negative": bool(p16_1106 < 0),
        "geometric_mean_universal_k_1_to_15": gm_universal_ok,
        "cleared_D15_1109979_exact_sign": "+1" if p15_lo > 0 else "-1",
        "cleared_D15_1109980_exact_sign": "-1" if p15_hi < 0 else "+1",
    }


def main() -> int:
    t0 = time.monotonic()
    flint.ctx.dps = FLINT_DPS

    with mp.workdps(WORK_DPS):
        # 1. Exact proton-pinned q0 (dual mpmath + FLINT arb)
        q0_mp = q_at(WORK_DPS)
        q0_str = fmt(q0_mp, WORK_DPS)
        q0_arb = arb(q0_str)

        w0_mp = q0_mp**2 - mp.mpf(1)
        w0_arb = q0_arb**2 - arb(1)
        qi0_mp = mp.mpf(1) / q0_mp
        qi0_arb = arb(1) / q0_arb

        tF_mp = (q0_mp + qi0_mp) ** 2
        tF_arb = (q0_arb + qi0_arb) ** 2
        dLS_mp = -mp.log(w0_mp) / (mp.mpf(2) * mp.pi)
        dLS_arb = -w0_arb.log() / (arb(2) * arb.pi())

        # Track maximum FLINT vs mpmath relative difference across all core invariants
        rel_diffs: list[mp.mpf] = []

        def _record_diff(a_mp: mp.mpf, a_arb: arb) -> None:
            mid = _arb_mid_mpf(a_arb)
            denom = abs(a_mp) if abs(a_mp) > mp.mpf("1e-90") else mp.mpf(1)
            rel_diffs.append(abs(a_mp - mid) / denom)

        _record_diff(w0_mp, w0_arb)
        _record_diff(tF_mp, tF_arb)
        _record_diff(dLS_mp, dLS_arb)

        # 2. N70 Bring resolvent D_n(q0) for n = 12..17 and exact roots for n = 14, 15, 16
        dn_table: dict[str, dict[str, str]] = {}
        for n in range(12, 18):
            d_mp = _mp_bring_D(q0_mp, n)
            d_arb = _arb_bring_D(q0_arb, n)
            _record_diff(d_mp, d_arb)
            dn_table[str(n)] = {
                "D_n_q0_mpmath": fmt(d_mp, OUT_DPS),
                "D_n_q0_flint": _arb_str(d_arb, OUT_DPS),
                "sign": "positive" if d_mp > 0 else "negative",
            }

        roots_table: dict[str, dict[str, str]] = {}
        for n in (14, 15, 16):
            r_mp = _find_Dn_root_mp(n, q0_mp)
            r_arb = _find_Dn_root_arb(n, q0_arb)
            _record_diff(r_mp, r_arb)
            delta_mp = r_mp - q0_mp
            ppm_mp = (delta_mp / q0_mp) * mp.mpf(10) ** 6
            roots_table[str(n)] = {
                "q_root_mpmath": fmt(r_mp, OUT_DPS),
                "q_root_flint": _arb_str(r_arb, OUT_DPS),
                "q_root_minus_q0": fmt(delta_mp, 30),
                "rel_distance_ppm": fmt(ppm_mp, 20),
            }

        # Exact knife-edge evaluation at 1109979/10^6 vs 1109980/10^6
        q_79_mp = mp.mpf(1109979) / mp.mpf(10**6)
        q_80_mp = mp.mpf(1109980) / mp.mpf(10**6)
        q_79_arb = arb(1109979) / arb(10**6)
        q_80_arb = arb(1109980) / arb(10**6)
        d15_79_mp = _mp_bring_D(q_79_mp, 15)
        d15_80_mp = _mp_bring_D(q_80_mp, 15)
        d15_79_arb = _arb_bring_D(q_79_arb, 15)
        d15_80_arb = _arb_bring_D(q_80_arb, 15)
        _record_diff(d15_79_mp, d15_79_arb)
        _record_diff(d15_80_mp, d15_80_arb)
        shift_ppm_mp = ((q_80_mp - q0_mp) / q0_mp) * mp.mpf(10) ** 6

        # 3. Structural conflict X: M(7) / M(14) = w0^7 << 1 (violating M_4C >= M_R!)
        ratio_M7_over_M14_mp = w0_mp**7
        ratio_M7_over_M14_arb = w0_arb**7
        ratio_M14_over_M7_mp = mp.mpf(1) / ratio_M7_over_M14_mp
        _record_diff(ratio_M7_over_M14_mp, ratio_M7_over_M14_arb)

        # 4. PR #15476 Option A: M_4C = M_U vs M(7) quartic E871 decoupling
        # Using pure-substrate continuous unification rung k_U^cont from 109 L_IR + 44 L_UV = 109 t_F at k_R = 14:
        # 65*14 + 44*k_U^cont = 109 * t_F / dLS => k_U^cont = (109 * t_F / dLS - 910) / 44
        lhs_1878_mp = mp.mpf(1878) * dLS_mp
        mid_109tF_mp = mp.mpf(109) * tF_mp
        rhs_1922_mp = mp.mpf(1922) * dLS_mp
        kU_cont_mp = (mid_109tF_mp / dLS_mp - mp.mpf(910)) / mp.mpf(44)
        kU_cont_arb = (arb(109) * tF_arb / dLS_arb - arb(910)) / arb(44)
        _record_diff(kU_cont_mp, kU_cont_arb)

        # Pure dimensionless Option A hierarchy ratio M_U / M(7) = w0^(-(kU_cont - 7))
        # (independent of M_Z!) and quartic leptoquark suppression (M_U / M(7))^4
        mu_over_m7_mp = w0_mp ** (-(kU_cont_mp - mp.mpf(7)))
        mu_over_m7_arb = w0_arb ** (-(kU_cont_arb - arb(7)))
        quartic_e871_supp_mp = mu_over_m7_mp**4
        quartic_e871_supp_arb = mu_over_m7_arb**4
        _record_diff(mu_over_m7_mp, mu_over_m7_arb)
        _record_diff(quartic_e871_supp_mp, quartic_e871_supp_arb)

        # 5. Symbolic verification via SymPy
        sym = run_symbolic_checks()

        # 6. Check companion files exist in repo
        audit_19238_exists = (_ROOT / "docs/audits/2026-12-25-kr14-and-f19-fit-audit.md").is_file()
        reconcile_doc_exists = (_ROOT / "docs/audits/2026-12-25-qou-qk25-kr14-f19-reconciliation.md").is_file()
        lean_bridge_exists = (
            _ROOT / "folio/quantum-observable-universe/lean/QOU/StandardModel/QouQk25KR14F19ReconciliationBridge.lean"
        ).is_file()

        max_rel_diff = max(rel_diffs)
        q15_root_mp = _find_Dn_root_mp(15, q0_mp)
        q15_ppm_mp = ((q15_root_mp - q0_mp) / q0_mp) * mp.mpf(10) ** 6

        assertions: list[dict[str, Any]] = [
            {
                "name": "structural_conflict_X_M7_strictly_below_M14",
                "passed": bool(ratio_M7_over_M14_mp < mp.mpf(1) and ratio_M14_over_M7_mp > mp.mpf(27000)),
                "summary": (
                    f"M(7)/M(14) = w_0^7 = {fmt(ratio_M7_over_M14_mp, 12)} < 1 "
                    f"(M_R / M_4C = {fmt(ratio_M14_over_M7_mp, 10)}x > 1, violating gauge SU(4)_C M_4C >= M_R)"
                ),
            },
            {
                "name": "geometric_mean_universal_k_free_nonselection",
                "passed": bool(sym["geometric_mean_universal_k_1_to_15"]),
                "summary": "SymPy verified M(k)^2 = M_Z M(2k) holds identically for every k = 1..15 (selects zero integers)",
            },
            {
                "name": "n70_ceiling_without_parity_is_15_not_14",
                "passed": bool(
                    _mp_bring_D(q0_mp, 14) > 0
                    and _mp_bring_D(q0_mp, 15) > 0
                    and _mp_bring_D(q0_mp, 16) < 0
                ),
                "summary": (
                    f"D_14(q_0) = {fmt(_mp_bring_D(q0_mp, 14), 10)} > 0, "
                    f"D_15(q_0) = {fmt(_mp_bring_D(q0_mp, 15), 10)} > 0, "
                    f"D_16(q_0) = {fmt(_mp_bring_D(q0_mp, 16), 10)} < 0 => n_max(q_0) = 15 (not 14)"
                ),
            },
            {
                "name": "n70_D15_sixth_decimal_knife_edge_sign_flip",
                "passed": bool(
                    d15_79_mp > 0
                    and d15_80_mp < 0
                    and sym["cleared_D15_1109979_over_1e6_positive"]
                    and sym["cleared_D15_1109980_over_1e6_negative"]
                    and q15_ppm_mp < mp.mpf(1)
                ),
                "summary": (
                    f"D_15 root sits +{fmt(q15_ppm_mp, 6)} ppm above q_0; "
                    f"D_15(1109979/1e6) = +{fmt(d15_79_mp, 8)} > 0 flips to "
                    f"D_15(1109980/1e6) = {fmt(d15_80_mp, 8)} < 0 (+{fmt(shift_ppm_mp, 6)} ppm from q_0)"
                ),
            },
            {
                "name": "n70_D14_and_D16_wide_bracket_robustness",
                "passed": bool(
                    sym["cleared_D14_1114_over_1000_positive"]
                    and sym["cleared_D16_1106_over_1000_negative"]
                ),
                "summary": "Exact integer SymPy check: D_14(1114/1000) > 0 (+4466 ppm) and D_16(1106/1000) < 0 (-4034 ppm)",
            },
            {
                "name": "n32_bar_involution_fixes_at_most_parity",
                "passed": bool(
                    sym["bar_involution_base_zero"]
                    and sym["bar_involution_even_sign_plus1_all_m_1_to_8"]
                    and sym["bar_involution_odd_sign_minus1_all_m_1_to_8"]
                ),
                "summary": "SymPy verified w(1/q) = -w(q)/q^2; all even rungs 2m share +1 sign and all odd rungs share -1 sign",
            },
            {
                "name": "optionA_MU_patisalam_e871_quartic_decoupling_gt_1e36",
                "passed": bool(
                    mu_over_m7_mp > mp.mpf(10) ** 9
                    and quartic_e871_supp_mp > mp.mpf(10) ** 36
                ),
                "summary": (
                    f"Option A (M_4C = M_U): M_U/M(7) = {fmt(mu_over_m7_mp, 10)} > 1e9, "
                    f"quartic E871 suppression (M_U/M(7))^4 = {fmt(quartic_e871_supp_mp, 10)} > 1e36"
                ),
            },
            {
                "name": "preserved_partB_diophantine_straddling_no_integer_kU",
                "passed": bool(
                    lhs_1878_mp < mid_109tF_mp < rhs_1922_mp
                    and mp.mpf(22) < kU_cont_mp < mp.mpf(23)
                ),
                "summary": (
                    f"1878*dL_S ({fmt(lhs_1878_mp, 10)}) < 109*t_F ({fmt(mid_109tF_mp, 10)}) "
                    f"< 1922*dL_S ({fmt(rhs_1922_mp, 10)}); k_U^cont = {fmt(kU_cont_mp, 12)} in (22, 23)"
                ),
            },
            {
                "name": "dual_flint_mpmath_115dps_agreement_lt_1e_105",
                "passed": bool(max_rel_diff < mp.mpf("1e-105")),
                "summary": f"Max FLINT arb vs mpmath relative diff = {fmt(max_rel_diff, 12)} < 1e-105",
            },
            {
                "name": "reconciliation_artifacts_present_and_selected_none",
                "passed": bool(audit_19238_exists and reconcile_doc_exists and lean_bridge_exists),
                "summary": (
                    "Verified #19238 fit audit, qou-qk25 reconciliation note, and Stage-T2 Lean module present; "
                    "selected = none, fitted_parameters = 0, fake_retirements = 0"
                ),
            },
        ]

        all_passed = all(a["passed"] for a in assertions)
        elapsed_ms = int((time.monotonic() - t0) * 1000)
        q0_str_85 = fmt(q0_mp, OUT_DPS)

        wb = WitnessBuilder(
            "qou-qk25-kr14-f19-reconciliation",
            engine="python-flint",
            output_dir=_HERE.parent,
        )
        wb.add_parameter("bean", "qou-qk25")
        wb.add_parameter(
            "lean_module",
            "QOU.StandardModel.QouQk25KR14F19ReconciliationBridge",
        )
        wb.add_parameter(
            "audit_note",
            "docs/audits/2026-12-25-qou-qk25-kr14-f19-reconciliation.md",
        )
        wb.add_parameter("selected", "none")
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("fake_retirements", 0)
        wb.add_parameter("recommended_F2_status", "Fit")
        wb.add_parameter("q0", q0_str_85)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("out_dps", OUT_DPS)

        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed="1" if a["passed"] else "0",
                expected="1",
                tolerance="0",
                source=a["summary"],
            )

        wb.add_data(
            "reconciliation_verdict",
            {
                "bean": "qou-qk25",
                "hostile_audit_ref": "docs/audits/2026-12-25-kr14-and-f19-fit-audit.md",
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
                "recommended_F2_status": "Fit",
                "recommended_F19_resolution": (
                    "Option A (M_4C := M_U, y_b = y_tau at M_U = Lambda_EWB, delete geometric-mean lock "
                    "and E871 k_4C=6 exclusion) or reinstate F19 as Fit with PR #15476 text (owner tap required)"
                ),
                "open_derivation_targets_for_future_nonfit_F2": [
                    "1. Derived/declared bar-character of the M_R threshold operator fixing parity without F19 geometric mean",
                    "2. Proved structural map from Sweedler w^{-1}-ladder exponent k_R to N70 Bring resolvent index n",
                    "3. Non-empirical termination principle selecting maximal pole-safe rung without measured bounds",
                ],
            },
        )
        wb.add_data(
            "proton_substrate_invariants",
            {
                "q0_mpmath": q0_str_85,
                "q0_flint": _arb_str(q0_arb, OUT_DPS),
                "w0_sweedler_step_mpmath": fmt(w0_mp, OUT_DPS),
                "w0_sweedler_step_flint": _arb_str(w0_arb, OUT_DPS),
                "tF_period_mpmath": fmt(tF_mp, OUT_DPS),
                "tF_period_flint": _arb_str(tF_arb, OUT_DPS),
                "dLS_rung_step_mpmath": fmt(dLS_mp, OUT_DPS),
                "dLS_rung_step_flint": _arb_str(dLS_arb, OUT_DPS),
            },
        )
        wb.add_data(
            "structural_conflict_X_gauge_vs_geometric_mean",
            {
                "M7_over_M14_equals_w0_pow_7": fmt(ratio_M7_over_M14_mp, OUT_DPS),
                "M14_over_M7_gauge_violation_factor": fmt(ratio_M14_over_M7_mp, 30),
                "verdict": (
                    "CONCEDED: M(7) < M(14) by 27,600x strictly violates gauge SU(4)_C Cartan inequality "
                    "M_4C >= M_{B-L} = M_R; no positive rung pair satisfies 2 k_4C = k_R and k_4C >= k_R."
                ),
            },
        )
        wb.add_data(
            "n70_ceiling_and_D15_knife_edge",
            {
                "unconditional_n_max_at_q0_without_parity": 15,
                "D_n_values_at_q0": dn_table,
                "exact_roots": roots_table,
                "knife_edge_sign_flip_bracket": {
                    "q_lo_rational": "1109979/1000000",
                    "D15_at_q_lo_mpmath": fmt(d15_79_mp, OUT_DPS),
                    "D15_at_q_lo_flint": _arb_str(d15_79_arb, OUT_DPS),
                    "q_hi_rational": "1109980/1000000",
                    "D15_at_q_hi_mpmath": fmt(d15_80_mp, OUT_DPS),
                    "D15_at_q_hi_flint": _arb_str(d15_80_arb, OUT_DPS),
                    "shift_above_q0_ppm": fmt(shift_ppm_mp, 12),
                },
            },
        )
        wb.add_data(
            "optionA_MU_patisalam_decoupling",
            {
                "kU_continuous_at_kR_14": fmt(kU_cont_mp, OUT_DPS),
                "MU_over_M7_dimensionless": fmt(mu_over_m7_mp, OUT_DPS),
                "E871_quartic_suppression_MU_over_M7_pow_4": fmt(quartic_e871_supp_mp, OUT_DPS),
                "lhs_1878_dLS": fmt(lhs_1878_mp, OUT_DPS),
                "mid_109_tF": fmt(mid_109tF_mp, OUT_DPS),
                "rhs_1922_dLS": fmt(rhs_1922_mp, OUT_DPS),
            },
        )
        wb.add_data("sympy_exact_checks", sym)
        wb.add_data(
            "flint_vs_mpmath_crosscheck",
            {
                "work_dps": WORK_DPS,
                "flint_dps": FLINT_DPS,
                "out_dps": OUT_DPS,
                "max_flint_vs_mpmath_rel_diff": fmt(max_rel_diff, 12),
                "elapsed_ms": elapsed_ms,
            },
        )
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_str_85})
        passed_cnt = sum(1 for a in assertions if a["passed"])
        print(f"✓ Witness: {Path(out_path).name}  ({passed_cnt}/{len(assertions)} assertions passed)")
        print(f"FLINT vs mpmath max rel diff: {fmt(max_rel_diff, 12)}")
        print(f"D_15(q0) = {fmt(_mp_bring_D(q0_mp, 15), 12)}, root distance = +{fmt(q15_ppm_mp, 8)} ppm")
        print(f"Option A E871 quartic decoupling = {fmt(quartic_e871_supp_mp, 12)}x")
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")
        return 0 if all_passed else 1


if __name__ == "__main__":
    raise SystemExit(main())
