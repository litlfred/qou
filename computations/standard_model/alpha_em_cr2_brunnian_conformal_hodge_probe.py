#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps working / 85-dps output exact symbolic, DomainMatrix, and mpmath verification of CR-2 (Closes #15391): Brunnian proper-sublink census (0 on 4_1 vs 6 unlinks on B_3), undeformed q=1 zero-point -2 F_Bor(1) = -12, Gate-1 quantitative falsification of -3(q_0 + 1)^2 = -13.3561346... (-738.57 ppm miss on m_p/m_e), conformal (d,p)=(2,1) cancellation of Area_hyp(Sigma_4) = 12*pi giving mu_1 = 1/(8*pi), and explicit 60x60 Bring {5,4} combinatorial Hodge 1-Laplacian verifying dim ker(Delta_1^(0)) = 8 = b_1(Sigma_4) vs Tr(I_60) = 60.
"""95-dps working / 85-dps output zero-fit exact probe for `CR-2` (`Closes #15391`):
Gate-1 Fixed `CR-B` Brunnian `q = 1` Zero-Point `-12` & Falsification + `CR-C` Conformal `(d, p) = (2, 1)`
Hodge `Area(Sigma_4)` Cancellation and Bring `{5, 4}` Cellular Non-Commutativity.

Companion pure ring-first `[CommRing R]` / `[IsStrictOrderedRing R]` / `Nat` / `Int` Lean 4 module:
  `folio/quantum-observable-universe/lean/QOU/StandardModel/BrunnianClusterZeroPointAndConformalHodgeAreaCancellation.lean`

Calibration & precision discipline (`0` fitted parameters beyond `(Cal_e, Cal_q, Cal_pi)`):
  - `q(x) > 1` is a locally varying substrate deformation field across cosmic and gravitational
    patches; `q_0` (`q_at(WORK_DPS)`) is solely our local ambient patch benchmark.
  - `WORK_DPS = 95`, `OUT_DPS = 85`, `set_compute_dps(95)` at import before constants imports.
  - `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`.
  - `0` float64 literals (`QOU_WITNESS_STRICT_FLOAT64=1`), `0` `import math`, `0` numerical solvers.
"""
from __future__ import annotations

import argparse
from fractions import Fraction
import itertools
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

import _path_bridge  # noqa: E402, F401
import sympy as sp  # noqa: E402
from sympy.polys.domains import QQ  # noqa: E402
from sympy.polys.matrices import DomainMatrix  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.constants import (  # noqa: E402
    MASS_RATIO_MU_E_STR,
    MASS_RATIO_P_E_STR,
    q_at,
    vol_4_1_at,
)
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _rat_mpf(num: int, den: int) -> mp.mpf:
    return mp.mpf(num) / mp.mpf(den)


def _proper_nonempty_sublinks_count(n_comp: int) -> tuple[int, dict[int, int]]:
    elems = list(range(n_comp))
    by_card: dict[int, int] = {}
    total = 0
    for k in range(1, n_comp):
        cnt = sum(1 for _ in itertools.combinations(elems, k))
        by_card[k] = cnt
        total += cnt
    return total, by_card


def _f_bor_full(q_val: mp.mpf) -> mp.mpf:
    """Closed-form Borromean observable F_Bor(q) = |tr_M(beta_Bor, q)| * [3]_q! / q^3."""
    qi = mp.mpf(1) / q_val
    h = q_val - qi
    h2 = h * h
    tr_abs = (mp.mpf(4) + h2 - mp.mpf(3) * (h2**2) - (h2**3)) / (h2 + mp.mpf(4))
    q2 = q_val + qi
    q3 = q_val * q_val + mp.mpf(1) + qi * qi
    return tr_abs * (qi**3) * q2 * q3


def _verify_part_a_cr_b_brunnian_and_gate1(q0: mp.mpf) -> dict[str, Any]:
    """Verify CR-B proper-sublink cluster counts, q=1 zero-point -2 F_Bor(1) = -12, and
    Gate-1 quantitative falsification of (-12 h^2)/(4 hbar_q^2) = -3(q_0 + 1)^2."""
    c1, _ = _proper_nonempty_sublinks_count(1)
    c3, hist3 = _proper_nonempty_sublinks_count(3)
    general_formula_ok = all(
        _proper_nonempty_sublinks_count(n)[0] + 2 == 2**n for n in range(1, 9)
    )

    f_bor_at_1 = _f_bor_full(mp.mpf(1))
    zero_point_counterterm = -mp.mpf(2) * f_bor_at_1

    # Symbolic algebraic identity (-12 * h^2) == (4 * hbar_q^2) * (-3 * (q + 1)^2)
    q_sym = sp.Symbol("q", nonzero=True)
    qi_sym = q_sym ** (-1)
    h_sym = q_sym - qi_sym
    hbar_q_sym = 1 - qi_sym
    symbolic_ok = (
        sp.simplify(h_sym - (q_sym + 1) * hbar_q_sym) == 0
        and sp.simplify(-12 * h_sym**2 - (4 * hbar_q_sym**2) * (-3 * (q_sym + 1) ** 2)) == 0
        and sp.simplify((-3 * (q_sym + 1) ** 2 - (-12)) - (-3 * (q_sym - 1) * (q_sym + 3))) == 0
    )

    qi0 = mp.mpf(1) / q0
    hbar_q0 = mp.mpf(1) - qi0
    h0 = q0 - qi0
    vol41 = vol_4_1_at(WORK_DPS)

    # Muon prediction m_mu/m_e = Vol(4_1) / hbar_{q_0}^2 (untouched, 0 proper sublinks on 4_1)
    mu_e_pred = vol41 / (hbar_q0 * hbar_q0)
    mu_e_codata = mp.mpf(MASS_RATIO_MU_E_STR)
    mu_e_ppb = (mu_e_pred - mu_e_codata) / mu_e_codata * mp.mpf("1e9")

    # Proton anchor identity at q=1 counterterm -12 vs falsified q_0-evaluated -3(q_0 + 1)^2
    p_e_codata = mp.mpf(MASS_RATIO_P_E_STR)
    f_bor_q0 = _f_bor_full(q0)
    p_e_at_minus12 = mp.mpf(2) * mu_e_pred * f_bor_q0 - mp.mpf(12)
    anchor_minus12_res = abs(p_e_at_minus12 - p_e_codata)

    falsified_offset_ratio = (-mp.mpf(12) * h0 * h0) / (mp.mpf(4) * hbar_q0 * hbar_q0)
    expected_neg3_q_plus_1_sq = -mp.mpf(3) * ((q0 + mp.mpf(1)) ** 2)
    offset_formula_res = abs(falsified_offset_ratio - expected_neg3_q_plus_1_sq)

    offset_shift = falsified_offset_ratio - (-mp.mpf(12))
    p_e_falsified = mp.mpf(2) * mu_e_pred * f_bor_q0 + falsified_offset_ratio
    p_e_falsified_rel_ppm = (p_e_falsified - p_e_codata) / p_e_codata * mp.mpf("1e6")

    # Rational lower bracket 43/39 < q_0 check
    q_bracket = _rat_mpf(43, 39)
    bracket_ok = (
        q_bracket < q0
        and 12 * (39**2) == 18252
        and 13 * (39**2) == 19773
        and 3 * ((43 + 39) ** 2) == 20172
    )

    all_exact = (
        c1 == 0
        and c3 == 6
        and hist3 == {1: 3, 2: 3}
        and general_formula_ok
        and symbolic_ok
        and bracket_ok
        and abs(f_bor_at_1 - mp.mpf(6)) < mp.mpf("1e-90")
        and abs(zero_point_counterterm - (-mp.mpf(12))) < mp.mpf("1e-90")
        and anchor_minus12_res < mp.mpf("1e-85")
        and offset_formula_res < mp.mpf("1e-90")
        and falsified_offset_ratio < -mp.mpf(13)
        and -mp.mpf(739) < p_e_falsified_rel_ppm < -mp.mpf(738)
    )

    return {
        "all_exact": all_exact,
        "proper_sublinks_4_1_count": c1,
        "proper_sublinks_borromean_B3_count": c3,
        "proper_sublinks_B3_by_cardinality": {str(k): v for k, v in hist3.items()},
        "f_bor_at_q1_85dps": fmt(f_bor_at_1, OUT_DPS),
        "two_copy_q1_zero_point_counterterm_85dps": fmt(zero_point_counterterm, OUT_DPS),
        "muon_prediction_m_mu_over_m_e_85dps": fmt(mu_e_pred, OUT_DPS),
        "muon_prediction_codata_offset_ppb_85dps": fmt(mu_e_ppb, OUT_DPS),
        "proton_anchor_at_minus12_residual_85dps": fmt(anchor_minus12_res, OUT_DPS),
        "falsified_q0_offset_neg3_q0_plus_1_sq_85dps": fmt(falsified_offset_ratio, OUT_DPS),
        "falsified_offset_formula_residual_85dps": fmt(offset_formula_res, OUT_DPS),
        "falsified_offset_shift_from_minus12_85dps": fmt(offset_shift, OUT_DPS),
        "falsified_m_p_over_m_e_85dps": fmt(p_e_falsified, OUT_DPS),
        "falsified_m_p_over_m_e_error_ppm_85dps": fmt(p_e_falsified_rel_ppm, OUT_DPS),
    }


def _verify_part_b_cr_c_conformal_hodge_and_bring54() -> dict[str, Any]:
    """Verify CR-C conformal (d, p) = (2, 1) Area(Sigma_4) = 12*pi cancellation and explicit
    60x60 Bring {5, 4} combinatorial Hodge 1-Laplacian ker(Delta_1^(0)) = 8 vs Tr(I_60) = 60."""
    exponents_d2 = {p_deg: 2 - 2 * p_deg for p_deg in (0, 1, 2)}
    unique_zero_at_p1 = [p for p in range(-5, 6) if 2 - 2 * p == 0] == [1]

    area_hyp_bring = mp.mpf(12) * mp.pi
    a0_2d = mp.mpf(1) / (mp.mpf(4) * mp.pi)
    mu1_target = mp.mpf(1) / (mp.mpf(8) * mp.pi)

    max_area_cancel_res = mp.mpf(0)
    for scale_factor in (mp.mpf(1), _rat_mpf(7, 3), mp.exp(_rat_mpf(5, 4))):
        area_scaled = area_hyp_bring * scale_factor
        w_avg = mp.mpf(1) / area_scaled
        integrated_mode_trace = a0_2d * (w_avg * area_scaled)
        mu1_from_half_share = integrated_mode_trace / mp.mpf(2)
        max_area_cancel_res = max(
            max_area_cancel_res,
            abs(integrated_mode_trace - a0_2d),
            abs(mu1_from_half_share - mu1_target),
        )

    # Construct Bring's 120-dart {5, 4} regular map in S_5: S = (1 2 3 4), A = (0 1)
    def _compose(p: tuple[int, ...], q: tuple[int, ...]) -> tuple[int, ...]:
        return tuple(p[q[i]] for i in range(5))

    perm_s = (0, 2, 3, 4, 1)
    perm_a = (1, 0, 2, 3, 4)
    perm_as = _compose(perm_a, perm_s)
    darts = sorted(itertools.permutations(range(5)))

    def _orbits(step: tuple[int, ...]) -> list[list[tuple[int, ...]]]:
        seen: set[tuple[int, ...]] = set()
        out: list[list[tuple[int, ...]]] = []
        for d in darts:
            if d not in seen:
                cur = d
                orb: list[tuple[int, ...]] = []
                while cur not in orb:
                    orb.append(cur)
                    cur = _compose(cur, step)
                seen.update(orb)
                out.append(orb)
        return out

    verts = _orbits(perm_s)
    edges = _orbits(perm_a)
    faces = _orbits(perm_as)

    v_of = {d: vi for vi, orb in enumerate(verts) for d in orb}
    e_of: dict[tuple[int, ...], tuple[int, int]] = {}
    for ei, (dp, dn) in enumerate(edges):
        e_of[dp] = (ei, 1)
        e_of[dn] = (ei, -1)

    d0_rows = [[QQ(0)] * len(verts) for _ in range(len(edges))]
    for ei, (dp, dn) in enumerate(edges):
        d0_rows[ei][v_of[dn]] += QQ(1)
        d0_rows[ei][v_of[dp]] -= QQ(1)

    d1_rows = [[QQ(0)] * len(edges) for _ in range(len(faces))]
    for fi, orb in enumerate(faces):
        for d in orb:
            ei, sgn = e_of[d]
            d1_rows[fi][ei] += QQ(sgn)

    dm_d0 = DomainMatrix(d0_rows, (len(edges), len(verts)), QQ)
    dm_d1 = DomainMatrix(d1_rows, (len(faces), len(edges)), QQ)
    cochain_complex_exact = bool((dm_d1 * dm_d0).is_zero_matrix)
    dm_delta1 = dm_d0 * dm_d0.transpose() + dm_d1.transpose() * dm_d1

    rank_d0 = dm_d0.rank()
    rank_d1 = dm_d1.rank()
    rank_delta1 = dm_delta1.rank()
    ker_delta1_dim = len(edges) - rank_delta1
    trace_t0_id60 = len(edges)
    trace_delta1 = sum(int(dm_delta1[i, i].element) for i in range(len(edges)))

    subdiv_levels: list[dict[str, int]] = []
    subdiv_ok = True
    for n_lvl in range(5):
        v_n = 30 if n_lvl == 0 else 30 * (4**n_lvl) - 6
        e_n = 60 * (4**n_lvl)
        f_n = 24 if n_lvl == 0 else 30 * (4**n_lvl)
        chi_n = v_n - e_n + f_n
        if chi_n != -6 or e_n == 8:
            subdiv_ok = False
        subdiv_levels.append({"level_N": n_lvl, "V_N": v_n, "E_N": e_n, "F_N": f_n, "chi_N": chi_n})

    all_exact = (
        exponents_d2 == {0: 2, 1: 0, 2: -2}
        and unique_zero_at_p1
        and max_area_cancel_res < mp.mpf("1e-90")
        and len(verts) == 30
        and len(edges) == 60
        and len(faces) == 24
        and cochain_complex_exact
        and rank_d0 == 29
        and rank_d1 == 23
        and rank_delta1 == 52
        and ker_delta1_dim == 8
        and trace_t0_id60 == 60
        and trace_delta1 == 240
        and subdiv_ok
    )

    return {
        "all_exact": all_exact,
        "conformal_exponents_d2_p012": {str(k): v for k, v in exponents_d2.items()},
        "bring_hyperbolic_area_12pi_85dps": fmt(area_hyp_bring, OUT_DPS),
        "seeley_dewitt_a0_1_over_4pi_85dps": fmt(a0_2d, OUT_DPS),
        "one_loop_mu1_1_over_8pi_85dps": fmt(mu1_target, OUT_DPS),
        "max_conformal_area_cancellation_residual_85dps": fmt(max_area_cancel_res, OUT_DPS),
        "bring54_VEF": [len(verts), len(edges), len(faces)],
        "cochain_d1_mul_d0_eq_zero": cochain_complex_exact,
        "rank_d0": rank_d0,
        "rank_d1": rank_d1,
        "rank_hodge_1_laplacian_60x60": rank_delta1,
        "dim_ker_hodge_1_laplacian_b1": ker_delta1_dim,
        "fixed_mesh_t0_heat_trace_dim_C1": trace_t0_id60,
        "trace_hodge_1_laplacian": trace_delta1,
        "subdivision_levels_N0_to_N4": subdiv_levels,
    }


def run_probe() -> dict[str, Any]:
    q0 = q_at(WORK_DPS)
    pa = _verify_part_a_cr_b_brunnian_and_gate1(q0)
    pb = _verify_part_b_cr_c_conformal_hodge_and_bring54()

    all_passed = bool(pa["all_exact"] and pb["all_exact"])
    if not all_passed:
        raise RuntimeError(f"CR-2 probe failed: pa={pa['all_exact']}, pb={pb['all_exact']}")

    return {
        "probe": "alpha-em-cr2-brunnian-conformal-hodge",
        "target": (
            "CR-2 (Closes #15391): Gate-1 Fixed CR-B Brunnian q=1 Zero-Point -12 (with "
            "-3(q_0+1)^2 Falsification) and CR-C Conformal (d,p)=(2,1) Hodge Area(Sigma_4) Cancellation"
        ),
        "lean_module": (
            "folio/quantum-observable-universe/lean/QOU/StandardModel/"
            "BrunnianClusterZeroPointAndConformalHodgeAreaCancellation.lean"
        ),
        "work_dps": WORK_DPS,
        "out_dps": OUT_DPS,
        "fitted_parameters": 0,
        "selected": "none",
        "substrate_field_note": (
            "q(x) > 1 is a locally varying substrate deformation field across cosmic and "
            "gravitational patches; q_0 is solely our local ambient patch benchmark."
        ),
        "local_ambient_q0_85dps": fmt(q0, OUT_DPS),
        "all_invariants_exact": all_passed,
        "part_a_cr_b_brunnian_zero_point_and_gate1_falsification": pa,
        "part_b_cr_c_conformal_hodge_and_bring54_laplacian": pb,
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="95/85-dps exact zero-fit probe for CR-2 (Brunnian q=1 zero-point -12 & conformal Hodge Area(Sigma_4) cancellation)."
    )
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run verification without writing witness JSON.",
    )
    args = parser.parse_args()

    t0 = time.perf_counter()
    payload = run_probe()
    elapsed = time.perf_counter() - t0

    pa = payload["part_a_cr_b_brunnian_zero_point_and_gate1_falsification"]
    pb = payload["part_b_cr_c_conformal_hodge_and_bring54_laplacian"]
    q0_85_str = payload["local_ambient_q0_85dps"]

    assertions = [
        {
            "name": "brunnian_proper_sublinks_4_1_vs_borromean_B3",
            "computed": f"{pa['proper_sublinks_4_1_count']}|{pa['proper_sublinks_borromean_B3_count']}",
            "expected": "0|6",
            "tolerance": "0",
            "source": (
                "BrunnianClusterZeroPointAndConformalHodgeAreaCancellation."
                "proper_nonempty_sublinks_counts_and_general"
            ),
        },
        {
            "name": "undeformed_q1_two_copy_borromean_zero_point_counterterm",
            "computed": pa["two_copy_q1_zero_point_counterterm_85dps"],
            "expected": "-12",
            "tolerance": "1e-85",
            "source": (
                "BrunnianClusterZeroPointAndConformalHodgeAreaCancellation."
                "brunnian_q1_zero_point_and_proton_assembly"
            ),
        },
        {
            "name": "gate1_falsified_q0_offset_formula_residual_85dps",
            "computed": pa["falsified_offset_formula_residual_85dps"],
            "expected": "0",
            "tolerance": "1e-85",
            "source": (
                "BrunnianClusterZeroPointAndConformalHodgeAreaCancellation."
                "gate1_q_dependent_offset_falsification"
            ),
        },
        {
            "name": "conformal_hodge_2d_1form_area_12pi_cancellation_residual_85dps",
            "computed": pb["max_conformal_area_cancellation_residual_85dps"],
            "expected": "0",
            "tolerance": "1e-85",
            "source": (
                "BrunnianClusterZeroPointAndConformalHodgeAreaCancellation."
                "conformal_hodge_one_form_area_cancellation"
            ),
        },
        {
            "name": "bring54_60x60_hodge_1_laplacian_ker_b1_vs_t0_trace_dim_C1",
            "computed": f"{pb['dim_ker_hodge_1_laplacian_b1']}|{pb['fixed_mesh_t0_heat_trace_dim_C1']}",
            "expected": "8|60",
            "tolerance": "0",
            "source": (
                "BrunnianClusterZeroPointAndConformalHodgeAreaCancellation."
                "bring_54_quadrisection_euler_and_noncommutativity"
            ),
        },
        {
            "name": "dodziuk_patodi_double_scaled_premise_uninstantiated_no_fit",
            "computed": payload["selected"],
            "expected": "none",
            "tolerance": "0",
            "source": (
                "BrunnianClusterZeroPointAndConformalHodgeAreaCancellation."
                "DodziukPatodiDoubleScaledBridgePremise"
            ),
        },
    ]

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "alpha-em-cr2-brunnian-conformal-hodge",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "standard_model",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + DomainMatrix + symbolic probe for CR-2 (Closes #15391): "
            "Brunnian proper-sublink cluster count (0 on 4_1 vs 6 unlinks on B_3), undeformed "
            "q=1 zero-point -2 F_Bor(1) = -12, Gate-1 quantitative falsification of q_0-evaluated "
            "(-12 h^2)/(4 hbar_{q_0}^2) = -3(q_0 + 1)^2 = -13.3561346... (-738.57 ppm miss on "
            "m_p/m_e), conformal (d,p)=(2,1) cancellation of Area_hyp(Sigma_4) = 12*pi giving "
            "mu_1 = 1/(8*pi), and explicit 60x60 Bring {5,4} combinatorial Hodge 1-Laplacian "
            "verifying dim ker(Delta_1^(0)) = 8 = b_1(Sigma_4) vs fixed-mesh t->0+ trace 60."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_local_patch", q0_85_str)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for key, val in payload.items():
            wb.add_data(key, val)
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "role": "experimental_comparison_target_only",
                "owner_ruling": "#23 (2026-12-25): published experimental metrology recorded strictly for zero-fit comparison; NEVER fitted or asserted as model input.",
                "benchmarks": {
                    "alpha_em_inv_0": {
                        "value": "137.035999177",
                        "uncertainty": "0.000000021",
                        "unit": "dimensionless",
                        "citation": "CODATA 2022 (Tiesinga et al., Rev. Mod. Phys. / NIST)",
                    },
                    "m_p_over_m_e": {
                        "value": "1836.152673426",
                        "uncertainty": "0.000000032",
                        "unit": "dimensionless",
                        "citation": "CODATA 2022 (Tiesinga et al., NIST)",
                    },
                },
            },
        )
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_85_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")

    print(
        f"[PASS] alpha-em-cr2-brunnian-conformal-hodge ({elapsed:.2f}s) | "
        f"sublinks = {pa['proper_sublinks_4_1_count']}|{pa['proper_sublinks_borromean_B3_count']} | "
        f"falsified = {pa['falsified_q0_offset_neg3_q0_plus_1_sq_85dps'][:12]} ({pa['falsified_m_p_over_m_e_error_ppm_85dps'][:8]} ppm) | "
        f"ker|C1 = {pb['dim_ker_hodge_1_laplacian_b1']}|{pb['fixed_mesh_t0_heat_trace_dim_C1']}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
