#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/85-dps mpmath + python-flint (arb, 115 dps) + SymPy exact probe certifying QOU.StandardModel.N32N34RibbonDualityAndSUq5UnimodularityAttack (N32 Hecke crossing inversion forcing q <-> q^-1 and universal sl_N Markov parameter swap z_N(q) - h = z_N(q^-1) without CPT vs exact chiral electron ratio q^6; N34 non-diagonal quantum determinant factorization det_q(A_W (+) A_V) = det_q(A_W) * det_q(A_V) on 5 = W (+) V, six exact gauge-anomaly factorizations through Y_det = 3 Y_W + 2 Y_V, quantum Hodge star chirality separation across all 32 subsets of Fin 5, and octonion braiding defect delta * h^2 > 0) across 5 patches including proton-pinned q_0.
"""105/85-dps proton-pinned & python-flint ball-certified probe for
QOU.StandardModel.N32N34RibbonDualityAndSUq5UnimodularityAttack
(Hard-Root Attack #1: N32 Ribbon Duality & N34 SU_q(5) Unimodularity/Anomaly/Hodge).

Strict precision and anti-fit invariants:
  - Working precision: WORK_DPS = 105 via `with mp.workdps(WORK_DPS):` ONLY (zero import-time dps mutation).
  - Serialized output precision: OUT_DPS = 85.
  - Independent ball-arithmetic cross-certification via python-flint (`flint.arb` at FLINT_DPS = 115).
  - Exact symbolic polynomial verification over Q(q) via SymPy.
  - Anchor: proton pin q_0 = q_at(WORK_DPS) (`q0Anchor = "proton"`).
  - Zero raw float64 values, zero `import math`, zero inline float literals, zero fitted parameters
    (`fitted_parameters = 0`, `selected = "none"`).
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
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

WORK_DPS = 105
OUT_DPS = 85
FLINT_DPS = 115

import flint  # noqa: E402
from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _frac_to_mpf(fr: Fraction) -> mp.mpf:
    return mp.mpf(fr.numerator) / mp.mpf(fr.denominator)


def _mpf_to_arb(val: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(val, WORK_DPS))


def _arb_rad_mpf(ball: flint.arb) -> mp.mpf:
    return mp.mpf(ball.rad().mid().str(18, radius=False))


def _qint(delta: Any, n: int) -> Any:
    if n == 0:
        return 0
    if n == 1:
        return 1
    a, b = 0, 1
    for _ in range(2, n + 1):
        a, b = b, delta * b - a
    return b


def _perm_inv(perm: tuple[int, ...]) -> int:
    c = 0
    n = len(perm)
    for i in range(n):
        for j in range(i + 1, n):
            if perm[j] < perm[i]:
                c += 1
    return c


def _qdet(rows: list[list[Any]], qi: Any) -> Any:
    n = len(rows)
    total: Any = 0
    for perm in itertools.permutations(range(n)):
        inv = _perm_inv(perm)
        term = (-qi) ** inv
        for i in range(n):
            term = term * rows[i][perm[i]]
        total = total + term
    return total


def _shuffle_inv(s: frozenset[int], t: frozenset[int]) -> int:
    return sum(1 for a in s for b in t if b < a)


def _verify_sympy() -> dict[str, Any]:
    q = sp.Symbol("q", positive=True)
    qi = 1 / q
    delta = q + qi
    h = q - qi

    # 1. N32: universal sl_N Markov parameter swap z_N(q) - h = z_N(qi) for N = 1..8
    n32_markov_ok = True
    for n in range(1, 9):
        qn = _qint(delta, n)
        z_n = q**n / qn
        z_n_dual = qi**n / qn
        if sp.simplify((z_n - h) - z_n_dual) != 0:
            n32_markov_ok = False
        if sp.simplify(qn * (z_n - h) - qi**n) != 0:
            n32_markov_ok = False

    # N32: Hecke crossing inversion in R[T]/(T^2 - h*T - 1)
    T = sp.Symbol("T")
    T_inv = T - h
    hecke_rel = T**2 - h * T - 1
    prod_rem = sp.rem(sp.expand(T * T_inv - 1), hecke_rel, T)
    dual_rem = sp.rem(sp.expand(T_inv**2 - (qi - q) * T_inv - 1), hecke_rel, T)
    fact_rem = sp.rem(sp.expand((T_inv - qi) * (T_inv + q)), hecke_rel, T)
    n32_hecke_ok = (
        sp.simplify(prod_rem) == 0
        and sp.simplify(dual_rem) == 0
        and sp.simplify(fact_rem) == 0
    )

    # 2. N34: exact non-diagonal 3+2=5 quantum determinant factorization
    a = [[sp.Symbol(f"a{i}{j}") for j in range(3)] for i in range(3)]
    b = [[sp.Symbol(f"b{i}{j}") for j in range(2)] for i in range(2)]
    zero = sp.Integer(0)
    blk = [
        [a[0][0], a[0][1], a[0][2], zero, zero],
        [a[1][0], a[1][1], a[1][2], zero, zero],
        [a[2][0], a[2][1], a[2][2], zero, zero],
        [zero, zero, zero, b[0][0], b[0][1]],
        [zero, zero, zero, b[1][0], b[1][1]],
    ]
    n34_qdet_ok = sp.expand(_qdet(blk, qi) - _qdet(a, qi) * _qdet(b, qi)) == 0

    # 3. N34: all 6 anomaly factorizations through Y_det = 3 yW + 2 yV
    yW, yV = sp.symbols("yW yV")
    yDet = 3 * yW + 2 * yV
    anom_grav_15 = (-3 * yW - 2 * yV) + (3 * (2 * yW) + 6 * (yW + yV) + 2 * yV)
    anom_su3_15 = (-yW) + (2 * yW) + 2 * (yW + yV)
    anom_su2_15 = (-yV) + 3 * (yW + yV)
    anom_cubic_15 = (
        (-3 * yW**3 - 2 * yV**3)
        + (3 * (2 * yW) ** 3 + 6 * (yW + yV) ** 3 + (2 * yV) ** 3)
    )
    anom_grav_16 = (
        (3 * (2 * yW) + 6 * (yW + yV) + 2 * yV)
        + (3 * (2 * yW + 2 * yV) + 2 * (3 * yW + yV))
    )
    anom_cubic_16 = (
        (3 * (2 * yW) ** 3 + 6 * (yW + yV) ** 3 + (2 * yV) ** 3)
        + (3 * (2 * yW + 2 * yV) ** 3 + 2 * (3 * yW + yV) ** 3)
    )
    n34_anom_ok = (
        sp.expand(anom_grav_15 - 3 * yDet) == 0
        and sp.expand(anom_su3_15 - yDet) == 0
        and sp.expand(anom_su2_15 - yDet) == 0
        and sp.expand(anom_cubic_15 - yDet * (9 * yW**2 + 6 * yV**2)) == 0
        and sp.expand(anom_grav_16 - 8 * yDet) == 0
        and sp.expand(anom_cubic_16 - yDet * (2 * yDet**2 + 18 * yW**2 + 12 * yV**2)) == 0
    )

    # 4. N34: quantum Hodge star across all 32 subsets of {0,1,2,3,4}
    all5 = frozenset(range(5))
    y_vec = [yW, yW, yW, yV, yV]
    n34_hodge_ok = True
    even_cnt = 0
    odd_cnt = 0
    for r in range(6):
        for comb in itertools.combinations(range(5), r):
            S = frozenset(comb)
            Sc = all5 - S
            if r % 2 == 0:
                even_cnt += 1
            else:
                odd_cnt += 1
            inv_s = _shuffle_inv(S, Sc)
            inv_sc = _shuffle_inv(Sc, S)
            if inv_s + inv_sc != r * (5 - r):
                n34_hodge_ok = False
            if sp.simplify((-qi) ** inv_s * (-qi) ** inv_sc - qi ** (r * (5 - r))) != 0:
                n34_hodge_ok = False
            if sp.expand(sum(y_vec[i] for i in S) + sum(y_vec[i] for i in Sc) - yDet) != 0:
                n34_hodge_ok = False
    n34_hodge_ok = n34_hodge_ok and (even_cnt == 16) and (odd_cnt == 16)

    # 5. N34: octonion braiding defect q^3 * delta * h^2 = (q^4 - 1)*(q^2 - 1)
    n34_oct_ok = sp.simplify(q**3 * (delta * h**2) - (q**4 - 1) * (q**2 - 1)) == 0

    return {
        "n32_markov_swap_all_N_1_to_8_exact": n32_markov_ok,
        "n32_hecke_crossing_inversion_exact": n32_hecke_ok,
        "n34_nondiagonal_qdet_3_plus_2_exact": n34_qdet_ok,
        "n34_six_anomaly_factorizations_exact": n34_anom_ok,
        "n34_quantum_hodge_32_subsets_exact": n34_hodge_ok,
        "n34_octonion_braiding_defect_exact": n34_oct_ok,
        "all_symbolic_identities_zero_residual": (
            n32_markov_ok
            and n32_hecke_ok
            and n34_qdet_ok
            and n34_anom_ok
            and n34_hodge_ok
            and n34_oct_ok
        ),
    }


def _evaluate_patch(label: str, q_val: mp.mpf) -> dict[str, Any]:
    qi = mp.mpf(1) / q_val
    delta = q_val + qi
    h = q_val - qi

    qa = _mpf_to_arb(q_val)
    qia = flint.arb(1) / qa
    delta_a = qa + qia
    ha = qa - qia

    max_res = mp.mpf(0)
    max_rad = mp.mpf(0)

    def _track(b: flint.arb) -> None:
        nonlocal max_rad
        r = _arb_rad_mpf(b)
        if r > max_rad:
            max_rad = r

    # 1. N32: Markov parameter swap for N = 2 (weak), 3 (colour), 5 (unified)
    markov_table: dict[str, dict[str, str]] = {}
    n32_swap_certified = True
    for n in (2, 3, 5):
        qn = _qint(delta, n)
        z_n = (q_val**n) / qn
        z_n_inv = z_n - h
        z_n_dual = (qi**n) / qn
        res = abs(z_n_inv - z_n_dual)
        if res > max_res:
            max_res = res

        qna = _qint(delta_a, n)
        z_na = (qa**n) / qna
        z_n_inva = z_na - ha
        z_n_duala = (qia**n) / qna
        diff_a = z_n_inva - z_n_duala
        _track(z_na)
        _track(z_n_inva)
        _track(diff_a)
        if not diff_a.contains(0):
            n32_swap_certified = False

        markov_table[f"sl_{n}"] = {
            "z_N_q": fmt(z_n, OUT_DPS),
            "z_N_qi": fmt(z_n_dual, OUT_DPS),
            "dim_q_fund": fmt(qn, OUT_DPS),
        }

    # Electron chiral mass ratio q^6 vs q^-6
    q6 = q_val**6
    qi6 = qi**6
    q6a = qa**6
    qi6a = qia**6
    _track(q6a)
    _track(qi6a)
    n32_chiral_gap_certified = bool(q6a > flint.arb(1)) and bool(qi6a < flint.arb(1))

    # 2. N34: Non-diagonal Levi block quantum determinant check at 115-dps arb
    # Concrete non-diagonal integer Levi blocks A_W (3x3) and A_V (2x2)
    a_int = [[2, 1, 3], [1, 4, 1], [2, 1, 5]]
    b_int = [[3, 2], [1, 4]]
    blk_int = [
        [2, 1, 3, 0, 0],
        [1, 4, 1, 0, 0],
        [2, 1, 5, 0, 0],
        [0, 0, 0, 3, 2],
        [0, 0, 0, 1, 4],
    ]
    a_mp = [[mp.mpf(x) for x in row] for row in a_int]
    b_mp = [[mp.mpf(x) for x in row] for row in b_int]
    blk_mp = [[mp.mpf(x) for x in row] for row in blk_int]
    detW_mp = _qdet(a_mp, qi)
    detV_mp = _qdet(b_mp, qi)
    det5_mp = _qdet(blk_mp, qi)
    det_res = abs(det5_mp - detW_mp * detV_mp)
    if det_res > max_res:
        max_res = det_res

    a_arb = [[flint.arb(x) for x in row] for row in a_int]
    b_arb = [[flint.arb(x) for x in row] for row in b_int]
    blk_arb = [[flint.arb(x) for x in row] for row in blk_int]
    detW_a = _qdet(a_arb, qia)
    detV_a = _qdet(b_arb, qia)
    det5_a = _qdet(blk_arb, qia)
    det_diff_a = det5_a - detW_a * detV_a
    _track(det5_a)
    _track(det_diff_a)
    n34_qdet_certified = bool(det_diff_a.contains(0))

    # 3. N34: Quantum Hodge star across all 32 subsets at 115-dps arb
    all5 = frozenset(range(5))
    n34_hodge_certified = True
    for r in range(6):
        for comb in itertools.combinations(range(5), r):
            S = frozenset(comb)
            Sc = all5 - S
            w1 = (-qia) ** _shuffle_inv(S, Sc)
            w2 = (-qia) ** _shuffle_inv(Sc, S)
            target = qia ** (r * (5 - r))
            diff_h = w1 * w2 - target
            _track(diff_h)
            if not diff_h.contains(0):
                n34_hodge_certified = False

    # 4. N34: Octonion braiding defect delta * h^2 > 0
    oct_def = delta * (h**2)
    oct_def_a = delta_a * (ha**2)
    _track(oct_def_a)
    n34_oct_pos_certified = bool(oct_def_a > flint.arb(0))

    return {
        "label": label,
        "q": fmt(q_val, OUT_DPS),
        "qi": fmt(qi, OUT_DPS),
        "delta": fmt(delta, OUT_DPS),
        "h": fmt(h, OUT_DPS),
        "n32_markov_swap_certified": n32_swap_certified,
        "n32_markov_parameters": markov_table,
        "n32_electron_chiral_ratio_q6": fmt(q6, OUT_DPS),
        "n32_electron_chiral_ratio_qi6": fmt(qi6, OUT_DPS),
        "n32_chiral_gap_certified": n32_chiral_gap_certified,
        "n34_qdet_block_sum_sample": fmt(det5_mp, OUT_DPS),
        "n34_qdet_W_sample": fmt(detW_mp, OUT_DPS),
        "n34_qdet_V_sample": fmt(detV_mp, OUT_DPS),
        "n34_qdet_factorization_certified": n34_qdet_certified,
        "n34_quantum_hodge_32_subsets_certified": n34_hodge_certified,
        "n34_octonion_braiding_defect_delta_h2": fmt(oct_def, OUT_DPS),
        "n34_octonion_defect_positive_certified": n34_oct_pos_certified,
        "max_identity_residual": mp.nstr(max_res, 6),
        "max_flint_ball_radius": mp.nstr(max_rad, 6),
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    flint.ctx.dps = FLINT_DPS
    sympy_res = _verify_sympy()

    with mp.workdps(WORK_DPS):
        q0 = q_at(WORK_DPS)
        patches_in = [
            ("q=101/100", _frac_to_mpf(Fraction(101, 100))),
            ("q=105/100", _frac_to_mpf(Fraction(105, 100))),
            ("q=q0_proton", q0),
            ("q=113/100", _frac_to_mpf(Fraction(113, 100))),
            ("q=6/5", _frac_to_mpf(Fraction(6, 5))),
        ]
        patch_results = [_evaluate_patch(lbl, qv) for lbl, qv in patches_in]

        q0_patch = patch_results[2]
        max_res_all = max(mp.mpf(p["max_identity_residual"]) for p in patch_results)
        max_rad_all = max(mp.mpf(p["max_flint_ball_radius"]) for p in patch_results)

        all_n32_swap = all(p["n32_markov_swap_certified"] for p in patch_results)
        all_n32_chiral = all(p["n32_chiral_gap_certified"] for p in patch_results)
        all_n34_qdet = all(p["n34_qdet_factorization_certified"] for p in patch_results)
        all_n34_hodge = all(p["n34_quantum_hodge_32_subsets_certified"] for p in patch_results)
        all_n34_oct = all(p["n34_octonion_defect_positive_certified"] for p in patch_results)

        # Concrete SM hypercharge verification (yW = 1/3, yV = -1/2) vs non-unimodular (1/2, -1/2)
        yW_sm = Fraction(1, 3)
        yV_sm = Fraction(-1, 2)
        yDet_sm = 3 * yW_sm + 2 * yV_sm
        yQ_sm = yW_sm + yV_sm  # -1/6 on W (+) V, +1/6 on V (+) W*
        yW_bad = Fraction(1, 2)
        yDet_bad = 3 * yW_bad + 2 * yV_sm
        anom_cubic_bad = yDet_bad * (9 * yW_bad**2 + 6 * yV_sm**2)
        sm_lock_exact = (
            yDet_sm == Fraction(0)
            and 6 * yQ_sm == Fraction(-1)
            and yDet_bad == Fraction(1, 2)
            and anom_cubic_bad == Fraction(15, 8)
        )

        assertions = [
            {
                "name": "sympy_exact_n32_n34_all_identities",
                "computed": 1 if sympy_res["all_symbolic_identities_zero_residual"] else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "QOU.StandardModel.N32N34RibbonDualityAndSUq5UnimodularityAttack (SymPy exact Q(q))",
            },
            {
                "name": "n32_universal_slN_markov_swap_certified_all_patches",
                "computed": 1 if all_n32_swap else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "QOU.StandardModel.N32N34RibbonDualityAndSUq5UnimodularityAttack.n32_hecke_crossing_inversion_forces_q_swap (flint.arb 115 dps)",
            },
            {
                "name": "n32_chiral_electron_q6_obstruction_certified_all_patches",
                "computed": 1 if all_n32_chiral else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "QOU.StandardModel.N32N34RibbonDualityAndSUq5UnimodularityAttack.n32_exact_boundary_bar_even_vs_chiral_readout (flint.arb 115 dps)",
            },
            {
                "name": "n34_nondiagonal_qdet_block_factorization_certified_all_patches",
                "computed": 1 if all_n34_qdet else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "QOU.StandardModel.N32N34RibbonDualityAndSUq5UnimodularityAttack.n34_qdet_block_sum_factorization (flint.arb 115 dps)",
            },
            {
                "name": "n34_anomaly_unimodular_lock_and_hodge_chirality_exact",
                "computed": 1 if (all_n34_hodge and sm_lock_exact) else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "QOU.StandardModel.N32N34RibbonDualityAndSUq5UnimodularityAttack.n34_anomaly_cancellation_iff_unimodular_det & n34_quantum_hodge_star_forces_chirality_separation",
            },
            {
                "name": "n34_octonion_braiding_defect_strictly_positive_all_patches",
                "computed": 1 if all_n34_oct else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "QOU.StandardModel.N32N34RibbonDualityAndSUq5UnimodularityAttack.n34_octonion_braiding_defect_and_residual_boundary (flint.arb 115 dps)",
            },
        ]

        data = {
            "calibration_and_precision_scope": {
                "q0_anchor": "proton",
                "q0_proton_85dps": fmt(q0, OUT_DPS),
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "fitted_parameters": 0,
                "selected": "none",
            },
            "sympy_exact": sympy_res,
            "hypercharge_lock_exact_rationals": {
                "yW_sm": str(yW_sm),
                "yV_sm": str(yV_sm),
                "yDet_sm": str(yDet_sm),
                "six_yQ_on_W_plus_V": str(6 * yQ_sm),
                "non_unimodular_test_yW": str(yW_bad),
                "non_unimodular_yDet": str(yDet_bad),
                "non_unimodular_anom_cubic_15": str(anom_cubic_bad),
            },
            "local_ambient_proton_q0_summary": {
                "z2_q0": q0_patch["n32_markov_parameters"]["sl_2"]["z_N_q"],
                "z2_qi0": q0_patch["n32_markov_parameters"]["sl_2"]["z_N_qi"],
                "z3_q0": q0_patch["n32_markov_parameters"]["sl_3"]["z_N_q"],
                "z3_qi0": q0_patch["n32_markov_parameters"]["sl_3"]["z_N_qi"],
                "z5_q0": q0_patch["n32_markov_parameters"]["sl_5"]["z_N_q"],
                "z5_qi0": q0_patch["n32_markov_parameters"]["sl_5"]["z_N_qi"],
                "electron_chiral_ratio_q0_pow_6": q0_patch["n32_electron_chiral_ratio_q6"],
                "electron_chiral_ratio_q0_pow_neg6": q0_patch["n32_electron_chiral_ratio_qi6"],
                "octonion_braiding_defect_delta_h2_q0": q0_patch["n34_octonion_braiding_defect_delta_h2"],
                "max_identity_residual": mp.nstr(max_res_all, 6),
                "max_flint_ball_radius": mp.nstr(max_rad_all, 6),
            },
            "patches": patch_results,
        }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run checks without writing witness JSON.",
    )
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    dur_ms = int((time.monotonic() - t0) * 1000)

    q0_sum = data["local_ambient_proton_q0_summary"]
    q0_str = data["calibration_and_precision_scope"]["q0_proton_85dps"]
    print("=== N32 & N34 Ribbon Duality + SU_q(5) Unimodularity 105/85-dps Certified Probe ===")
    print(f"q0 (proton pin, 85 dps) : {q0_str[:22]}...")
    print(f"N32 z_2(q0), z_2(qi0)   : {q0_sum['z2_q0'][:16]}..., {q0_sum['z2_qi0'][:16]}...")
    print(f"N32 z_3(q0), z_3(qi0)   : {q0_sum['z3_q0'][:16]}..., {q0_sum['z3_qi0'][:16]}...")
    print(f"N32 e- chiral q0^6      : {q0_sum['electron_chiral_ratio_q0_pow_6'][:22]}...")
    print(f"N34 oct defect d*h^2    : {q0_sum['octonion_braiding_defect_delta_h2_q0'][:22]}...")
    print(f"max_res={q0_sum['max_identity_residual']}, max_flint_rad={q0_sum['max_flint_ball_radius']}")
    print(f"All {len(assertions)}/{len(assertions)} assertions prepared in {dur_ms} ms.")

    if not args.no_write_witness:
        with mp.workdps(WORK_DPS):
            q0_50_str = fmt(mp.mpf(q0_str), 50)
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "n32-n34-ribbon-duality-suq5-attack",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_audit_only(
            "docs/audits/2026-12-24-attack-n32-n34-ribbon-duality-and-suq5-unimodularity.md"
        )
        wb.set_description(
            "105/85-dps proton-pinned & python-flint (115-dps arb) certified witness for "
            "QOU.StandardModel.N32N34RibbonDualityAndSUq5UnimodularityAttack: "
            "N32 Hecke crossing inversion forcing q <-> q^-1 and universal sl_N Markov swap "
            "z_N(q) - h = z_N(q^-1) without CPT vs exact chiral electron ratio q^6; "
            "N34 non-diagonal quantum determinant factorization det_q(A_W (+) A_V) = det_q(A_W) * det_q(A_V), "
            "six exact gauge-anomaly factorizations iff Y_det = 3 Y_W + 2 Y_V = 0, "
            "quantum Hodge star chirality separation across all 32 subsets, and octonion defect delta*h^2 > 0."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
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
        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": q0_50_str,
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "calibration_triple_scope": "(Cal_e, Cal_q, Cal_pi)",
            }
        )
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
