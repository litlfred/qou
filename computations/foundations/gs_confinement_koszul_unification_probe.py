#!/usr/bin/env python3
"""Certified 120-dps dual-engine (FLINT arb + mpmath + SymPy) witness for GSConfinementKoszulUnification.

Paper reference: thm:gs-confinement-character-and-koszul-determinant-unification
                 rem:gs-confinement-character-and-koszul-determinant-comparison
Lean module:     QOU.GrobnerShirshov.GSConfinementKoszulUnification

Verifies:
  1. Exact algebraic identities linking GS confinement (confined-particle.md),
     spin-1 quantum integer / Koszul determinant [3]_q = 3 + h^2, and self-dual
     Koszul shift K_{W,W*} = [2]_q - 2.
  2. Exact deconfinement threshold q_N = (sqrt(sqrt(3)-1) + sqrt(sqrt(3)+3))/2
     where [3]_{q_N} = 2 + sqrt(3) and chi_{(2,1)}(V_0^3; q_N) = 0, contrasted with
     the canonical proton-anchored aether parameter q_0 (strictly confined interior)
     and nuclear two-nucleon deconfinement q_D < q_N.
  3. Four-level confinement ladder (l = 0, 1, 2, 3) & Vol IB / Vol III Koszul
     unification benchmarks (selected = "none", fitted_parameters = 0).
"""
from __future__ import annotations

import sys
from pathlib import Path
from typing import Dict

import flint
import mpmath as mp
import sympy as sp

REPO_ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "tools" / "qou-substrate" / "python"))
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 120
OUT_DPS = 85

StrMap = Dict[str, str]


def _fmt_mp(x: mp.mpf) -> str:
    return fmt(x, dps=OUT_DPS)


def _fmt_arb(x: flint.arb) -> str:
    return x.str(OUT_DPS, radius=False)


def _sympy_checks() -> StrMap:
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


def _eval_at_q(q_mp: mp.mpf, q_arb: flint.arb) -> StrMap:
    p_mp = mp.mpf(1) / q_mp
    h_mp = q_mp - p_mp
    q2_mp = q_mp + p_mp
    q3_mp = q_mp**2 + mp.mpf(1) + p_mp**2
    kww_mp = q2_mp - mp.mpf(2)
    step_char_mp = -(q3_mp - mp.mpf(2))
    chi_mp = mp.mpf(2) - mp.mpf(3) * h_mp**4 - h_mp**6
    lep_mp = (mp.mpf(1) - p_mp) ** 2
    s4_mp = mp.mpf(1) / q2_mp
    c_ov_mp = s4_mp**2
    q1_mp = q3_mp / (q2_mp**2)
    q3_sq_m9_mp = q3_mp**2 - mp.mpf(9)
    one_plus_kww_mp = mp.mpf(1) + kww_mp

    p_arb = flint.arb(1) / q_arb
    h_arb = q_arb - p_arb
    q2_arb = q_arb + p_arb
    q3_arb = q_arb**2 + flint.arb(1) + p_arb**2
    kww_arb = q2_arb - flint.arb(2)
    chi_arb = flint.arb(2) - flint.arb(3) * h_arb**4 - h_arb**6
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
        "qThreeSqMinus9": _fmt_mp(q3_sq_m9_mp),
        "koszulWW": _fmt_mp(kww_mp),
        "onePlusKoszulWW": _fmt_mp(one_plus_kww_mp),
        "borromeanStepChar21": _fmt_mp(step_char_mp),
        "baryonChar21": _fmt_mp(chi_mp),
        "leptonChiralKoszul": _fmt_mp(lep_mp),
        "s4Hinge": _fmt_mp(s4_mp),
        "cOverlap": _fmt_mp(c_ov_mp),
        "q1GTQuenching": _fmt_mp(q1_mp),
        "maxDualDiff": mp.nstr(max_diff, 12),
        "maxFlintRad": mp.nstr(max_rad, 12),
        "arbQThree": _fmt_arb(q3_arb),
        "arbBaryonChar21": _fmt_arb(chi_arb),
    }


def _run_certified() -> None:
    sym = _sympy_checks()
    defect_cnt = int(sym["defectCount"])

    q0_mp = q_at(WORK_DPS)
    q0_str = mp.nstr(q0_mp, WORK_DPS)
    q0_arb = flint.arb(q0_str)

    s3_mp = mp.sqrt(mp.mpf(3))
    qN_mp = (mp.sqrt(s3_mp - mp.mpf(1)) + mp.sqrt(s3_mp + mp.mpf(3))) / mp.mpf(2)
    s3_arb = flint.arb(3).sqrt()
    qN_arb = ((s3_arb - flint.arb(1)).sqrt() + (s3_arb + flint.arb(3)).sqrt()) / flint.arb(2)

    q3_crit_mp = mp.mpf(2) + s3_mp
    q3_crit_arb = flint.arb(2) + s3_arb

    qD_mp = mp.mpf("1.49375")
    qD_arb = flint.arb("1.49375")

    qhi_mp = mp.mpf(8) / mp.mpf(5)
    qhi_arb = flint.arb(8) / flint.arb(5)

    ev_q0 = _eval_at_q(q0_mp, q0_arb)
    ev_qD = _eval_at_q(qD_mp, qD_arb)
    ev_qN = _eval_at_q(qN_mp, qN_arb)
    ev_qhi = _eval_at_q(qhi_mp, qhi_arb)

    q3_margin_q0 = q3_crit_mp - (q0_mp**2 + mp.mpf(1) + mp.mpf(1) / (q0_mp**2))
    chi_qN_abs = abs(mp.mpf(ev_qN["baryonChar21"]))
    q3_qN_diff = abs((qN_mp**2 + mp.mpf(1) + mp.mpf(1) / (qN_mp**2)) - q3_crit_mp)
    max_dual_diff = max(mp.mpf(ev["maxDualDiff"]) for ev in (ev_q0, ev_qD, ev_qN, ev_qhi))

    ordering_checks = [
        q0_mp < qD_mp,
        qD_mp < qN_mp,
        qN_mp < qhi_mp,
        mp.mpf(ev_q0["baryonChar21"]) > mp.mpf(0),
        mp.mpf(ev_qD["baryonChar21"]) > mp.mpf(0),
        mp.mpf(ev_qhi["baryonChar21"]) < mp.mpf(0),
        mp.mpf(ev_qhi["leptonChiralKoszul"]) > mp.mpf(0),
    ]
    ordering_passed_cnt = sum(1 for flag in ordering_checks if flag)

    wb = WitnessBuilder(
        "gs-confinement-koszul-unification",
        engine="flint+mpmath",
        output_dir=REPO_ROOT / "computations" / "foundations",
    )
    wb.set_content_block("thm:gs-confinement-character-and-koszul-determinant-unification")
    wb.set_description(
        "Certified 120-dps FLINT arb + mpmath + SymPy witness for QOU.GrobnerShirshov.GSConfinementKoszulUnification: "
        "Borromean (2,1) character factorization through [3]_q - 2, critical threshold [3]_{q_N} = 2 + sqrt(3), "
        "and four-level Koszul invariants across q_0 < q_D < q_N < q_hi."
    )
    wb.add_data("module", "QOU.GrobnerShirshov.GSConfinementKoszulUnification")
    wb.add_data("selected", "none")
    wb.add_data("fitted_parameters", 0)
    wb.add_data("fake_retirements", 0)
    wb.add_data("sympy", sym)
    wb.add_data("koszulDeterminantCriticalThreshold", _fmt_mp(q3_crit_mp))
    wb.add_data("arbCriticalThreshold", _fmt_arb(q3_crit_arb))
    wb.add_data("qThreeMarginAtQ0", _fmt_mp(q3_margin_q0))
    wb.add_data(
        "points",
        {
            "q0_physical": ev_q0,
            "qD_nuclear_pair": ev_qD,
            "qN_baryon_threshold": ev_qN,
            "qHi_deconfined_baryon": ev_qhi,
        },
    )

    wb.add_assertion(
        "sympy_zero_algebraic_defects",
        computed=str(defect_cnt),
        expected="0",
        tolerance="0",
        source="8 exact SymPy identities for QOU.GrobnerShirshov.GSConfinementKoszulUnification",
    )
    wb.add_assertion(
        "qN_exact_koszul_det_boundary_residual",
        computed=mp.nstr(max(chi_qN_abs, q3_qN_diff), 20),
        expected="0",
        tolerance="1e-105",
        source="|[3]_{q_N} - (2 + sqrt(3))| and |chi_{(2,1)}(V_0^3; q_N)| at exact threshold q_N",
    )
    wb.add_assertion(
        "multi_level_deconfinement_ordering_checks",
        computed=str(ordering_passed_cnt),
        expected="7",
        tolerance="0",
        source="7 strict ordering and sign checks across q_0 < q_D < q_N < q_hi",
    )
    wb.add_assertion(
        "dual_engine_flint_vs_mpmath_max_diff",
        computed=mp.nstr(max_dual_diff, 20),
        expected="0",
        tolerance="1e-105",
        source="Cross-engine FLINT arb ball arithmetic vs 120-dps mpmath agreement across all 4 regimes",
    )

    out_path = wb.save(
        {
            "q0Anchor": "proton",
            "q0Value": _fmt_mp(q0_mp),
            "q0AnchorReason": "Standard QOU proton-mass-ratio anchor m_p/m_e (CODATA 2022) via q_at(120).",
            "module": "QOU.GrobnerShirshov.GSConfinementKoszulUnification",
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "koszulDeterminantCriticalThreshold": _fmt_mp(q3_crit_mp),
            "arbCriticalThreshold": _fmt_arb(q3_crit_arb),
            "qThreeMarginAtQ0": _fmt_mp(q3_margin_q0),
            "points": {
                "q0_physical": ev_q0,
                "qD_nuclear_pair": ev_qD,
                "qN_baryon_threshold": ev_qN,
                "qHi_deconfined_baryon": ev_qhi,
            },
        }
    )
    print(f"WROTE {out_path}")


def main() -> None:
    set_compute_dps(WORK_DPS)
    flint.ctx.dps = WORK_DPS
    with mp.workdps(WORK_DPS):
        _run_certified()


if __name__ == "__main__":
    main()
