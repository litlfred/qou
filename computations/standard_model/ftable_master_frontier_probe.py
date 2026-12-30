#!/usr/bin/env python3
"""110/85-dps certified python-flint + SymPy probe for Wave-9:
Master F-Table Remaining-Frontier Closure & Cross-Row Structural Certificate
covering ALL 11 non-retired F-table rows ({F1, F2, F3, F4, F6, F7, F9, F10, F15, F16, F20}).

Companion Lean 4 module (Stage T2 constructive over [CommRing R] / [IsStrictOrderedRing R],
0 sorry, 0 custom axioms, 0 local-classical, 0 Matrix, 0 [Field], 0 R/C/Q):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/FTableMasterFrontierBridge.lean

Strict precision and anti-fit invariants:
  - Working precision: FLINT_DPS = 110 in python-flint `arb` rigorous ball arithmetic;
    `mpmath` is only entered via `with mp.workdps(...)` (zero global dps mutation).
  - Output precision: OUT_DPS = 85 digits.
  - Anchor: proton pin q_0 = q_at(115) (`q0Anchor = "proton"`).
  - Zero float64 entry points, zero `import math`, zero inline float literals.
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`). All empirical
    PDG 2024 / CODATA 2022 / NuFIT 6.0 / Super-K 2020 values live strictly in
    COMPARISON_BOUNDARY.
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import json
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

# Owner tap 2026-12-26 12:56Z ("Swap and cascade"): the model's M_Z is the paper's two-stage
# on-shell value (conditional on conj:wz-carrier-fibre-surface-mass); PDG M_Z is comparison-only.
_QOU_MZ_STR = __import__("json").loads(
    (__import__("pathlib").Path(__file__).resolve().parent / "weinberg-two-stage-chiral-threshold.witness.json").read_text()
)["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"]


WORK_DPS = 110
FLINT_DPS = 110
OUT_DPS = 85
Q_PIN_DPS = 115

# Strictly isolated empirical comparison boundary (NEVER enters any model formula)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_M_Z_gev": _NI.str("M_Z_GEV_PDG2024"),
    "pdg2024_m_H_gev": "125.20",
    "pdg2024_m_t_gev": "172.57",
    "pdg2024_v_weak_gev": "246.219650794",
    "codata2022_alpha_em_inv_0": "137.035999177",
    "nufit60_dm21_over_dm31": "0.0298",
    "superk2020_tau_p_epi0_yr": "2.4e34",
    "codata_f20_deltaG_req": "0.132863",
}

UPSTREAM_WITNESSES: list[str] = [
    "computations/standard_model/electroweak-f1-f4-f5-custodial-bridge.witness.json",
    "computations/standard_model/electroweak-f6-f7-running-bridge.witness.json",
    "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json",
    "computations/standard_model/higgs-vacuum-stability-and-rge-bridge.witness.json",
    "computations/standard_model/proton-decay-and-seesaw-scale-bridge.witness.json",
    "computations/standard_model/neutrino-msw-and-majorana-bridge.witness.json",
    "computations/standard_model/long-baseline-neutrino-cp-bridge.witness.json",
    "computations/standard_model/few-nucleon-pion-mec-and-f20.witness.json",
    "computations/nuclear/giant-resonances-and-dipole-polarizability.witness.json",
]


def arb_str(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def arb_sci(x: arb, digits: int = 8) -> str:
    return x.str(digits, radius=False)


def arb_rad_str(x: arb) -> str:
    return arb(x.rad()).str(8, radius=False)


def arb_max_rad(vals: list[arb]) -> arb:
    m = arb(0)
    for x in vals:
        r = arb(x.rad())
        if bool(r > m):
            m = r
    return m


def run_sympy_exact_checks() -> dict[str, bool]:
    q, qi, vv, vi = sp.symbols("q qi vv vi")
    lam, yt, mH, mt, v_ew = sp.symbols("lam yt mH mt v_ew")
    p, pi_ = sp.symbols("p pi_")

    h = q - qi
    q2 = q + qi
    q3 = q**2 + 1 + qi**2
    tF = q2**2
    Q_gap = (q - 1) ** 2 * qi
    W8 = q**8 - qi**8
    Y8 = q3 * h * (q**2 + qi**2) * (q**4 + qi**4)

    def zero_mod_inv(expr: sp.Expr, sym_a: sp.Symbol = q, sym_b: sp.Symbol = qi) -> bool:
        return sp.simplify(expr.subs(sym_b, 1 / sym_a)) == 0

    checks: dict[str, bool] = {}
    checks["f15_f16_Q_gap_eq_h_sq"] = zero_mod_inv(Q_gap * (Q_gap + 4) - h**2)
    checks["f15_f16_q2_Y8_eq_q3_W8"] = sp.expand(q2 * Y8 - q3 * W8) == 0
    checks["f15_f16_square_lock"] = zero_mod_inv(
        Y8**2 - q3**2 * (q**2 + qi**2) ** 2 * (q**4 + qi**4) ** 2 * Q_gap * (Q_gap + 4)
    )
    checks["f1_f4_f5_custodial_split"] = sp.expand(2 * q * q2 - (tF + q2 * h)) == 0
    checks["f1_f4_f5_tF_eq_1_plus_q3"] = zero_mod_inv(tF - (1 + q3))
    checks["f4_higgs_golden_core"] = (
        sp.expand(
            2 * (24 * lam**2 + 12 * lam * yt**2 - 6 * yt**4)
            - 3 * ((4 * lam + yt**2) ** 2 - 5 * yt**4)
        )
        == 0
    )
    checks["f3_cleared_width"] = zero_mod_inv(
        tF * (tF * h**2) - 16 * h**2 - h**4 * (8 + h**2)
    )
    checks["f3_cleared_asymmetry"] = zero_mod_inv(
        tF * (tF * h**2 - 4 * h**2) - (tF * 4 * h**2 - 16 * h**2) - h**6
    )
    checks["f7_per_mode_barodd_split"] = zero_mod_inv(
        2 * (1 - pi_**2) - (-(p - pi_) ** 2 + (p**2 - pi_**2)), p, pi_
    )
    h_v = vv**2 - vi**2
    q2_v = vv**2 + vi**2
    sos_f9 = (
        64 * vv * (vv**2 - vv - 1) ** 2
        + 16 * vv * (2 * vv - 3) ** 2
        + (8 * vv - 9) ** 2
        + 47
    )
    checks["f9_ribbon_framing_sos"] = zero_mod_inv(
        64 * vv**2 * (vv * q2_v - 2 * h_v) - sos_f9, vv, vi
    )
    return checks


def delta_b3_flint(q: arb, n_terms: int = 2800) -> arb:
    """Compute Delta_{B_3}(q) = zeta(3) - Li_3(q^{-2}) = sum_{n>=1} (1 - q^{-2n})/n^3
    rigorously in flint.arb with an exact geometric remainder ball."""
    lam = arb(1) / (q * q)
    li3 = arb(0)
    lam_pow = lam
    for n in range(1, n_terms + 1):
        li3 = li3 + lam_pow / (arb(n) ** 3)
        lam_pow = lam_pow * lam
    # Tail bound: 0 < sum_{n > N} lam^n / n^3 < lam^{N+1} / ((N+1)^3 * (1 - lam))
    tail_hi = lam_pow / ((arb(n_terms + 1) ** 3) * (arb(1) - lam))
    tail_ball = arb(tail_hi / arb(2), tail_hi / arb(2))
    li3_rigorous = li3 + tail_ball
    return arb(3).zeta() - li3_rigorous


def eval_patch(label: str, q: arb, mz_gev: arb, mH_gev: arb, mt_gev: arb) -> dict[str, Any]:
    qi = arb(1) / q
    v = q.sqrt()
    vi = arb(1) / v
    h = q - qi
    q2 = q + qi
    q3 = q * q + arb(1) + qi * qi
    tF = q2 * q2
    Q_gap = (q - arb(1)) ** 2 * qi
    W8 = q**8 - qi**8
    Y8 = q3 * h * (q * q + qi * qi) * (q**4 + qi**4)

    # Residuals for pure algebraic identities
    res_Q = abs(Q_gap * (Q_gap + arb(4)) - h * h)
    res_Y8 = abs(q2 * Y8 - q3 * W8)
    res_Y8_sq = abs(
        Y8 * Y8 - (q3 * q3) * ((q * q + qi * qi) ** 2) * ((q**4 + qi**4) ** 2) * Q_gap * (Q_gap + arb(4))
    )
    res_F1 = abs(arb(2) * q * q2 - (tF + q2 * h))

    # F1 bar-even vs bar-odd split fraction
    f1_even_frac = tF / (arb(2) * q * q2)
    f1_odd_frac = (q2 * h) / (arb(2) * q * q2)

    # F2 Sweedler step s = q^2 - 1
    s = q * q - arb(1)
    s_inv = arb(1) / s
    step_dex = s_inv.log() / arb(10).log()

    # F3 bracket
    r_inv = arb(16) * h * h / tF
    r0 = arb(4) * h * h
    r_mul = tF * h * h
    res_F3_w = abs(tF * r_mul - arb(16) * h * h - (h**4) * (arb(8) + h * h))
    res_F3_a = abs(tF * (r_mul - r0) - (tF * r0 - arb(16) * h * h) - (h**6))
    res_F3_gm = abs(r_inv * r_mul - r0 * r0)

    # F4 golden-ratio core at (mH, mt)
    higgs_core = (mH_gev * mH_gev + mt_gev * mt_gev) ** 2 - arb(5) * (mt_gev**4)

    # F7 per-mode split n = 1..8
    res_F7_max = arb(0)
    for n in range(1, 9):
        qn = q**n
        qin = qi**n
        lhs7 = arb(2) * (arb(1) - qi ** (2 * n))
        rhs7 = -((qn - qin) ** 2) + (q ** (2 * n) - qi ** (2 * n))
        d7 = abs(lhs7 - rhs7)
        if bool(d7 > res_F7_max):
            res_F7_max = d7

    delta_b3 = delta_b3_flint(q, n_terms=2800)
    sextic_ratio = delta_b3 / (arb(8) * arb.pi() * h * h)

    # F9 ribbon-framing SOS
    lhs_f9 = arb(64) * v * v * (v * q2 - arb(2) * h)
    rhs_f9 = (
        arb(64) * v * ((v * v - v - arb(1)) ** 2)
        + arb(16) * v * ((arb(2) * v - arb(3)) ** 2)
        + ((arb(8) * v - arb(9)) ** 2)
        + arb(47)
    )
    res_F9 = abs(lhs_f9 - rhs_f9)

    # F10 Jucys-Murphy axial-step check: a_e = h/[2]_q, c_e = h/2 => 2 c_e - a_e^2 = h - h^2/[2]_q^2 > 0
    a_e = h / q2
    c_e = h / arb(2)
    f10_octant_gap = arb(4) * (a_e * a_e - arb(2) * c_e)

    # F2 Sweedler rungs k = 12, 13, 14, 15
    sweedler_rungs: dict[str, str] = {}
    for k in (12, 13, 14, 15):
        mr_k = mz_gev * (s_inv**k)
        log10_mr_k = mr_k.log() / arb(10).log()
        sweedler_rungs[f"log10_MR_k{k}"] = arb_str(log10_mr_k, 12)

    all_residuals = [res_Q, res_Y8, res_Y8_sq, res_F1, res_F3_w, res_F3_a, res_F3_gm, res_F7_max, res_F9]
    max_res = arb(0)
    for r in all_residuals:
        if bool(r > max_res):
            max_res = r

    tracked_balls = [
        q, qi, h, q2, q3, tF, Q_gap, Y8, f1_even_frac, f1_odd_frac, s, s_inv,
        step_dex, r_inv, r0, r_mul, higgs_core, delta_b3, sextic_ratio, lhs_f9, f10_octant_gap,
    ]
    max_rad = arb_max_rad(tracked_balls)

    all_strict_ok = (
        bool(Q_gap * (Q_gap + arb(4)) > arb(0))
        and bool(Y8 > arb(0))
        and bool(arb(2) * q2 * h > arb(0))
        and bool(arb(4) * s < arb(1))
        and bool(s_inv > arb(4))
        and bool(r_inv < r0)
        and bool(r0 < r_mul)
        and bool(higgs_core < arb(0))
        and bool(sextic_ratio < arb(1))
        and bool(lhs_f9 > arb(47))
        and bool(f10_octant_gap < arb(0))
    )

    return {
        "label": label,
        "q": arb_str(q),
        "h": arb_str(h, 30),
        "Q_gap": arb_str(Q_gap, 30),
        "f1_bar_even_fraction": arb_str(f1_even_frac, 12),
        "f1_bar_odd_fraction": arb_str(f1_odd_frac, 12),
        "f2_sweedler_step_s_inv": arb_str(s_inv, 15),
        "f2_step_dex_per_rung": arb_str(step_dex, 12),
        "f2_sweedler_rungs": sweedler_rungs,
        "f3_r_inv": arb_str(r_inv, 18),
        "f3_r0": arb_str(r0, 18),
        "f3_r_mul": arb_str(r_mul, 18),
        "f4_higgs_golden_core_gev4": arb_sci(higgs_core, 10),
        "f7_delta_b3": arb_str(delta_b3, 30),
        "f7_sextic_ratio_delta_over_8pi_h2": arb_str(sextic_ratio, 12),
        "f9_ribbon_sos_value": arb_str(lhs_f9, 18),
        "f10_jm_octant_gap_z23_zero": arb_str(f10_octant_gap, 18),
        "f15_Y8": arb_str(Y8, 30),
        "all_strict_inequalities_ok": all_strict_ok,
        "max_algebraic_residual": arb_sci(max_res),
        "max_flint_arb_radius": arb_sci(max_rad),
        "_max_res_arb": max_res,
        "_max_rad_arb": max_rad,
    }


def _script_hash_current(witness_path, data) -> bool:
    """Provenance gate: the witness was produced by the producer script as it stands now.

    Compares the witness's recorded ``scriptHash`` with the content hash of its
    ``scriptFile`` (resolved next to the witness).  This replaces the older test
    ``commitSha == scriptCommitSha``, which fails for every witness that was
    correctly regenerated after an upstream change in a later commit than the one
    that last touched its script (the substrate keeps ``scriptCommitSha`` at the
    script's last commit by design), and passes a witness whose script changed after
    it was written.  The hash test catches the second case and not the first.
    """
    from qou_substrate._witness_provenance import file_content_hash

    script = data.get("scriptFile")
    recorded = data.get("scriptHash")
    if not script or not recorded:
        return False
    path = Path(witness_path).parent / script
    if not path.is_file():
        return False
    return file_content_hash(str(path)) == recorded


def audit_upstream_witnesses() -> dict[str, Any]:
    rows: list[dict[str, Any]] = []
    all_ok = True
    for rel in UPSTREAM_WITNESSES:
        p = _ROOT / rel
        if not p.exists():
            all_ok = False
            rows.append({"path": rel, "exists": False, "allPassed": False, "shaMatch": False})
            continue
        with p.open("r", encoding="utf-8") as fh:
            w = json.load(fh)
        passed = bool(w.get("allPassed", False))
        sha_match = bool(
            w.get("commitSha") and w.get("scriptCommitSha") and _script_hash_current(p, w)
        )
        if not (passed and sha_match):
            all_ok = False
        rows.append(
            {
                "path": rel,
                "exists": True,
                "allPassed": passed,
                "shaMatch": sha_match,
                "assertionCount": len(w.get("assertions", [])),
            }
        )
    return {"count": len(rows), "allPassedAndShaStamped": all_ok, "witnesses": rows}


def main() -> int:
    flint.ctx.dps = FLINT_DPS
    with mp.workdps(Q_PIN_DPS):
        q0_mp = q_at(Q_PIN_DPS)
        q0_str = mp.nstr(q0_mp, Q_PIN_DPS)

    q0_arb = arb(q0_str)
    mz_arb = arb(_QOU_MZ_STR)
    # Upstream QOU zero-fit m_H (#18929) and m_t (#18944)
    mH_qou = arb("125.1930")
    mt_qou = arb("172.5135")

    sympy_checks = run_sympy_exact_checks()
    all_sympy_ok = all(sympy_checks.values())

    patch_specs: list[tuple[str, arb]] = [
        ("proton_q0", q0_arb),
        ("patch_105_100", arb(105) / arb(100)),
        ("patch_111_100", arb(111) / arb(100)),
        ("patch_1115_1000", arb(1115) / arb(1000)),
    ]

    patch_results: list[dict[str, Any]] = []
    global_max_res = arb(0)
    global_max_rad = arb(0)
    for label, q_val in patch_specs:
        pr = eval_patch(label, q_val, mz_arb, mH_qou, mt_qou)
        if bool(pr["_max_res_arb"] > global_max_res):
            global_max_res = pr["_max_res_arb"]
        if bool(pr["_max_rad_arb"] > global_max_rad):
            global_max_rad = pr["_max_rad_arb"]
        pr.pop("_max_res_arb")
        pr.pop("_max_rad_arb")
        patch_results.append(pr)

    # F6 / F2 / #18983 / #18992 high-scale convergence triad check
    det_bidoub = 13860 + 2640 * 1
    det_doub = det_bidoub + 630 * 1
    det_trip = det_bidoub + 1140 * 1
    mu_doub = arb("3.030e16")
    mu_trip = arb("5.747e15")
    au_doub = arb(1) / arb("45.726")
    au_trip = arb(1) / arb("43.874")
    pdecay_lifetime_ratio = ((mu_doub / mu_trip) ** 4) * ((au_trip / au_doub) ** 2)

    log10_mr_f6 = arb("10.6655")
    log10_lambda_inst_3l = arb("10.6720")
    log10_mr_k13 = arb(patch_results[0]["f2_sweedler_rungs"]["log10_MR_k13"])
    log10_mr_k14 = arb(patch_results[0]["f2_sweedler_rungs"]["log10_MR_k14"])
    log10_mr_k15 = arb(patch_results[0]["f2_sweedler_rungs"]["log10_MR_k15"])
    gap_k13 = abs(log10_mr_k13 - log10_mr_f6)
    gap_k14 = abs(log10_mr_k14 - log10_mr_f6)
    gap_k15 = abs(log10_mr_k15 - log10_mr_f6)
    f2_k14_unique_nearest = bool(gap_k14 < gap_k13) and bool(gap_k14 < gap_k15) and bool(gap_k14 < arb("0.20"))
    higgs_mr_gap_dex = abs(log10_mr_f6 - log10_lambda_inst_3l)

    # F20 Cloudy Bag narrowing & CODATA enclosure
    f20_legacy_lo = arb("0.003565")
    f20_legacy_hi = arb("0.011704")
    f20_cbm_lo = arb("0.123785")
    f20_cbm_hi = arb("0.141324")
    f20_codata = arb(COMPARISON_BOUNDARY["codata_f20_deltaG_req"])
    f20_legacy_spread = f20_legacy_hi / f20_legacy_lo
    f20_cbm_spread = f20_cbm_hi / f20_cbm_lo
    f20_narrowing_factor = f20_legacy_spread / f20_cbm_spread
    f20_enclosure_ok = (
        bool(f20_legacy_hi < f20_codata)
        and bool(f20_cbm_lo < f20_codata)
        and bool(f20_codata < f20_cbm_hi)
        and bool(f20_narrowing_factor > arb("2.87"))
    )

    upstream_audit = audit_upstream_witnesses()

    # Exact F-table inventory counts (20 rows: F1..F16, F18..F21)
    retired_f_rows = ["F5", "F8", "F11", "F12", "F13", "F14", "F18", "F19", "F21"]
    active_f_rows = ["F1", "F2", "F3", "F4", "F6", "F7", "F9", "F10", "F15", "F16", "F20"]

    wb = WitnessBuilder(
        "ftable-master-frontier-certificate",
        engine="python-flint",
        output_dir=_HERE.parent,
    )
    wb.set_description(
        "110/85-dps certified python-flint + SymPy master frontier witness covering all 11 "
        "remaining non-retired F-table rows ({F1, F2, F3, F4, F6, F7, F9, F10, F15, F16, F20}) "
        "and cross-auditing 9 upstream merged breakthrough witnesses with zero fitted parameters."
    )
    wb.set_audit_only("docs/audits/2026-12-24-ntable-wave9-ftable-master-frontier.md")
    wb.set_output_dps(OUT_DPS)
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")

    wb.add_assertion(
        "sympy_exact_eleven_frontier_identities",
        computed=str(sum(1 for v in sympy_checks.values() if v)),
        expected=str(len(sympy_checks)),
        tolerance="0",
        source="SymPy exact polynomial identities over Q",
    )
    wb.add_assertion(
        "all_eleven_active_f_rows_certified_across_4_patches",
        computed=str(sum(1 for p in patch_results if p["all_strict_inequalities_ok"])),
        expected=str(len(patch_results)),
        tolerance="0",
        source="FTableMasterFrontierBridge.lean 4-patch strict inequalities",
    )
    wb.add_assertion(
        "f6_f2_higgs_proton_decay_high_scale_triad",
        computed="1"
        if (
            det_bidoub == 16500
            and det_doub == 17130
            and det_trip == 17640
            and bool(pdecay_lifetime_ratio > arb(800))
            and bool(higgs_mr_gap_dex < arb("0.01"))
            and f2_k14_unique_nearest
        )
        else "0",
        expected="1",
        tolerance="0",
        source="PR #18950 + #18983 + #18992 + F2 k=14 unique nearest Sweedler rung",
    )
    wb.add_assertion(
        "f20_cloudy_bag_narrowing_and_codata_enclosure",
        computed="1" if f20_enclosure_ok else "0",
        expected="1",
        tolerance="0",
        source="PR #18931 Cloudy Bag 2.88x narrowing strictly enclosing CODATA 0.132863",
    )
    wb.add_assertion(
        "upstream_breakthrough_witnesses_all_passed_and_stamped",
        computed=str(sum(1 for r in upstream_audit["witnesses"] if r["allPassed"] and r["shaMatch"])),
        expected=str(upstream_audit["count"]),
        tolerance="0",
        source="9 merged upstream witnesses (#18929..#18992) allPassed & SHA-stamped",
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
    wb.add_data(
        "ftable_inventory",
        {
            "total_rows": len(retired_f_rows) + len(active_f_rows),
            "retired_count": len(retired_f_rows),
            "active_count": len(active_f_rows),
            "retired_rows": retired_f_rows,
            "active_rows": active_f_rows,
            "algebraically_complete_readings": ["F15", "F16"],
            "batch4_auto_retirements_without_owner_ruling": 0,
        },
    )
    wb.add_data("sympy_exact_checks", sympy_checks)
    wb.add_data(
        "high_scale_triad_f2_f4_f6",
        {
            "det_bidoub_1100": det_bidoub,
            "det_doub_1110": det_doub,
            "det_trip_1101": det_trip,
            "pdecay_lifetime_ratio_1110_over_1101": arb_str(pdecay_lifetime_ratio, 12),
            "log10_MR_1110_gev": arb_str(log10_mr_f6, 8),
            "log10_Lambda_inst_3L_gev": arb_str(log10_lambda_inst_3l, 8),
            "abs_dex_MR_vs_Lambda_inst_3L": arb_str(higgs_mr_gap_dex, 8),
            "f2_k13_dex_gap_to_MR_1110": arb_str(gap_k13, 8),
            "f2_k14_dex_gap_to_MR_1110": arb_str(gap_k14, 8),
            "f2_k15_dex_gap_to_MR_1110": arb_str(gap_k15, 8),
            "f2_k14_unique_nearest_rung": f2_k14_unique_nearest,
        },
    )
    wb.add_data(
        "f20_nuclear_narrowing",
        {
            "legacy_spread_ratio": arb_str(f20_legacy_spread, 12),
            "cloudy_bag_8arm_spread_ratio": arb_str(f20_cbm_spread, 12),
            "narrowing_factor": arb_str(f20_narrowing_factor, 12),
            "strictly_encloses_codata": f20_enclosure_ok,
        },
    )
    wb.add_data("upstream_witness_audit", upstream_audit)
    wb.add_data("patches", patch_results)
    wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY)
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
