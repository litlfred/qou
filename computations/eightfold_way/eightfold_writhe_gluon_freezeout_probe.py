#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit verification of Stage-T2 Artin-Magnus muBar123 writhe-independence on unified BraidWord carrier (qou-t0hl), 4-statement convention-D gluon operator trace ordering dichotomy (qou-v5fp), and cyclotomic root-of-unity vanishing vs real-saddle strict positivity & exponential Reeb action decay (qou-qhrw, qou-db6w).
"""85-dps proton-pinned zero-fit verification probe for the Wave-11A Eightfold Way
derivation-gap drain (`qou-t0hl`, `qou-v5fp`, `qou-qhrw`, `qou-db6w` under Epic `qou-8lxd`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 Matrix`, `0` post-transcription `Module`/`LinearMap`/`Algebra`,
`0 Classical`, `0 [Field]`, `0 R/C`, `0` empirical literals):
  - `folio/quantum-observable-universe/lean/QOU/EightfoldWay/WritheIndependenceGluonObjectiveAndFreezeOutDichotomy.lean`

Audit report:
  - `docs/audits/2026-12-16-eightfold-writhe-gluon-freezeout.md`

Strict precision & anti-fit invariants (`NO FITTING, EXCEPT CAL-1/2/3`):
  - Working precision: `WORK_DPS = 95`, serialized at `OUT_DPS = 85` (`set_compute_dps(WORK_DPS)`).
  - Local patch benchmark: proton-pinned `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`), recognizing
    that across the framework `q(x) > 1` varies locally across spacetime patches while `q_0` is our
    local ambient patch benchmark.
  - `fitted_parameters = 0`, `selected = "none"`, `0` float64 literals, `0` nonexact-compute hits.
"""

from __future__ import annotations

import argparse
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
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _inv_free_word(w: list[int]) -> list[int]:
    return [-x for x in reversed(w)]


def _artin_gen(b: int, g: int) -> list[int]:
    if g < 0:
        return _inv_free_word(_artin_gen(b, -g))
    if b == 1:
        return [1, 2, -1] if g == 1 else ([1] if g == 2 else [3])
    if b == -1:
        return [2] if g == 1 else ([-2, 1, 2] if g == 2 else [3])
    if b == 2:
        return [1] if g == 1 else ([2, 3, -2] if g == 2 else [2])
    if b == -2:
        return [1] if g == 1 else ([3] if g == 2 else [-3, 2, 3])
    return [g]


def _free_reduce(w: list[int]) -> list[int]:
    st: list[int] = []
    for x in w:
        if st and st[-1] == -x:
            st.pop()
        else:
            st.append(x)
    return st


def _artin_braid(beta: list[int], w: list[int]) -> list[int]:
    cur = list(w)
    for b in beta:
        nxt: list[int] = []
        for g in cur:
            nxt.extend(_artin_gen(b, g))
        cur = _free_reduce(nxt)
    return cur


def _jet_one() -> tuple[int, list[int], list[list[int]], list[list[list[int]]]]:
    return (
        1,
        [0, 0, 0],
        [[0, 0, 0] for _ in range(3)],
        [[[0, 0, 0] for _ in range(3)] for _ in range(3)],
    )


def _jet_mul(
    a: tuple[int, list[int], list[list[int]], list[list[list[int]]]],
    b: tuple[int, list[int], list[list[int]], list[list[list[int]]]],
) -> tuple[int, list[int], list[list[int]], list[list[list[int]]]]:
    a0, a1, a2, a3 = a
    b0, b1, b2, b3 = b
    c0 = a0 * b0
    c1 = [a0 * b1[i] + a1[i] * b0 for i in range(3)]
    c2 = [[a0 * b2[i][j] + a1[i] * b1[j] + a2[i][j] * b0 for j in range(3)] for i in range(3)]
    c3 = [
        [
            [
                a0 * b3[i][j][k] + a1[i] * b2[j][k] + a2[i][j] * b1[k] + a3[i][j][k] * b0
                for k in range(3)
            ]
            for j in range(3)
        ]
        for i in range(3)
    ]
    return (c0, c1, c2, c3)


def _eval_magnus_z(w: list[int]) -> tuple[int, list[int], list[list[int]], list[list[list[int]]]]:
    res = _jet_one()
    for g in w:
        idx = abs(g) - 1
        c0, c1, c2, c3 = _jet_one()
        if g > 0:
            c1[idx] = 1
        else:
            c1[idx] = -1
            c2[idx][idx] = 1
            c3[idx][idx][idx] = -1
        res = _jet_mul(res, (c0, c1, c2, c3))
    return res


def _writhe(beta: list[int]) -> int:
    return sum(1 if g > 0 else (-1 if g < 0 else 0) for g in beta)


def _sign_int(n: int) -> int:
    return 1 if n > 0 else (-1 if n < 0 else 0)


def _cleared_qint(q_val: Any, n: int) -> Any:
    zero_v = q_val * 0
    return sum((q_val ** (2 * k) for k in range(n)), zero_v)


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    tol_str = "1e-80"
    exact_tol_str = "0"
    tol_mp = mp.mpf(tol_str)

    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    d0 = q0 + qi0
    z_d0 = (q0**2) / d0

    # ── Section 1: qou-t0hl — Artin-Magnus muBar123 & Unconditional Writhe-Independence ──
    states: dict[str, list[int]] = {
        "vacuumBraid": [],
        "gluonUnit": [1, -2],
        "borromean": [1, -2, 1, -2, 1, -2],
        "antiBorromean": [2, -1, 2, -1, 2, -1],
        "hopf01": [1, 1],
        "neutrino": [1],
        "electron": [1, 1, 1],
    }
    state_table: dict[str, dict[str, Any]] = {}
    for nm, word in states.items():
        img2 = _artin_braid(word, [2])
        jet2 = _eval_magnus_z(img2)
        w_val = _writhe(word)
        mu123 = jet2[3][0][2][1]
        lep = _sign_int(w_val)
        y_ns = mu123 - lep
        d2_zero = all(jet2[2][i][j] == 0 for i in range(3) for j in range(3))
        state_table[nm] = {
            "word": word,
            "crossing_count": len(word),
            "writhe": w_val,
            "pairwise_d2_all_zero": d2_zero,
            "magnusMuBar123": mu123,
            "leptonNumber_sign_w": lep,
            "hyperchargeNonStrange_B_minus_L": y_ns,
        }

    braid_rel_ok = all(
        _artin_braid([1, 2, 1], [g]) == _artin_braid([2, 1, 2], [g]) for g in (1, 2, 3)
    )
    sec1_ok = (
        braid_rel_ok
        and state_table["vacuumBraid"]["writhe"] == 0
        and state_table["gluonUnit"]["writhe"] == 0
        and state_table["borromean"]["writhe"] == 0
        and state_table["antiBorromean"]["writhe"] == 0
        and state_table["vacuumBraid"]["magnusMuBar123"] == 0
        and state_table["gluonUnit"]["magnusMuBar123"] == 0
        and state_table["hopf01"]["magnusMuBar123"] == 0
        and state_table["borromean"]["magnusMuBar123"] == 1
        and state_table["antiBorromean"]["magnusMuBar123"] == -1
        and state_table["borromean"]["pairwise_d2_all_zero"]
        and not state_table["hopf01"]["pairwise_d2_all_zero"]
        and state_table["borromean"]["hyperchargeNonStrange_B_minus_L"] == 1
        and state_table["vacuumBraid"]["hyperchargeNonStrange_B_minus_L"] == 0
    )

    # ── Section 2: qou-v5fp — Convention-D Gluon Candidate Trace Table & Strict Ordering ──
    # Basis [1, s0, s1, s01, s10, s010], tr_M = [1, z_D, z_D, z_D^2, z_D^2, h*z_D^2 + z_D]
    tr_basis = (one, z_d0, z_d0, z_d0**2, z_d0**2, h0 * (z_d0**2) + z_d0)
    cand_nfs: dict[str, tuple[mp.mpf, ...]] = {
        "gluonUnit_s0_s1inv": (zero, -h0, zero, one, zero, zero),
        "L_minus_s1_s0": (zero, zero, zero, zero, one, zero),
        "sigma_1": (zero, zero, one, zero, zero, zero),
        "id_bare": (one, zero, zero, zero, zero, zero),
        "sigma_0_sq": (one, h0, zero, zero, zero, zero),
    }
    cand_trm: dict[str, mp.mpf] = {
        k: sum((nf[i] * tr_basis[i] for i in range(6)), zero) for k, nf in cand_nfs.items()
    }
    cand_tclear: dict[str, mp.mpf] = {k: (d0**2) * v for k, v in cand_trm.items()}

    max_convd_formula_err = max(
        mp.fabs(cand_tclear["gluonUnit_s0_s1inv"] - one),
        mp.fabs(cand_tclear["L_minus_s1_s0"] - (q0**4)),
        mp.fabs(cand_tclear["sigma_1"] - (q0**3 + q0)),
        mp.fabs(cand_tclear["id_bare"] - (d0**2)),
        mp.fabs(cand_tclear["sigma_0_sq"] - (q0**4 + q0**2 + one + qi0**2)),
    )
    strict_order_ok = (
        zero
        < cand_trm["gluonUnit_s0_s1inv"]
        < cand_trm["L_minus_s1_s0"]
        < cand_trm["sigma_1"]
        < cand_trm["id_bare"]
        < cand_trm["sigma_0_sq"]
    ) and (q0**3 < q0**2 + one)

    # ── Section 3: qou-qhrw & qou-db6w — Cyclotomic Vanishing vs Real-q Positivity & Action Decay ──
    # Test cyclotomic 2N-th roots of unity zeta_N = exp(i * pi / N) for N in {3, 5, 7, 9} (including Gavrilik odd roots!)
    max_cyclotomic_err = zero
    for n_cyc in (3, 5, 7, 9):
        zeta_c = mp.exp(mp.mpc(0, 1) * mp.pi / mp.mpf(n_cyc))
        val_cyc = _cleared_qint(zeta_c, n_cyc)
        max_cyclotomic_err = max(max_cyclotomic_err, mp.fabs(val_cyc))

    # Real saddle q_0 > 1: clearedQInt(q_0, n) >= n > 0 strictly increasing for n = 1..20
    real_qints = [_cleared_qint(q0, n) for n in range(1, 21)]
    real_strictly_pos_inc = all(
        real_qints[k] >= mp.mpf(k + 1) and (k == 0 or real_qints[k - 1] < real_qints[k])
        for k in range(20)
    )

    # Column-height sl_N cap: prod_{c=0}^{r-1} (q_0^(2N) - q_0^(2c)) == 0 for r = N + 1
    col_cap_sl2_r3 = (q0**4 - one) * (q0**4 - q0**2) * (q0**4 - q0**4)
    col_cap_sl3_r4 = (q0**6 - one) * (q0**6 - q0**2) * (q0**6 - q0**4) * (q0**6 - q0**6)
    col_cap_err = max(mp.fabs(col_cap_sl2_r3), mp.fabs(col_cap_sl3_r4))

    # Geometric high-action tail identity: (1 - qi0) * sum_{k=0}^{M-1} qi0^(S0 + k) == qi0^S0 * (1 - qi0^M)
    s0_act, m_steps = 12, 40
    tail_sum = sum((qi0 ** (s0_act + k) for k in range(m_steps)), zero)
    tail_lhs = (one - qi0) * tail_sum
    tail_rhs = (qi0**s0_act) * (one - (qi0**m_steps))
    tail_id_err = mp.fabs(tail_lhs - tail_rhs)

    sec3_err = max(max_cyclotomic_err, col_cap_err, tail_id_err)

    assertions: list[dict[str, Any]] = [
        {
            "name": "qou_t0hl_unconditional_artin_magnus_mubar123_and_writhe_independence_exact",
            "computed": "1" if sec1_ok else "0",
            "expected": "1",
            "tolerance": exact_tol_str,
            "source": "WritheIndependenceGluonObjectiveAndFreezeOutDichotomy.equal_writhe_distinct_Y_forces_non_factoring",
            "passed": sec1_ok,
        },
        {
            "name": "qou_v5fp_cleared_convention_d_gluon_candidate_trace_identities_95dps",
            "computed": fmt(max_convd_formula_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WritheIndependenceGluonObjectiveAndFreezeOutDichotomy.gluon_candidates_cleared_convD_traces",
            "passed": max_convd_formula_err <= tol_mp,
        },
        {
            "name": "qou_v5fp_strict_trace_ordering_disagrees_with_min_crossing_at_q0",
            "computed": "1" if strict_order_ok else "0",
            "expected": "1",
            "tolerance": exact_tol_str,
            "source": "WritheIndependenceGluonObjectiveAndFreezeOutDichotomy.gluon_candidates_strict_trace_ordering_dichotomy",
            "passed": strict_order_ok,
        },
        {
            "name": "qou_qhrw_db6w_cyclotomic_vanishing_vs_real_q0_positivity_and_action_tail_95dps",
            "computed": fmt(sec3_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WritheIndependenceGluonObjectiveAndFreezeOutDichotomy.real_saddle_clearedQInt_strictly_positive_and_increasing",
            "passed": sec3_err <= tol_mp and real_strictly_pos_inc and tail_lhs < (qi0**s0_act),
        },
    ]

    data: dict[str, Any] = {
        "beans_addressed": ["qou-t0hl", "qou-v5fp", "qou-qhrw", "qou-db6w"],
        "epic": "qou-8lxd",
        "lean_module": "folio/quantum-observable-universe/lean/QOU/EightfoldWay/WritheIndependenceGluonObjectiveAndFreezeOutDichotomy.lean",
        "audit_report": "docs/audits/2026-12-16-eightfold-writhe-gluon-freezeout.md",
        "anti_fit_declaration": {
            "policy": "NO FITTING, EXCEPT CAL-1/2/3",
            "fitted_parameters": 0,
            "selected": "none",
            "local_q_patch_note": (
                "q(x) > 1 varies locally across spacetime patches; q_0 = q_at(95) is evaluated "
                "strictly as our local proton-pinned ambient patch benchmark."
            ),
        },
        "substrate_benchmark_q0": {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "qi0_inv_85dps": fmt(qi0, OUT_DPS),
            "h0_step_85dps": fmt(h0, OUT_DPS),
            "d0_loop_85dps": fmt(d0, OUT_DPS),
            "z_convD_q3_over_q2_plus_1_85dps": fmt(z_d0, OUT_DPS),
        },
        "section1_artin_magnus_writhe_independence_qou_t0hl": {
            "artin_braid_relation_verified": braid_rel_ok,
            "borromean_x2_image": _artin_braid(states["borromean"], [2]),
            "unified_carrier_state_table": state_table,
        },
        "section2_gluon_operator_objective_dichotomy_qou_v5fp": {
            "selected": "none",
            "convention_D_normalized_trM_at_q0_85dps": {
                k: fmt(v, OUT_DPS) for k, v in cand_trm.items()
            },
            "convention_D_d2_cleared_trM_at_q0_85dps": {
                k: fmt(v, OUT_DPS) for k, v in cand_tclear.items()
            },
            "strict_increasing_order_at_q0": [
                "gluonUnit_s0_s1inv (cr=2, w=0, 3-strand connected, T_clear = 1)",
                "L_minus_s1_s0 (cr=2, w=+2, 3-strand connected positive, T_clear = q_0^4)",
                "sigma_1 (cr=1, w=+1, reducible, T_clear = q_0^3 + q_0)",
                "id_bare (cr=0, w=0, disconnected, T_clear = d_0^2)",
                "sigma_0_sq (cr=2, w=+2, reducible, T_clear = q_0^4 + q_0^2 + 1 + q_0^-2)",
            ],
        },
        "section3_freezeout_dichotomy_qou_qhrw_db6w": {
            "selected": "none",
            "qou_qhrw_disposition": (
                "branch (ii), scope-(a): cyclotomic vanishing [N]_zeta = 0 holds at 2N-th roots of unity "
                "but cannot hold at any real q > 1 where [n]_q >= n >= 1 is strictly positive and increasing."
            ),
            "max_cyclotomic_vanishing_residual_N_3_5_7_9_85dps": fmt(max_cyclotomic_err, OUT_DPS),
            "clearedQInt_q0_n1_85dps": fmt(real_qints[0], OUT_DPS),
            "clearedQInt_q0_n5_85dps": fmt(real_qints[4], OUT_DPS),
            "clearedQInt_q0_n10_85dps": fmt(real_qints[9], OUT_DPS),
            "reeb_action_weight_qi0_pow_6_borromean_85dps": fmt(qi0**6, OUT_DPS),
            "reeb_action_weight_qi0_pow_12_85dps": fmt(qi0**12, OUT_DPS),
            "reeb_action_weight_qi0_pow_24_85dps": fmt(qi0**24, OUT_DPS),
            "geometric_tail_identity_residual_85dps": fmt(tail_id_err, OUT_DPS),
        },
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run assertions without writing witness JSON",
    )
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    elapsed_ms = int(round((time.monotonic() - t0) * 1000))

    passed_cnt = sum(1 for a in assertions if a["passed"])
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(
            f"  [{mark}] {a['name']}: computed={a['computed'][:34]} expected={a['expected'][:34]}"
        )
    print(f"All {passed_cnt}/{len(assertions)} assertions passed in {elapsed_ms} ms.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "eightfold_way"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "eightfold-writhe-gluon-freezeout",
            engine="mpmath",
            output_dir=out_dir,
            start_time=t0,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit verification witness for Stage-T2 Artin-Magnus "
            "muBar123 writhe-independence on unified BraidWord carrier (qou-t0hl), 4-statement "
            "convention-D gluon operator trace ordering dichotomy (qou-v5fp), and cyclotomic "
            "root-of-unity vanishing vs real-saddle positivity & exponential action decay "
            "(qou-qhrw, qou-db6w)."
        )
        wb.set_audit_only("docs/audits/2026-12-16-eightfold-writhe-gluon-freezeout.md")
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["substrate_benchmark_q0"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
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
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
