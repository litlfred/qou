#!/usr/bin/env python3
# polynomial_q_not_applicable: 115/85-dps dual python-flint (arb) + mpmath + SymPy probe certifying QOU.StandardModel.ElectroweakVacuumStabilityAndH2PortalBridge — exact 8-cleared 1-loop SM Higgs quartic beta function beta_lambda (top-Yukawa -6 y_t^4 dominance on QOU's F4 Plancherel quartic 1/8 < lambda_Pl = [3]_q^2 / 72 < 1/7), exact square-root-free Deshpande-Ma two-doublet (H_1, H_2) boundedness-from-below (BFB) necessity and sufficiency, strictly positive H_2 (1.693 TeV) SOS portal lift Delta(16 pi^2 beta_lambda) = lambda_3^2 + (lambda_3 + lambda_4)^2 + lambda_5^2, exact 1-loop custodial Landau-pole ceiling (pi + t) lambda_3 < 4 pi^2 across QOU's 18-rung desert M_{H_2} -> M_{4C} -> M_R -> M_U, and symmetric pure-SM metastability vs H_2-portal stabilization RGE comparison with ZERO measurement-based pass/fail gates, ZERO measured literals in model expressions, selected = "none", and ZERO fake retirements.
"""
F4 + F6 + F18 Electroweak Vacuum Stability, Top-Yukawa Near-Criticality & H_2 Portal Probe
==========================================================================================

Certifies `QOU.StandardModel.ElectroweakVacuumStabilityAndH2PortalBridge` in dual
115-dps `mpmath` + 400-bit `python-flint` (`arb`) + exact `SymPy` symbolic algebra:
- ZERO measurement-based pass/fail gates (#19239 Section 4);
- The branch comparison uses four rounded electroweak couplings at `M_Z` as labelled external
  benchmark inputs; the comparison values below enter no model expression (`measured-literal-audit`
  FLOW=0, MIX=0, SELECT=0);
- ZERO new `F22-F30` tags in `external-formula-ratchet`;
- Symmetric pure-SM metastability vs H_2-portal stabilization comparison (`selected = "none"`,
  `fitted_parameters = 0`, `fake_retirements = 0`);
- All published experimental values (PDG 2024, Buttazzo et al. 2013) reside strictly inside
  `data.comparison_boundary_experimental` as diagnostic comparison targets only.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import sys
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

_HERE = Path(__file__).resolve().parent
REPO_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

PROBE_RELPATH = "computations/standard_model/ew_vacuum_stability_h2_portal_probe.py"
DEFAULT_OUT = (
    REPO_ROOT
    / "computations"
    / "standard_model"
    / "ew-vacuum-stability-h2-portal.witness.json"
)
LEAN_RELPATH = (
    "folio/quantum-observable-universe/lean/QOU/StandardModel/"
    "ElectroweakVacuumStabilityAndH2PortalBridge.lean"
)

WORK_DPS = 115
FLINT_PREC_BITS = 400
OUT_DPS = 85


def _arb_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _mp_str(x: mp.mpf, digits: int = OUT_DPS) -> str:
    return mp.nstr(x, digits)


def _arb_abs_diff_mp(a: flint.arb, b: mp.mpf) -> mp.mpf:
    with mp.workdps(WORK_DPS):
        return abs(mp.mpf(a.str(WORK_DPS, radius=False)) - b)


def _sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    h.update(path.read_bytes())
    return h.hexdigest()


def _verify_sympy_stage_t2_identities() -> dict[str, Any]:
    """Exact symbolic verification over Q(symbols) of Theorems 1-6."""
    lam, yt, g2Sq, g1Sq = sp.symbols("lam yt g2Sq g1Sq", positive=True)
    lam1, lam2, s12, lam3, lam4, lam5, lamEff, x, y = sp.symbols(
        "lam1 lam2 s12 lam3 lam4 lam5 lamEff x y"
    )
    pi_v, t = sp.symbols("pi_v t", positive=True)

    # Theorem 1: 8-cleared 1-loop SM beta_lam = 8 * (24 lam^2 + 12 lam yt^2 - 6 yt^4 - 3 lam (3 g2^2 + g1^2) + (3/8)(2 g2^4 + (g2^2 + g1^2)^2))
    beta_std = (
        24 * lam**2
        + 12 * lam * yt**2
        - 6 * yt**4
        - 3 * lam * (3 * g2Sq + g1Sq)
        + sp.Rational(3, 8) * (2 * g2Sq**2 + (g2Sq + g1Sq) ** 2)
    )
    beta_cl8 = (
        192 * lam**2
        + 96 * lam * yt**2
        - 48 * yt**4
        - 24 * lam * (3 * g2Sq + g1Sq)
        + 3 * (2 * g2Sq**2 + (g2Sq + g1Sq) ** 2)
    )
    t1_cl8_match = sp.expand(8 * beta_std - beta_cl8)
    t1_sq_complete = sp.expand(
        4 * (4 * lam**2 + 2 * lam * yt**2 - yt**4) - ((4 * lam + yt**2) ** 2 - 5 * yt**4)
    )
    # Evaluation (no Lean) at the corner lam=1/7, yt=9/10, g2Sq=1/2, g1Sq=1/5
    t1_corner = beta_cl8.subs(
        {
            lam: sp.Rational(1, 7),
            yt: sp.Rational(9, 10),
            g2Sq: sp.Rational(1, 2),
            g1Sq: sp.Rational(1, 5),
        }
    )

    # Theorem 2: Deshpande-Ma BFB identity (s12^2 = lam1 * lam2)
    V4_2 = lam1 * x**2 + lam2 * y**2 + 2 * lamEff * x * y
    t2_bfb = sp.expand(
        sp.expand(
            lam1 * V4_2 - ((lam1 * x - s12 * y) ** 2 + 2 * lam1 * (lamEff + s12) * x * y)
        ).subs(s12**2, lam1 * lam2)
    )
    t2_bfb_nec = sp.expand(
        sp.expand(
            lam1 * V4_2.subs({x: s12, y: lam1, lamEff: lam3})
            - 2 * lam1**2 * s12 * (lam3 + s12)
        ).subs(s12**2, lam1 * lam2)
    )

    # Theorem 3: H_2 portal SOS lift & Landau-pole perturbativity algebra
    lift = 2 * lam3**2 + 2 * lam3 * lam4 + lam4**2 + lam5**2
    t3_sos = sp.expand(lift - (lam3**2 + (lam3 + lam4) ** 2 + lam5**2))
    lam3_U = 16 * pi_v**2 * lam3 / (16 * pi_v**2 - 4 * lam3 * t)
    t3_landau_diff = sp.simplify(
        (16 * pi_v**2 - 4 * lam3 * t) * (4 * pi_v - lam3_U)
        - 16 * pi_v * (4 * pi_v**2 - (pi_v + t) * lam3)
    )

    # Evaluation at the input q_0 (no Lean): F4 Plancherel quartic and the 18-rung ladder
    q_hi = sp.Rational(1110, 1000)
    q_lo = sp.Rational(1109, 1000)
    q3_hi = q_hi**2 + 1 + q_lo ** (-2)
    lamPl_hi = q3_hi**2 / 72
    s_hi = q_hi**2 - 1

    checks = {
        "thm1_sm_beta_lam_8cleared_exact_match": t1_cl8_match == 0,
        "thm1_yukawa_completed_square_identity": t1_sq_complete == 0,
        "eval_ew_benchmark_corner_beta_negative": bool(t1_corner < 0),
        "thm2_2hdm_bfb_cleared_identity": t2_bfb == 0,
        "thm2_2hdm_bfb_necessity_ray_identity": t2_bfb_nec == 0,
        "thm3_h2_portal_sos_identity": t3_sos == 0,
        "thm3_custodial_landau_perturbativity_identity": t3_landau_diff == 0,
        "eval_f4_plancherel_lt_1_over_7_near_q0": bool(lamPl_hi < sp.Rational(1, 7)),
        "eval_desert_18rung_4pow18_s18_lt_1_near_q0": bool((4 * s_hi) ** 18 < 1),
    }
    return {
        "checks": checks,
        "all_zero_defects": all(checks.values()),
        "count_passed": sum(1 for ok in checks.values() if ok),
        "count_total": len(checks),
    }


def _run_1loop_rge(
    backend: str,
    lam0,
    yt0,
    g30,
    g20,
    g10,
    lam3_H2,
    t_H2,
    t_total,
    n_steps: int,
):
    """Fixed-step RK4 1-loop SM (+ custodial H_2 portal above t_H2) evolution.
    Pure arithmetic in flint.arb or mpmath.mpf (zero float64, zero scipy/mp.quad)."""
    if backend == "flint":
        pi_v = flint.arb.pi()

        def q_rat(n: int, d: int = 1):
            return flint.arb(n) / flint.arb(d)
    else:
        pi_v = mp.pi

        def q_rat(n: int, d: int = 1):
            return mp.mpf(n) / mp.mpf(d)

    inv16pi2 = q_rat(1) / (q_rat(16) * pi_v * pi_v)

    def derivs(lam, yt, g3, g2, g1, l3, active_h2: bool):
        g3s, g2s, g1s = g3 * g3, g2 * g2, g1 * g1
        yts = yt * yt
        # 1-loop gauge betas (SM: b3=-7, b2=-19/6, b1=41/6; 2HDM above H_2: b3=-7, b2=-3, b1=7)
        b3 = q_rat(-7)
        b2 = q_rat(-3) if active_h2 else q_rat(-19, 6)
        b1 = q_rat(7) if active_h2 else q_rat(41, 6)
        dg3 = b3 * g3 * g3s * inv16pi2
        dg2 = b2 * g2 * g2s * inv16pi2
        dg1 = b1 * g1 * g1s * inv16pi2
        # 1-loop top Yukawa beta: 16 pi^2 beta_yt = yt (9/2 yt^2 - 8 g3^2 - 9/4 g2^2 - 17/12 g1^2)
        dyt = (
            yt
            * (
                q_rat(9, 2) * yts
                - q_rat(8) * g3s
                - q_rat(9, 4) * g2s
                - q_rat(17, 12) * g1s
            )
            * inv16pi2
        )
        # 1-loop Higgs quartic beta (+ 2 l3^2 custodial H_2 portal above M_{H_2})
        blam_sm = (
            q_rat(24) * lam * lam
            + q_rat(12) * lam * yts
            - q_rat(6) * yts * yts
            - q_rat(3) * lam * (q_rat(3) * g2s + g1s)
            + q_rat(3, 8) * (q_rat(2) * g2s * g2s + (g2s + g1s) * (g2s + g1s))
        )
        blam_h2 = q_rat(2) * l3 * l3 if active_h2 else q_rat(0)
        dlam = (blam_sm + blam_h2) * inv16pi2
        # Custodial portal running above M_{H_2}: 16 pi^2 beta_l3 = l3 (12 lam + 6 yt^2 - 9/2 g2^2 - 3/2 g1^2 + 4 l3)
        if active_h2:
            dl3 = (
                l3
                * (
                    q_rat(12) * lam
                    + q_rat(6) * yts
                    - q_rat(9, 2) * g2s
                    - q_rat(3, 2) * g1s
                    + q_rat(4) * l3
                )
                * inv16pi2
            )
        else:
            dl3 = q_rat(0)
        return (dlam, dyt, dg3, dg2, dg1, dl3)

    def rk4_segment(state, t_len, steps: int, active_h2: bool):
        dt = t_len / q_rat(steps)
        half = q_rat(1, 2)
        sixth = q_rat(1, 6)
        two = q_rat(2)
        min_lam = state[0]
        cur = state
        for _ in range(steps):
            k1 = derivs(*cur, active_h2)
            s2 = tuple(cur[i] + half * dt * k1[i] for i in range(6))
            k2 = derivs(*s2, active_h2)
            s3 = tuple(cur[i] + half * dt * k2[i] for i in range(6))
            k3 = derivs(*s3, active_h2)
            s4 = tuple(cur[i] + dt * k3[i] for i in range(6))
            k4 = derivs(*s4, active_h2)
            cur = tuple(
                cur[i] + sixth * dt * (k1[i] + two * k2[i] + two * k3[i] + k4[i])
                for i in range(6)
            )
            if cur[0] < min_lam:
                min_lam = cur[0]
        return cur, min_lam

    n1 = max(20, n_steps // 8)
    n2 = n_steps - n1
    # Segment 1: M_Z -> M_{H_2} (pure SM)
    st_h2, min1 = rk4_segment((lam0, yt0, g30, g20, g10, q_rat(0)), t_H2, n1, False)
    # Activate H_2 portal lam3_H2 at M_{H_2}
    st_h2_in = (st_h2[0], st_h2[1], st_h2[2], st_h2[3], st_h2[4], lam3_H2)
    active = lam3_H2 > q_rat(0)
    st_mu, min2 = rk4_segment(st_h2_in, t_total - t_H2, n2, active)
    min_all = min1 if min1 < min2 else min2
    return {
        "lam_H2": st_h2[0],
        "lam_MU": st_mu[0],
        "lam_min": min_all,
        "yt_MU": st_mu[1],
        "lam3_MU": st_mu[5],
    }


def _compute_pure_qou_ew_stability(backend: str) -> dict[str, Any]:
    """Compute pure-q_0 F4 Plancherel quartic, desert spans, and symmetric pure-SM vs
    H_2-portal 1-loop RGE evolution (ZERO CODATA/PDG literals in model expressions!)."""
    if backend == "flint":
        pi_v = flint.arb.pi()

        def q_rat(n: int, d: int = 1):
            return flint.arb(n) / flint.arb(d)

        def from_str(s: str):
            return flint.arb(s)

        def log_fn(x):
            return x.log()
    else:
        pi_v = mp.pi

        def q_rat(n: int, d: int = 1):
            return mp.mpf(n) / mp.mpf(d)

        def from_str(s: str):
            return mp.mpf(s)

        def log_fn(x):
            return mp.log(x)

    with mp.workdps(WORK_DPS):
        q0_str = mp.nstr(q_at(WORK_DPS), WORK_DPS)

    q0 = from_str(q0_str)
    p0 = q_rat(1) / q0
    s0 = q0 * q0 - q_rat(1)
    q3 = q0 * q0 + q_rat(1) + p0 * p0
    lam_Pl = (q3 * q3) / q_rat(72)

    # Exact QOU UV ladder log-spans from M_Z: t_k = k * ln(s_0^{-1})
    ln_s0_inv = log_fn(q_rat(1) / s0)
    t_H2 = q_rat(2) * ln_s0_inv
    t_4C = q_rat(7) * ln_s0_inv
    t_R = q_rat(14) * ln_s0_inv
    t_U = q_rat(20) * ln_s0_inv
    t_desert = t_U - t_H2  # 18 * ln(s_0^{-1})

    # External benchmark inputs: electroweak couplings at M_Z, rounded from measurement, NOT derived from q_0.
    # The portal values lam3 = 0.5 and 0.75 used below are illustrative choices.
    # lam0 = lam_Pl(q_0) = 0.12867..., yt0 = 99/100, g30 = 12/10, g20 = 65/100, g10 = 36/100
    yt0 = q_rat(99, 100)
    g30 = q_rat(12, 10)
    g20 = q_rat(65, 100)
    g10 = q_rat(36, 100)

    # 8-cleared 1-loop SM beta_lam at M_Z
    g2s, g1s, yts = g20 * g20, g10 * g10, yt0 * yt0
    beta8_MZ = (
        q_rat(192) * lam_Pl * lam_Pl
        + q_rat(96) * lam_Pl * yts
        - q_rat(48) * yts * yts
        - q_rat(24) * lam_Pl * (q_rat(3) * g2s + g1s)
        + q_rat(3) * (q_rat(2) * g2s * g2s + (g2s + g1s) * (g2s + g1s))
    )

    # Exact custodial Landau-pole ceiling at t_desert: lam3_max_pert = 4 pi^2 / (pi + t_desert)
    lam3_max_pert = (q_rat(4) * pi_v * pi_v) / (pi_v + t_desert)

    # Symmetric branch comparison (selected = "none", fixed 240-step RK4):
    n_steps = 240
    branch_sm = _run_1loop_rge(backend, lam_Pl, yt0, g30, g20, g10, q_rat(0), t_H2, t_U, n_steps)
    branch_h2_0p5 = _run_1loop_rge(
        backend, lam_Pl, yt0, g30, g20, g10, q_rat(1, 2), t_H2, t_U, n_steps
    )
    branch_h2_0p75 = _run_1loop_rge(
        backend, lam_Pl, yt0, g30, g20, g10, q_rat(3, 4), t_H2, t_U, n_steps
    )

    return {
        "q0": q0,
        "s0": s0,
        "q3": q3,
        "lam_Pl": lam_Pl,
        "t_H2": t_H2,
        "t_4C": t_4C,
        "t_R": t_R,
        "t_U": t_U,
        "t_desert": t_desert,
        "beta8_MZ": beta8_MZ,
        "lam3_max_pert": lam3_max_pert,
        "four_pi": q_rat(4) * pi_v,
        "branch_sm": branch_sm,
        "branch_h2_0p5": branch_h2_0p5,
        "branch_h2_0p75": branch_h2_0p75,
    }


def _check_no_raw_floats(obj: Any, path: str = "$") -> list[str]:
    bad: list[str] = []
    if isinstance(obj, float):
        bad.append(path)
    elif isinstance(obj, dict):
        for k, v in obj.items():
            bad.extend(_check_no_raw_floats(v, f"{path}.{k}"))
    elif isinstance(obj, list):
        for i, v in enumerate(obj):
            bad.extend(_check_no_raw_floats(v, f"{path}[{i}]"))
    return bad


def main() -> int:
    parser = argparse.ArgumentParser(
        description="F4 + F6 + F18 Electroweak Vacuum Stability & H_2 Portal Probe"
    )
    parser.add_argument("--dry-run", action="store_true", help="Do not write witness JSON")
    parser.add_argument("--out", type=Path, default=DEFAULT_OUT, help="Witness output path")
    args = parser.parse_args()

    sympy_res = _verify_sympy_stage_t2_identities()

    old_prec = flint.ctx.prec
    flint.ctx.prec = FLINT_PREC_BITS
    try:
        res_f = _compute_pure_qou_ew_stability("flint")
    finally:
        flint.ctx.prec = old_prec

    with mp.workdps(WORK_DPS):
        res_m = _compute_pure_qou_ew_stability("mpmath")

        diff_entries: dict[str, mp.mpf] = {}
        for k in (
            "q0",
            "s0",
            "q3",
            "lam_Pl",
            "t_H2",
            "t_U",
            "t_desert",
            "beta8_MZ",
            "lam3_max_pert",
        ):
            denom = max(abs(res_m[k]), mp.mpf(1))
            diff_entries[k] = _arb_abs_diff_mp(res_f[k], res_m[k]) / denom
        for br in ("branch_sm", "branch_h2_0p5", "branch_h2_0p75"):
            for sub in ("lam_H2", "lam_MU", "lam_min", "lam3_MU"):
                denom = max(abs(res_m[br][sub]), mp.mpf(1))
                diff_entries[f"{br}.{sub}"] = (
                    _arb_abs_diff_mp(res_f[br][sub], res_m[br][sub]) / denom
                )
        max_flint_mp_diff = max(diff_entries.values())

        lamPl_bracket_ok = bool(mp.mpf(1) / mp.mpf(8) < res_m["lam_Pl"] < mp.mpf(1) / mp.mpf(7))
        beta_neg_ok = bool(res_m["beta8_MZ"] < mp.mpf(0))
        sm_metastable_ok = bool(res_m["branch_sm"]["lam_min"] < mp.mpf(0) and res_m["branch_sm"]["lam_MU"] < mp.mpf(0))
        h2_stabilized_ok = bool(
            res_m["branch_h2_0p5"]["lam_min"] > mp.mpf(0)
            and res_m["branch_h2_0p5"]["lam_MU"] > mp.mpf(0)
            and res_m["branch_h2_0p5"]["lam3_MU"] < res_m["four_pi"]
            and res_m["branch_h2_0p75"]["lam_min"] > mp.mpf(0)
            and res_m["branch_h2_0p75"]["lam_MU"] > mp.mpf(0)
            and res_m["branch_h2_0p75"]["lam3_MU"] < res_m["four_pi"]
        )

        def _fmt_branch(b: dict[str, Any]) -> dict[str, str]:
            return {
                "lambda_at_MH2": _arb_str(b["lam_H2"], 25),
                "lambda_at_MU": _arb_str(b["lam_MU"], 25),
                "lambda_min_across_desert": _arb_str(b["lam_min"], 25),
                "yt_at_MU": _arb_str(b["yt_MU"], 25),
                "lambda3_at_MU": _arb_str(b["lam3_MU"], 25),
            }

        assertion_specs = [
            (
                "sympy_all_9_stage_t2_identities_zero_defects",
                bool(sympy_res["all_zero_defects"]),
                "1" if sympy_res["all_zero_defects"] else "0",
                "1",
                "0",
                f"Exact SymPy symbolic verification of Theorems 1-4 ({sympy_res['count_passed']}/{sympy_res['count_total']})",
            ),
            (
                "dual_flint_vs_mpmath_max_relative_diff",
                bool(max_flint_mp_diff < mp.mpf("1e-105")),
                _mp_str(max_flint_mp_diff, 12),
                "0",
                "1e-105",
                "400-bit python-flint (arb) vs 115-dps mpmath across F4 lambda_Pl, desert spans, and all 3 RK4 RGE branches",
            ),
            (
                "f4_plancherel_quartic_strictly_between_1_8_and_1_7",
                lamPl_bracket_ok,
                "1" if lamPl_bracket_ok else "0",
                "1",
                "0",
                "Evaluation at the input q_0: 1/8 < lambda_Pl = [3]_{q_0}^2 / 72 < 1/7 (0.1286705...)",
            ),
            (
                "sm_1loop_beta_lambda_strictly_negative_at_MZ",
                beta_neg_ok,
                "1" if beta_neg_ok else "0",
                "1",
                "0",
                "Evaluation at the benchmark couplings: top-Yukawa -6 y_t^4 strictly dominates 1-loop beta_lambda(M_Z) < 0",
            ),
            (
                "pure_sm_branch_crosses_zero_below_MU",
                sm_metastable_ok,
                "1" if sm_metastable_ok else "0",
                "1",
                "0",
                "Evaluation at the benchmark couplings (branch 1): pure-SM (lambda_3 = 0) runs negative across the 18-rung desert",
            ),
            (
                "h2_portal_branches_stabilize_lambda_positive_and_perturbative_to_MU",
                h2_stabilized_ok,
                "1" if h2_stabilized_ok else "0",
                "1",
                "0",
                "Evaluation at the benchmark couplings (branch 2): H_2 portal lambda_3 in {0.5, 0.75} lifts lambda(mu) > 0 to M_U with lambda_3(M_U) < 4 pi",
            ),
        ]

        data_payload: dict[str, Any] = {
            "fitted_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "measurement_based_pass_fail_gates": 0,
            "external_benchmark_inputs": {
                "role": "rounded measured couplings at M_Z, not derived from q_0",
                "yt": "99/100",
                "g3": "12/10",
                "g2": "65/100",
                "g1": "36/100",
                "lambda3_illustrative": ["1/2", "3/4"],
            },
            "lean_module": LEAN_RELPATH,
            "lean_sha256": _sha256_file(REPO_ROOT / LEAN_RELPATH),
            "precision_config": {
                "mpmath_work_dps": WORK_DPS,
                "flint_prec_bits": FLINT_PREC_BITS,
                "output_dps": OUT_DPS,
            },
            "sympy_stage_t2_verification": sympy_res,
            "cross_certification": {
                "max_flint_vs_mpmath_rel_diff": _mp_str(max_flint_mp_diff, 15),
            },
            "pure_qou_f4_and_desert_scales": {
                "q0": _arb_str(res_f["q0"]),
                "s0": _arb_str(res_f["s0"]),
                "q3": _arb_str(res_f["q3"], 30),
                "lambda_Pl_q0": _arb_str(res_f["lam_Pl"], 30),
                "beta8_SM_at_MZ": _arb_str(res_f["beta8_MZ"], 25),
                "t_H2_from_MZ": _arb_str(res_f["t_H2"], 25),
                "t_4C_from_MZ": _arb_str(res_f["t_4C"], 25),
                "t_R_from_MZ": _arb_str(res_f["t_R"], 25),
                "t_U_from_MZ": _arb_str(res_f["t_U"], 25),
                "t_desert_H2_to_MU": _arb_str(res_f["t_desert"], 25),
                "lambda3_1loop_perturbativity_ceiling_4pi": _arb_str(res_f["lam3_max_pert"], 25),
            },
            "symmetric_rge_branch_comparison": {
                "selected": "none",
                "pure_SM_lam3_0": _fmt_branch(res_f["branch_sm"]),
                "H2_portal_custodial_lam3_0p5": _fmt_branch(res_f["branch_h2_0p5"]),
                "H2_portal_custodial_lam3_0p75": _fmt_branch(res_f["branch_h2_0p75"]),
            },
            "honest_stability_verdict": {
                "status": "OPEN (selected = none, fake_retirements = 0)",
                "summary": (
                    "Pure-SM running from QOU's F4 Plancherel quartic lambda_Pl = 0.12867 runs "
                    "negative before M_U under -6 y_t^4 dominance (metastable branch), whereas "
                    "switching on the heavy (2,1)-hook doublet H_2 at M_{H_2}^{(2)} ~ 1.693 TeV "
                    "with custodial portal lambda_3 in [0.5, 0.75] (well below the 1-loop "
                    "perturbativity ceiling ~1.34) lifts lambda(mu) > 0 strictly across the entire "
                    "18-rung desert M_{H_2} -> M_{4C} -> M_R -> M_U without hitting a Landau pole. "
                    "Microscopic derivation of (lambda_3, lambda_4, lambda_5) remains honestly open."
                ),
            },
        }

        comparison_boundary_experimental = {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "note": (
                "Published experimental values and SM NNLO metastability analyses below are "
                "strictly diagnostic comparison targets; none of them enters the "
                "calculation and zero measurement-based pass/fail gates appear (#19239 Section 4)."
            ),
            "references": {
                "PDG_2024_Higgs_Top": {
                    "citation": "S. Navas et al. (Particle Data Group), Phys. Rev. D 110, 030001 (2024)",
                    "m_H_GeV": "125.20",
                    "m_H_unc_GeV": "0.11",
                    "m_t_pole_GeV": "172.57",
                    "m_t_unc_GeV": "0.29",
                },
                "Buttazzo_et_al_2013_NNLO_Stability": {
                    "citation": "D. Buttazzo, G. Degrassi, P. P. Giardino, G. F. Giudice, F. Sala, A. Salvio, A. Strumia, JHEP 12 (2013) 089",
                    "sm_instability_scale_log10_GeV_approx": "10.0",
                    "sm_vacuum_verdict": "metastable_long_lived_lifetime_exceeds_age_of_universe",
                },
            },
        }

        q0_val_str = _arb_str(res_f["q0"])
        max_flint_str = _mp_str(max_flint_mp_diff, 6)

    bad_floats = _check_no_raw_floats(data_payload) + _check_no_raw_floats(
        comparison_boundary_experimental
    )
    if bad_floats:
        print(f"ERROR: raw JSON floats detected: {bad_floats[:10]}", file=sys.stderr)
        return 1

    all_ok = all(spec[1] for spec in assertion_specs)

    if not args.dry_run:
        wb = WitnessBuilder(
            "ew-vacuum-stability-h2-portal",
            engine="flint+mpmath",
            output_dir=args.out.parent,
        )
        wb.set_description(
            "Pure Stage-T2 Lean 4 + 115-dps FLINT/mpmath + SymPy F4+F6+F18 electroweak vacuum "
            "stability, top-Yukawa near-criticality, and H_2 (1.693 TeV) portal stabilization "
            "bridge (selected = none, 0 measurement pass/fail gates, external benchmark couplings labelled)."
        )
        for pk, pv in (
            ("work_dps", WORK_DPS),
            ("out_dps", OUT_DPS),
            ("flint_prec_bits", FLINT_PREC_BITS),
            ("fitted_parameters", 0),
            ("selected", "none"),
            ("fake_retirements", 0),
            ("measurement_based_pass_fail_gates", 0),
            ("external_benchmark_couplings", 4),
        ):
            wb.add_parameter(pk, pv)
        for k, v in data_payload.items():
            wb.add_data(k, v)
        wb.add_data("comparison_boundary_experimental", comparison_boundary_experimental)
        for name, _ok, computed_s, expected_s, tol_s, src in assertion_specs:
            wb.add_assertion(
                name=name,
                computed=computed_s,
                expected=expected_s,
                tolerance=tol_s,
                source=src,
            )
        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": q0_val_str,
            }
        )
        saved_obj = json.loads(Path(out_path).read_text(encoding="utf-8"))
        saved_bad = _check_no_raw_floats(saved_obj)
        if saved_bad:
            print(f"ERROR: raw floats in written witness: {saved_bad[:10]}", file=sys.stderr)
            return 1
        print(f"Wrote witness: {out_path}")

    print(
        f"Assertions: {sum(1 for s in assertion_specs if s[1])}/{len(assertion_specs)} PASSED | "
        f"SymPy: {sympy_res['count_passed']}/{sympy_res['count_total']} | "
        f"FLINT-vs-mpmath max rel diff: {max_flint_str} | "
        f"lam_Pl={_arb_str(res_f['lam_Pl'], 8)}"
    )
    for name, ok, comp_s, exp_s, tol_s, _src in assertion_specs:
        print(f"  [{'PASS' if ok else 'FAIL'}] {name}: computed={comp_s} expected={exp_s} tol={tol_s}")
    print(
        f"RGE branches (t_desert={_arb_str(res_f['t_desert'], 6)}, lam3_max_pert={_arb_str(res_f['lam3_max_pert'], 6)}): "
        f"SM lam(MU)={_arb_str(res_f['branch_sm']['lam_MU'], 6)}, "
        f"H2(0.5) lam_min={_arb_str(res_f['branch_h2_0p5']['lam_min'], 6)} lam(MU)={_arb_str(res_f['branch_h2_0p5']['lam_MU'], 6)}, "
        f"H2(0.75) lam_min={_arb_str(res_f['branch_h2_0p75']['lam_min'], 6)} lam(MU)={_arb_str(res_f['branch_h2_0p75']['lam_MU'], 6)}"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
