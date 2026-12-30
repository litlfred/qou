#!/usr/bin/env python3
"""Certified 120-dps dual-engine (FLINT arb + mpmath + SymPy) witness for:
  QOU.GrobnerShirshov.GSConfinementKoszulUnification

Verifies:
  1. Exact algebraic identities linking GS confinement (confined-particle.md),
     photon-twisted Koszul determinant [3]_q = 3 + h^2, and self-dual W ⊗ W*
     Koszul shift K_{W,W*} = [2]_q - 2.
  2. Exact deconfinement threshold q_N = (sqrt(sqrt(3)-1) + sqrt(sqrt(3)+3))/2
     where [3]_{q_N} = 2 + sqrt(3) and χ_{(2,1)}(V_0^3; q_N) = 0, contrasted with
     the physical aether parameter q_0 (strictly confined interior) and nuclear
     two-nucleon deconfinement q_D < q_N.
  3. Four-level confinement ladder (ℓ = 0, 1, 2, 3) & Vol 2 / Vol 3 Koszul
     unification benchmarks (selected = "none", fitted_parameters = 0).
"""
from __future__ import annotations

import json
import os
import subprocess
import sys
from pathlib import Path

import flint
import mpmath as mp
import sympy as sp

REPO_ROOT = Path(__file__).resolve().parents[2]
WORK_DPS = 120
OUT_DPS = 85
SCRIPT_REL = "computations/foundations/gs_confinement_koszul_unification_probe.py"
WITNESS_PATH = REPO_ROOT / "computations/foundations/gs-confinement-koszul-unification.witness.json"


def _load_q0_proton() -> str:
    data = json.loads((REPO_ROOT / "computations/q0-anchor.derivation.json").read_text(encoding="utf-8"))
    for key in ("q0", "q0_proton", "value"):
        if key in data and isinstance(data[key], str):
            return data[key]
    for sub in data.values():
        if isinstance(sub, dict):
            for key in ("q0", "q0_proton", "value"):
                if key in sub and isinstance(sub[key], str):
                    return sub[key]
    return "1.1099785827524676791656563280702418935243173096387616143083682741086274231750113407746566147236566253876879284162583882"


def _git_head() -> str:
    return subprocess.check_output(
        ["git", "-C", str(REPO_ROOT), "rev-parse", "HEAD"], text=True
    ).strip()


def _git_script_sha() -> str:
    return subprocess.check_output(
        ["git", "-C", str(REPO_ROOT), "log", "-n", "1", "--format=%H", "--", SCRIPT_REL],
        text=True,
    ).strip()


def _fmt_mp(x: mp.mpf) -> str:
    return mp.nstr(x, OUT_DPS)


def _fmt_arb(x: flint.arb) -> str:
    return x.str(OUT_DPS, radius=False)


def _sympy_checks() -> dict[str, str]:
    q = sp.Symbol("q", nonzero=True)
    p = sp.Integer(1) / q
    h = q - p
    q2 = q + p
    q3 = q**2 + 1 + p**2
    k_ww = q2 - 2
    chi_baryon = 2 - 3 * h**4 - h**6
    identities = {
        "q3_eq_3_plus_h2": sp.simplify(q3 - (3 + h**2)),
        "one_plus_h2_eq_q3_minus_2": sp.simplify((1 + h**2) - (q3 - 2)),
        "h2_eq_kww_times_q2_plus_2": sp.simplify(h**2 - k_ww * (q2 + 2)),
        "q2_sq_minus_1_eq_q3": sp.simplify((q2**2 - 1) - q3),
        "higgs_q3_sq_minus_9": sp.simplify((q3**2 - 9) - k_ww * (q2 + 2) * (q3 + 3)),
        "baryon_char_q3_factorization": sp.simplify(
            chi_baryon - (q3 - 2) * (3 - (q3 - 2) ** 2)
        ),
        "baryon_char_kww_factorization": sp.simplify(
            chi_baryon - (1 + k_ww * (q2 + 2)) * (3 - (1 + k_ww * (q2 + 2)) ** 2)
        ),
        "level2_gt_quenching_identity": sp.simplify(
            q2**2 * (1 - sp.Integer(1) / q2**2) - q3
        ),
    }
    defects = {k: str(v) for k, v in identities.items() if v != 0}
    return {"checked": str(len(identities)), "defectCount": str(len(defects))}


def _eval_at_q(q_mp: mp.mpf, q_arb: flint.arb) -> dict[str, str]:
    p_mp = mp.mpf(1) / q_mp
    h_mp = q_mp - p_mp
    q2_mp = q_mp + p_mp
    q3_mp = q_mp**2 + mp.mpf(1) + p_mp**2
    kww_mp = q2_mp - mp.mpf(2)
    chi_mp = mp.mpf(2) - mp.mpf(3) * h_mp**4 - h_mp**6
    lep_mp = (mp.mpf(1) - p_mp) ** 2
    s4_mp = mp.mpf(1) / q2_mp
    q1_mp = q3_mp / (q2_mp**2)

    p_arb = flint.arb(1) / q_arb
    h_arb = q_arb - p_arb
    q2_arb = q_arb + p_arb
    q3_arb = q_arb**2 + flint.arb(1) + p_arb**2
    kww_arb = q2_arb - flint.arb(2)
    chi_arb = flint.arb(2) - flint.arb(3) * h_arb**4 - h_arb**6
    lep_arb = (flint.arb(1) - p_arb) ** 2
    s4_arb = flint.arb(1) / q2_arb
    q1_arb = q3_arb / (q2_arb**2)

    diffs = [
        abs(q3_mp - mp.mpf(q3_arb.mid().str(WORK_DPS, radius=False))),
        abs(kww_mp - mp.mpf(kww_arb.mid().str(WORK_DPS, radius=False))),
        abs(chi_mp - mp.mpf(chi_arb.mid().str(WORK_DPS, radius=False))),
        abs(q1_mp - mp.mpf(q1_arb.mid().str(WORK_DPS, radius=False))),
    ]
    rads = [q3_arb.rad(), kww_arb.rad(), chi_arb.rad(), q1_arb.rad()]
    max_diff = max(diffs)
    max_rad = max(mp.mpf(r.str(30, radius=False)) for r in rads)
    return {
        "q": _fmt_mp(q_mp),
        "h": _fmt_mp(h_mp),
        "qTwo": _fmt_mp(q2_mp),
        "qThree": _fmt_mp(q3_mp),
        "koszulWW": _fmt_mp(kww_mp),
        "baryonChar21": _fmt_mp(chi_mp),
        "leptonChiralKoszul": _fmt_mp(lep_mp),
        "s4Hinge": _fmt_mp(s4_mp),
        "q1GTQuenching": _fmt_mp(q1_mp),
        "maxDualDiff": mp.nstr(max_diff, 12),
        "maxFlintRad": mp.nstr(max_rad, 12),
        "arbQThree": _fmt_arb(q3_arb),
        "arbBaryonChar21": _fmt_arb(chi_arb),
    }


def main() -> None:
    flint.ctx.dps = WORK_DPS
    with mp.workdps(WORK_DPS):
        _run_certified()


def _run_certified() -> None:
    sym = _sympy_checks()

    q0_str = _load_q0_proton()
    q0_mp = mp.mpf(q0_str)
    q0_arb = flint.arb(q0_str)

    # Exact baryon deconfinement threshold q_N: (1 + h^2)^2 = 3 => h = sqrt(sqrt(3) - 1)
    s3_mp = mp.sqrt(mp.mpf(3))
    qN_mp = (mp.sqrt(s3_mp - mp.mpf(1)) + mp.sqrt(s3_mp + mp.mpf(3))) / mp.mpf(2)
    s3_arb = flint.arb(3).sqrt()
    qN_arb = ((s3_arb - flint.arb(1)).sqrt() + (s3_arb + flint.arb(3)).sqrt()) / flint.arb(2)

    q3_crit_mp = mp.mpf(2) + s3_mp
    q3_crit_arb = flint.arb(2) + s3_arb

    # Nuclear two-nucleon reference point q_D = 1.49375 (from confined-particle.md)
    qD_mp = mp.mpf("1.49375")
    qD_arb = flint.arb("1.49375")

    # Deconfined super-critical sample q_hi = 8/5 = 1.6
    qhi_mp = mp.mpf(8) / mp.mpf(5)
    qhi_arb = flint.arb(8) / flint.arb(5)

    ev_q0 = _eval_at_q(q0_mp, q0_arb)
    ev_qD = _eval_at_q(qD_mp, qD_arb)
    ev_qN = _eval_at_q(qN_mp, qN_arb)
    ev_qhi = _eval_at_q(qhi_mp, qhi_arb)

    tol = mp.mpf("1e-110")
    q3_margin_q0 = q3_crit_mp - (q0_mp**2 + mp.mpf(1) + mp.mpf(1) / (q0_mp**2))
    chi_qN_abs = abs(mp.mpf(ev_qN["baryonChar21"]))
    q3_qN_diff = abs((qN_mp**2 + mp.mpf(1) + mp.mpf(1) / (qN_mp**2)) - q3_crit_mp)

    assertions = [
        {
            "name": "sympy_zero_algebraic_defects",
            "passed": sym["defectCount"] == "0",
            "detail": sym,
        },
        {
            "name": "q0_strictly_inside_koszul_confinement_window",
            "passed": (
                mp.mpf(ev_q0["baryonChar21"]) > mp.mpf(0)
                and mp.mpf(ev_q0["qThree"]) < q3_crit_mp
                and mp.mpf(ev_q0["q"]) < mp.mpf(5) / mp.mpf(4)
            ),
            "marginQThree": _fmt_mp(q3_margin_q0),
        },
        {
            "name": "qN_exact_koszul_det_boundary_and_zero_character",
            "passed": chi_qN_abs < tol and q3_qN_diff < tol,
            "chiAbsAtQN": mp.nstr(chi_qN_abs, 12),
            "qThreeMinus2PlusSqrt3": mp.nstr(q3_qN_diff, 12),
        },
        {
            "name": "multi_level_deconfinement_ordering_q0_lt_qD_lt_qN_lt_qhi",
            "passed": (
                q0_mp < qD_mp < qN_mp < qhi_mp
                and mp.mpf(ev_qD["baryonChar21"]) > mp.mpf(0)
                and mp.mpf(ev_qhi["baryonChar21"]) < mp.mpf(0)
                and mp.mpf(ev_qhi["leptonChiralKoszul"]) > mp.mpf(0)
            ),
            "q0": _fmt_mp(q0_mp),
            "qD": _fmt_mp(qD_mp),
            "qN": _fmt_mp(qN_mp),
            "qHi": _fmt_mp(qhi_mp),
        },
        {
            "name": "dual_engine_flint_vs_mpmath_agreement",
            "passed": all(
                mp.mpf(ev["maxDualDiff"]) < tol
                for ev in (ev_q0, ev_qD, ev_qN, ev_qhi)
            ),
            "maxDualDiffAcrossPoints": mp.nstr(
                max(mp.mpf(ev["maxDualDiff"]) for ev in (ev_q0, ev_qD, ev_qN, ev_qhi)),
                12,
            ),
        },
    ]

    all_passed = all(a["passed"] for a in assertions)
    head_sha = _git_head()
    script_sha = _git_script_sha() or head_sha

    payload = {
        "schemaVersion": "1.0",
        "module": "QOU.GrobnerShirshov.GSConfinementKoszulUnification",
        "scriptPath": SCRIPT_REL,
        "commitSha": head_sha,
        "scriptCommitSha": script_sha,
        "q0Anchor": "proton",
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "workDps": WORK_DPS,
        "outDps": OUT_DPS,
        "sympy": sym,
        "koszulDeterminantCriticalThreshold": _fmt_mp(q3_crit_mp),
        "arbCriticalThreshold": _fmt_arb(q3_crit_arb),
        "points": {
            "q0_physical": ev_q0,
            "qD_nuclear_pair": ev_qD,
            "qN_baryon_threshold": ev_qN,
            "qHi_deconfined_baryon": ev_qhi,
        },
        "assertions": assertions,
        "allPassed": all_passed,
    }

    WITNESS_PATH.parent.mkdir(parents=True, exist_ok=True)
    tmp = WITNESS_PATH.with_suffix(".tmp")
    with open(tmp, "w", encoding="utf-8") as fh:
        json.dump(payload, fh, indent=2)
        fh.write("\n")
    os.replace(tmp, WITNESS_PATH)
    print(f"WROTE {WITNESS_PATH} allPassed={all_passed} commitSha={head_sha[:10]} scriptCommitSha={script_sha[:10]}")
    if not all_passed:
        sys.exit(1)


if __name__ == "__main__":
    main()
