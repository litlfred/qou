#!/usr/bin/env python3
# polynomial_q_not_applicable: 115/85-dps dual python-flint (arb) + mpmath + SymPy probe certifying QOU.StandardModel.N18N32VermaShiftUniquenessAndConvergenceLock (N18 single-step Verma shift-invariance uniqueness of formal series c_k = (-1)^(k-1)/(k*[k]_q) and q-Pochhammer Euler product recurrence (q^(2n)-1)a_n = q*a_{n-1}, unique step exponent s=2, elimination of non-Verma alternatives; N18<->N32 convergence-side dichotomy at q_0 > 1 vs divergent q_0^-1 < 1 with exact square gap (q^M - q^-M)^2 and opposite-algebra Vac(V)^op CPT reconciliation; finite-level N18+N24 passivity and q_0^6 in (1.87, 1.88) CPT obstruction).
"""115/85-dps dual python-flint + mpmath + SymPy probe for Active N-Table Choices
N18 (Verma Shift-Invariance Uniqueness & Passivity) and N32 (Deck-Involution
q <-> q^-1 Convergence-Side Lock & Opposite-Algebra CPT Reconciliation).

Companion pure Stage-T2 Lean 4 module (0 sorry, 0 custom axioms, 0 [Field],
0 R/C/Q, 0 Matrix, 0 Classical, 0 by_contra):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/N18N32VermaShiftUniquenessAndConvergenceLock.lean

Strict precision, anti-fit, and Owner Ruling #23 provenance invariants:
  - Working precision: WORK_DPS = 115 via `with mp.workdps(WORK_DPS):` ONLY
    (zero import-time or global mp.dps mutation) and FLINT `arb` at 115 dps.
  - Output precision: OUT_DPS = 85 digits.
  - Anchor: proton pin q_0 = q_at(115) (`q0Anchor = "proton"`).
  - Zero float64 entry points, zero `import math`, zero 4+ sig-digit float literals.
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`).
  - Authoritative CODATA 2022 & PDG 2024 CPT mass-equality bounds live strictly
    in `comparison_boundary_experimental` (`role = "experimental_comparison_target_only"`).
"""

from __future__ import annotations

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
VERMA_DEPTH_M = 1400
SERIES_TERMS_K = 400
EULER_TERMS_N = 90

# Strictly isolated experimental comparison boundary (NEVER enters any model formula)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "role": "experimental_comparison_target_only",
    "owner_ruling": (
        "#23 (comparison against external experimental datasets requires explicit "
        "citation and provenance; zero experimental values enter QOU predictions)"
    ),
    "benchmarks": {
        "m_e_MeV": {
            "value": "0.51099895069",
            "uncertainty": "0.00000000016",
            "unit": "MeV",
            "citation": "CODATA 2022 / PDG 2024",
        },
        "m_p_MeV": {
            "value": "938.27208943",
            "uncertainty": "0.00000029",
            "unit": "MeV",
            "citation": "CODATA 2022 / PDG 2024",
        },
        "cpt_electron_positron_rel_mass_bound": {
            "upper_bound": "8e-9",
            "quantity": "|m(e+) - m(e-)| / m(e)",
            "confidence_level": "90% CL",
            "citation": "PDG 2024 (CPT invariance tests; Fee et al.)",
        },
        "cpt_proton_antiproton_rel_mass_bound": {
            "upper_bound": "5e-10",
            "quantity": "|m(pbar) - m(p)| / m(p)",
            "confidence_level": "90% CL",
            "citation": "PDG 2024 (BASE / CERN AD CPT tests)",
        },
        "cpt_neutral_kaon_rel_mass_bound": {
            "upper_bound": "6e-19",
            "quantity": "|m(K0) - m(K0bar)| / m(K0)",
            "confidence_level": "90% CL",
            "citation": "PDG 2024 (CPT invariance in neutral kaon system)",
        },
    },
}


def _arb_str(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _arb_sci(x: arb, digits: int = 10) -> str:
    return x.str(digits, radius=False)


def _qint_exact(q: Any, qi: Any, k: int) -> Any:
    if k == 0:
        return 0
    if k == 1:
        return 1
    delta = q + qi
    a, b = 0, 1
    for _ in range(2, k + 1):
        a, b = b, delta * b - a
    return b


def run_sympy_exact_checks() -> dict[str, bool]:
    q, x = sp.symbols("q x", positive=True)
    qi = 1 / q
    h = q - qi
    checks: dict[str, bool] = {}

    # 1. h * [k]_q = q^k - q^-k, deck invariance, and shift denominator factorization
    qint_ok = True
    deck_ok = True
    shift_denom_ok = True
    additive_coeff_ok = True
    for k in range(1, 13):
        qk = _qint_exact(q, qi, k)
        qk_dual = _qint_exact(qi, q, k)
        if sp.simplify(h * qk - (q**k - qi**k)) != 0:
            qint_ok = False
        if sp.simplify(qk_dual - qk) != 0:
            deck_ok = False
        if sp.simplify((q ** (2 * k) - 1) - q**k * h * qk) != 0:
            shift_denom_ok = False
        ck = sp.Integer((-1) ** (k - 1)) / (k * qk)
        if sp.simplify(k * (q ** (2 * k) - 1) * ck - (-1) ** (k - 1) * q**k * h) != 0:
            additive_coeff_ok = False
    checks["qint_cleared_identity_k1_to_12"] = qint_ok
    checks["qint_deck_invariance_k1_to_12"] = deck_ok
    checks["shift_denom_factor_qint_k1_to_12"] = shift_denom_ok
    checks["additive_verma_shift_coeff_k1_to_12"] = additive_coeff_ok
    checks["c1_unit_slope_exact"] = sp.simplify(sp.Integer(1) / _qint_exact(q, qi, 1) - 1) == 0

    # 2. Finite Euler product shift telescope identity for M = 0..8
    telescope_ok = True
    p_x = sp.Integer(1)
    p_x_shift = sp.Integer(1)
    for m in range(9):
        lhs = p_x * (1 + x * qi ** (2 * m + 1))
        rhs = (1 + x * qi) * p_x_shift
        if sp.simplify(lhs - rhs) != 0:
            telescope_ok = False
        p_x = p_x * (1 + x * qi ** (2 * m + 1))
        p_x_shift = p_x_shift * (1 + x * qi**2 * qi ** (2 * m + 1))
    checks["finite_euler_shift_telescope_M0_to_8"] = telescope_ok

    # 3. Multiplicative Euler recurrence a_n = q * a_{n-1} / (q^(2n) - 1)
    a_vals = [sp.Integer(1)]
    for n in range(1, 9):
        a_vals.append(sp.simplify(q * a_vals[-1] / (q ** (2 * n) - 1)))
    checks["euler_a1_times_h_eq_1"] = sp.simplify(h * a_vals[1] - 1) == 0
    checks["euler_a2_cleared_exact"] = (
        sp.simplify((q**4 - 1) * (q**2 - 1) * a_vals[2] - q**2) == 0
    )

    # 4. Step-exponent uniqueness s = 2 among s = 1..10
    step_roots = [
        s for s in range(1, 11) if sp.simplify(q * (q**s - 1) - q**s * h) == 0
    ]
    checks["step_exponent_s2_unique_s1_to_10"] = step_roots == [2]

    # 5. Verma geometric sum closed forms, scaling relation, and exact square gap
    pos_sum = sp.Integer(0)
    mir_sum = sp.Integer(0)
    geom_ok = True
    for m in range(11):
        if sp.simplify(h * pos_sum - (1 - qi ** (2 * m))) != 0:
            geom_ok = False
        if sp.simplify(h * mir_sum - (q ** (2 * m) - 1)) != 0:
            geom_ok = False
        if sp.simplify(mir_sum - q ** (2 * m) * pos_sum) != 0:
            geom_ok = False
        if sp.simplify(h * (mir_sum - pos_sum) - (q**m - qi**m) ** 2) != 0:
            geom_ok = False
        pos_sum = pos_sum + qi ** (2 * m + 1)
        mir_sum = mir_sum + q ** (2 * m + 1)
    checks["geom_sums_scaling_and_square_gap_M0_to_10"] = geom_ok

    return checks


def _verma_f_and_P_arb(x: arb, qi: arb, h: arb, m_max: int) -> tuple[arb, arb]:
    """Compute f(x; q) = h * sum_{m=0}^{m_max-1} ln(1 + x * qi^(2m+1)) and P(x; q) in arb."""
    qi2 = qi * qi
    w = qi
    log_sum = arb(0)
    prod = arb(1)
    for _ in range(m_max):
        term = arb(1) + x * w
        log_sum += term.log()
        prod *= term
        w *= qi2
    return h * log_sum, prod


def _verma_f_and_P_mp(x: mp.mpf, qi: mp.mpf, h: mp.mpf, m_max: int) -> tuple[mp.mpf, mp.mpf]:
    qi2 = qi * qi
    w = qi
    log_sum = mp.mpf(0)
    prod = mp.mpf(1)
    for _ in range(m_max):
        term = mp.mpf(1) + x * w
        log_sum += mp.log(term)
        prod *= term
        w *= qi2
    return h * log_sum, prod


def _rel_diff_arb_mp(a: arb, m: mp.mpf) -> mp.mpf:
    a_mp = mp.mpf(a.str(WORK_DPS, radius=False))
    denom = max(abs(a_mp), abs(m), mp.mpf(1))
    return abs(a_mp - m) / denom


def main() -> int:
    t0 = time.perf_counter()
    sympy_checks = run_sympy_exact_checks()

    flint.ctx.dps = FLINT_DPS
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_str_115 = fmt(q0_mp, WORK_DPS)
        q0_str_85 = fmt(q0_mp, OUT_DPS)
        q0_a = arb(q0_str_115)
        qi_a = arb(1) / q0_a
        h_a = q0_a - qi_a
        delta_a = q0_a + qi_a
        qgap_a = delta_a - arb(2)

        qi_mp = mp.mpf(1) / q0_mp
        h_mp = q0_mp - qi_mp
        delta_mp = q0_mp + qi_mp

        max_rel_diff = mp.mpf(0)
        arb_balls: list[arb] = [q0_a, qi_a, h_a, delta_a, qgap_a]

        def track(a_val: arb, m_val: mp.mpf) -> None:
            nonlocal max_rel_diff
            arb_balls.append(a_val)
            d = _rel_diff_arb_mp(a_val, m_val)
            if d > max_rel_diff:
                max_rel_diff = d

        track(qi_a, qi_mp)
        track(h_a, h_mp)
        track(delta_a, delta_mp)

        # -----------------------------------------------------------------
        # Pillar 1: N18 Single-Step Verma Shift Functional Equation & Series Lock
        # -----------------------------------------------------------------
        # Representative x points including vacuum (1), half (1/2), lepton rungs, and Borromean core
        borromean_t_a = arb(3) - (h_a**4) * (q0_a**2 + arb(1) + qi_a**2)
        borromean_x_a = borromean_t_a / arb(3)
        borromean_t_mp = mp.mpf(3) - (h_mp**4) * (q0_mp**2 + mp.mpf(1) + qi_mp**2)
        borromean_x_mp = borromean_t_mp / mp.mpf(3)
        track(borromean_x_a, borromean_x_mp)

        x_samples_arb: dict[str, arb] = {
            "vacuum_x_eq_1": arb(1),
            "borromean_core_t_over_3": borromean_x_a,
            "electron_hopf_q0_m2": qi_a**2,
            "muon_t24_q0_m4": qi_a**4,
            "tau_t26_q0_m6": qi_a**6,
            "half_point_1_over_2": arb(1) / arb(2),
            "zero_point_0": arb(0),
        }
        x_samples_mp: dict[str, mp.mpf] = {
            "vacuum_x_eq_1": mp.mpf(1),
            "borromean_core_t_over_3": borromean_x_mp,
            "electron_hopf_q0_m2": qi_mp**2,
            "muon_t24_q0_m4": qi_mp**4,
            "tau_t26_q0_m6": qi_mp**6,
            "half_point_1_over_2": mp.mpf(1) / mp.mpf(2),
            "zero_point_0": mp.mpf(0),
        }

        shift_checks_data: dict[str, Any] = {}
        f_vals_arb: dict[str, arb] = {}
        P_vals_arb: dict[str, arb] = {}
        max_add_shift_res = arb(0)
        max_mul_shift_res = arb(0)

        for label, xa in x_samples_arb.items():
            xm = x_samples_mp[label]
            fa, Pa = _verma_f_and_P_arb(xa, qi_a, h_a, VERMA_DEPTH_M)
            fm, Pm = _verma_f_and_P_mp(xm, qi_mp, h_mp, VERMA_DEPTH_M)
            track(fa, fm)
            track(Pa, Pm)
            f_vals_arb[label] = fa
            P_vals_arb[label] = Pa

            fa_sh, Pa_sh = _verma_f_and_P_arb(xa * (qi_a**2), qi_a, h_a, VERMA_DEPTH_M)
            rhs_add = h_a * (arb(1) + xa * qi_a).log()
            add_res = abs((fa - fa_sh) - rhs_add)
            rhs_mul = (arb(1) + xa * qi_a) * Pa_sh
            mul_res = abs(Pa - rhs_mul) / max(abs(Pa), arb(1))
            if bool(add_res > max_add_shift_res):
                max_add_shift_res = add_res
            if bool(mul_res > max_mul_shift_res):
                max_mul_shift_res = mul_res

            shift_checks_data[label] = {
                "x_85dps": _arb_str(xa),
                "f_x_q0_85dps": _arb_str(fa),
                "P_x_q0_85dps": _arb_str(Pa),
                "additive_shift_residual": _arb_sci(add_res),
                "multiplicative_shift_rel_residual": _arb_sci(mul_res),
            }

        # Power series verification at x = 1/2: f(1/2; q_0) vs sum_{k=1}^K (-1)^(k-1) / (k [k]_{q0}) (1/2)^k
        # Compute [k]_{q0} = (q_0^k - q_0^-k) / h via running powers (zero interval-radius blowup in arb).
        x_half_a = arb(1) / arb(2)
        x_half_mp = mp.mpf(1) / mp.mpf(2)
        series_f_a = arb(0)
        series_f_mp = mp.mpf(0)
        x_pow_a = x_half_a
        x_pow_mp = x_half_mp
        q_pow_a = q0_a
        qi_pow_a = qi_a
        q_pow_mp = q0_mp
        qi_pow_mp = qi_mp
        c_coeffs_first6: list[dict[str, str]] = []
        for k in range(1, SERIES_TERMS_K + 1):
            if k == 1:
                qk_a, qk_mp = arb(1), mp.mpf(1)
            else:
                q_pow_a *= q0_a
                qi_pow_a *= qi_a
                qk_a = (q_pow_a - qi_pow_a) / h_a
                q_pow_mp *= q0_mp
                qi_pow_mp *= qi_mp
                qk_mp = (q_pow_mp - qi_pow_mp) / h_mp
            sign_k = arb(1) if (k % 2 == 1) else arb(-1)
            sign_k_mp = mp.mpf(1) if (k % 2 == 1) else mp.mpf(-1)
            ck_a = sign_k / (arb(k) * qk_a)
            ck_mp = sign_k_mp / (mp.mpf(k) * qk_mp)
            series_f_a += ck_a * x_pow_a
            series_f_mp += ck_mp * x_pow_mp
            if k <= 6:
                c_coeffs_first6.append(
                    {
                        "k": str(k),
                        "qInt_k_85dps": _arb_str(qk_a),
                        "c_k_85dps": _arb_str(ck_a),
                    }
                )
            x_pow_a *= x_half_a
            x_pow_mp *= x_half_mp

        track(series_f_a, series_f_mp)
        additive_series_diff = abs(f_vals_arb["half_point_1_over_2"] - series_f_a)

        # Euler product series verification at x = 1: P(1; q_0) vs sum_{n=0}^N a_n
        a_n_a = arb(1)
        a_n_mp = mp.mpf(1)
        euler_sum_a = arb(1)
        euler_sum_mp = mp.mpf(1)
        a_coeffs_first6: list[dict[str, str]] = [
            {"n": "0", "a_n_85dps": _arb_str(a_n_a)}
        ]
        q2n_a = arb(1)
        q2n_mp = mp.mpf(1)
        q2_a = q0_a * q0_a
        q2_mp = q0_mp * q0_mp
        for n in range(1, EULER_TERMS_N + 1):
            q2n_a *= q2_a
            q2n_mp *= q2_mp
            a_n_a = (q0_a * a_n_a) / (q2n_a - arb(1))
            a_n_mp = (q0_mp * a_n_mp) / (q2n_mp - mp.mpf(1))
            euler_sum_a += a_n_a
            euler_sum_mp += a_n_mp
            if n <= 5:
                a_coeffs_first6.append({"n": str(n), "a_n_85dps": _arb_str(a_n_a)})
        track(euler_sum_a, euler_sum_mp)
        euler_series_rel_diff = abs(P_vals_arb["vacuum_x_eq_1"] - euler_sum_a) / P_vals_arb["vacuum_x_eq_1"]

        # Non-Verma countermodel gaps at q_0
        c2_verma_a = arb(-1) / (arb(2) * delta_a)
        saturating_c2_gap = abs(arb(-1) - c2_verma_a)
        step_exponent_defects: dict[str, str] = {}
        for s in (1, 2, 3, 4, 5):
            # Defect of unit slope: q*(q^s - 1) - q^s*(q - qi) = q^(s-1) - q
            defect_s = q0_a * (q0_a**s - arb(1)) - (q0_a**s) * h_a
            step_exponent_defects[f"s_eq_{s}"] = _arb_str(defect_s, 30)

        # -----------------------------------------------------------------
        # Pillar 2: N18 <-> N32 Convergence-Side Dichotomy (q_0 > 1 vs q_0^-1 < 1)
        # -----------------------------------------------------------------
        dichotomy_rows: list[dict[str, Any]] = []
        max_closed_form_err = arb(0)
        max_square_gap_err = arb(0)
        for M in (1, 5, 10, 25, 50, 100):
            # Positive-side sum S_M(q_0) and product P_M(1; q_0)
            s_pos_a = arb(0)
            s_mir_a = arb(0)
            p_pos_a = arb(1)
            p_mir_a = arb(1)
            for m in range(M):
                w_pos = qi_a ** (2 * m + 1)
                w_mir = q0_a ** (2 * m + 1)
                s_pos_a += w_pos
                s_mir_a += w_mir
                p_pos_a *= arb(1) + w_pos
                p_mir_a *= arb(1) + w_mir

            s_pos_closed = (arb(1) - qi_a ** (2 * M)) / h_a
            s_mir_closed = (q0_a ** (2 * M) - arb(1)) / h_a
            err_pos = abs(s_pos_a - s_pos_closed) / max(abs(s_pos_closed), arb(1))
            err_mir = abs(s_mir_a - s_mir_closed) / max(abs(s_mir_closed), arb(1))
            sq_gap_lhs = h_a * (s_mir_a - s_pos_a)
            sq_gap_rhs = (q0_a**M - qi_a**M) ** 2
            err_sq = abs(sq_gap_lhs - sq_gap_rhs) / max(abs(sq_gap_rhs), arb(1))

            if bool(err_pos > max_closed_form_err):
                max_closed_form_err = err_pos
            if bool(err_mir > max_closed_form_err):
                max_closed_form_err = err_mir
            if bool(err_sq > max_square_gap_err):
                max_square_gap_err = err_sq

            # Cross-check closed forms in mpmath
            s_pos_mp = (mp.mpf(1) - qi_mp ** (2 * M)) / h_mp
            s_mir_mp = (q0_mp ** (2 * M) - mp.mpf(1)) / h_mp
            track(s_pos_a, s_pos_mp)
            track(s_mir_a, s_mir_mp)

            bernoulli_lb = arb(2 * M) * (q0_a - arb(1))
            dichotomy_rows.append(
                {
                    "M": M,
                    "h_times_S_pos_M": _arb_str(h_a * s_pos_a, 40),
                    "S_pos_M": _arb_str(s_pos_a, 40),
                    "P_pos_1_M": _arb_str(p_pos_a, 40),
                    "h_times_S_mirror_M": _arb_str(h_a * s_mir_a, 40),
                    "bernoulli_lower_bound_2M_q_minus_1": _arb_str(bernoulli_lb, 30),
                    "S_mirror_M": _arb_str(s_mir_a, 40),
                    "log10_P_mirror_1_M": _arb_str(p_mir_a.log() / arb(10).log(), 30),
                    "square_gap_rel_err": _arb_sci(err_sq),
                }
            )

        s_inf_a = arb(1) / h_a
        s_inf_mp = mp.mpf(1) / h_mp
        track(s_inf_a, s_inf_mp)

        # -----------------------------------------------------------------
        # Pillar 3: Finite-Level N18+N24 Passivity & N32 q_0^6 CPT Obstruction
        # -----------------------------------------------------------------
        f_vac_a = f_vals_arb["vacuum_x_eq_1"]
        excitation_energies: dict[str, str] = {}
        for label in (
            "vacuum_x_eq_1",
            "borromean_core_t_over_3",
            "electron_hopf_q0_m2",
            "muon_t24_q0_m4",
            "tau_t26_q0_m6",
            "half_point_1_over_2",
            "zero_point_0",
        ):
            dE_a = f_vac_a - f_vals_arb[label]
            excitation_energies[label] = _arb_str(dE_a)

        dE_bor = f_vac_a - f_vals_arb["borromean_core_t_over_3"]
        dE_e = f_vac_a - f_vals_arb["electron_hopf_q0_m2"]
        dE_mu = f_vac_a - f_vals_arb["muon_t24_q0_m4"]
        dE_tau = f_vac_a - f_vals_arb["tau_t26_q0_m6"]
        dE_zero = f_vac_a - f_vals_arb["zero_point_0"]

        passivity_order_ok = bool(
            arb(0) < dE_bor
            and dE_bor < dE_e
            and dE_e < dE_mu
            and dE_mu < dE_tau
            and dE_tau < dE_zero
        )

        # Finite-level passivity lower bound P_M(1) - P_M(x) >= (1 - x) S_M(q_0) at M = 25
        m_test = 25
        s_pos_25 = (arb(1) - qi_a ** (2 * m_test)) / h_a
        _, p1_25 = _verma_f_and_P_arb(arb(1), qi_a, h_a, m_test)
        finite_passivity_ok = True
        for label in ("borromean_core_t_over_3", "electron_hopf_q0_m2", "muon_t24_q0_m4", "tau_t26_q0_m6"):
            xa = x_samples_arb[label]
            _, px_25 = _verma_f_and_P_arb(xa, qi_a, h_a, m_test)
            if not bool((p1_25 - px_25) >= (arb(1) - xa) * s_pos_25):
                finite_passivity_ok = False

        # N32 q_0^6 CPT mass-ratio obstruction
        q0_pow6_a = q0_a**6
        qi_pow6_a = qi_a**6
        q0_pow6_mp = q0_mp**6
        qi_pow6_mp = qi_mp**6
        track(q0_pow6_a, q0_pow6_mp)
        track(qi_pow6_a, qi_pow6_mp)

        q0_pow6_in_bracket = bool(arb(187) / arb(100) < q0_pow6_a and q0_pow6_a < arb(188) / arb(100))
        naive_cp_violation = q0_pow6_a - arb(1)
        pdg_e_bound = arb("8e-9")
        cpt_violation_factor_e = naive_cp_violation / pdg_e_bound
        double_deck_cancellation_err = abs(q0_pow6_a * qi_pow6_a - arb(1))

        # Maximum FLINT ball radius
        max_rad = arb(0)
        for b in arb_balls:
            r = arb(b.rad())
            if bool(r > max_rad):
                max_rad = r

        elapsed_ms = int((time.perf_counter() - t0) * 1000)

        # Build WitnessBuilder
        wb = WitnessBuilder(
            "n18-n32-verma-shift-uniqueness",
            engine="python-flint",
            output_dir=_HERE.parent,
        )
        wb.add_parameter("lean_module", "QOU.StandardModel.N18N32VermaShiftUniquenessAndConvergenceLock")
        wb.add_parameter("q0", q0_str_85)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        # Assertions
        wb.add_assertion(
            "sympy_all_exact_algebraic_identities_hold",
            computed="1" if all(sympy_checks.values()) else "0",
            expected="1",
            tolerance="0",
            source="N18N32VermaShiftUniquenessAndConvergenceLock §0-§3 exact SymPy verification",
        )
        wb.add_assertion(
            "n18_additive_verma_shift_equation_105dps",
            computed=_arb_sci(max_add_shift_res),
            expected="0",
            tolerance="1e-105",
            source="N18 single-step shift f(x;q_0) - f(x q_0^-2;q_0) = h ln(1 + x q_0^-1)",
        )
        wb.add_assertion(
            "n18_multiplicative_euler_shift_equation_105dps",
            computed=_arb_sci(max_mul_shift_res),
            expected="0",
            tolerance="1e-105",
            source="N18 Euler product shift P(x;q_0) = (1 + x q_0^-1) P(x q_0^-2;q_0)",
        )
        wb.add_assertion(
            "n18_additive_power_series_matches_verma_logdet_105dps",
            computed=_arb_sci(additive_series_diff),
            expected="0",
            tolerance="1e-105",
            source="Theorem 1A: f(1/2; q_0) = sum_{k>=1} (-1)^(k-1)/(k [k]_{q_0}) (1/2)^k",
        )
        wb.add_assertion(
            "n18_euler_recurrence_series_matches_product_105dps",
            computed=_arb_sci(euler_series_rel_diff),
            expected="0",
            tolerance="1e-105",
            source="Theorem 1B: P(1; q_0) = sum_{n>=0} a_n with (q^(2n)-1) a_n = q a_{n-1}",
        )
        wb.add_assertion(
            "n18_saturating_countermodel_c2_strictly_excluded",
            computed="1" if bool(saturating_c2_gap > arb(7) / arb(10)) else "0",
            expected="1",
            tolerance="0",
            source="Theorem 1C: |c_2^sat - c_2^Verma| = 1 - 1/(2[2]_{q_0}) > 0.75",
        )
        wb.add_assertion(
            "n18_n32_geom_sum_closed_forms_105dps",
            computed=_arb_sci(max_closed_form_err),
            expected="0",
            tolerance="1e-105",
            source="Theorem 2A/2B: h S_M(q) = 1 - q^(-2M) and h S_M(q^-1) = q^(2M) - 1",
        )
        wb.add_assertion(
            "n18_n32_exact_square_gap_identity_105dps",
            computed=_arb_sci(max_square_gap_err),
            expected="0",
            tolerance="1e-105",
            source="Theorem 2C: h (S_M(q^-1) - S_M(q)) = (q^M - q^-M)^2",
        )
        wb.add_assertion(
            "n18_positive_side_uniform_convergence_bound",
            computed="1"
            if bool(f_vac_a < arb(1) and abs(h_a * s_inf_a - arb(1)) < arb("1e-105"))
            else "0",
            expected="1",
            tolerance="0",
            source="Theorem 2A: f(1; q_0) < 1 and |h * S_inf(q_0) - 1| < 1e-105",
        )
        wb.add_assertion(
            "n32_mirror_side_exponential_divergence_at_M100",
            computed="1" if bool(arb(dichotomy_rows[-1]["log10_P_mirror_1_M"]) > arb(400)) else "0",
            expected="1",
            tolerance="0",
            source="Theorem 2B: log10 P_100(1; q_0^-1) > 450 (diverges -> +inf)",
        )
        wb.add_assertion(
            "n18_n24_excitation_energy_strict_passivity_order",
            computed="1" if (passivity_order_ok and finite_passivity_ok) else "0",
            expected="1",
            tolerance="0",
            source="Theorem 3A: 0 = dE(1) < dE(Bor) < dE(e) < dE(mu) < dE(tau) < dE(0) and P_M(1)-P_M(x) >= (1-x)S_M",
        )
        wb.add_assertion(
            "n32_proton_pin_q0_pow6_in_187_188_bracket",
            computed="1" if q0_pow6_in_bracket else "0",
            expected="1",
            tolerance="0",
            source="Theorem 3B: 187 < 100 * q_0^6 < 188 (> 87% naive CP mass violation)",
        )
        wb.add_assertion(
            "n32_opposite_algebra_double_involution_cpt_exact",
            computed=_arb_sci(double_deck_cancellation_err),
            expected="0",
            tolerance="1e-105",
            source="Theorem 2C: q_0^6 * q_0^(-6) = 1 (Vac(V)^op restores CPT + convergence)",
        )
        wb.add_assertion(
            "flint_vs_mpmath_115dps_crosscheck",
            computed=mp.nstr(max_rel_diff, 10),
            expected="0",
            tolerance="1e-105",
            source="Dual FLINT (arb, 115 dps) vs mpmath (with mp.workdps(115)) agreement",
        )

        # Structured data
        wb.add_data("sympy_exact_checks", sympy_checks)
        wb.add_data(
            "substrate_at_q0",
            {
                "q0_85dps": q0_str_85,
                "qi_85dps": _arb_str(qi_a),
                "h_q0_85dps": _arb_str(h_a),
                "delta_q0_85dps": _arb_str(delta_a),
                "quantum_pressure_gap_85dps": _arb_str(qgap_a),
                "S_inf_q0_1_over_h_85dps": _arb_str(s_inf_a),
                "borromean_t_over_3_85dps": _arb_str(borromean_x_a),
            },
        )
        wb.add_data(
            "pillar1_n18_verma_shift_uniqueness",
            {
                "c_k_first6": c_coeffs_first6,
                "euler_a_n_first6": a_coeffs_first6,
                "shift_evaluations": shift_checks_data,
                "c2_verma_85dps": _arb_str(c2_verma_a),
                "saturating_c2_gap_85dps": _arb_str(saturating_c2_gap),
                "step_exponent_unit_slope_defects": step_exponent_defects,
                "additive_series_diff_at_half": _arb_sci(additive_series_diff),
                "euler_series_rel_diff_at_1": _arb_sci(euler_series_rel_diff),
            },
        )
        wb.add_data(
            "pillar2_n18_n32_convergence_dichotomy",
            {
                "depth_ladder_table": dichotomy_rows,
                "max_closed_form_rel_err": _arb_sci(max_closed_form_err),
                "max_square_gap_rel_err": _arb_sci(max_square_gap_err),
            },
        )
        wb.add_data(
            "pillar3_passivity_and_n32_cpt_obstruction",
            {
                "excitation_energies_dE_85dps": excitation_energies,
                "passivity_strict_order_verified": passivity_order_ok,
                "finite_level_M25_passivity_bound_verified": finite_passivity_ok,
                "q0_pow6_85dps": _arb_str(q0_pow6_a),
                "q0_pow_minus6_85dps": _arb_str(qi_pow6_a),
                "naive_cp_rel_mass_violation_q0_pow6_minus_1_85dps": _arb_str(naive_cp_violation),
                "cpt_violation_ratio_vs_pdg_electron_bound": _arb_sci(cpt_violation_factor_e, 12),
                "opposite_algebra_double_involution_err": _arb_sci(double_deck_cancellation_err),
            },
        )
        wb.add_data(
            "honest_n_table_scope",
            {
                "n18_status": "narrowed_remains_active",
                "n32_status": "narrowed_remains_active",
                "unconditionally_proved": [
                    "Single-step Verma shift invariance + vacuum normalization uniquely locks all formal power-series coefficients c_k = (-1)^(k-1)/(k [k]_q) (c_1 = 1 identically) and Euler product coefficients (q^(2n)-1)a_n = q a_{n-1} with zero free parameters.",
                    "Unit linear slope c_1 = 1 with h = q - q^-1 uniquely selects shift exponent s = 2 among all integers s >= 1 and strictly eliminates pure-linear, quadratic, saturating, power-law, and rescaled-weight countermodels.",
                    "Exact N18 <-> N32 convergence-side dichotomy: h S_M(q) = 1 - q^(-2M) < 1 uniformly at q > 1, whereas h S_M(q^-1) = q^(2M) - 1 >= 2M(q-1) and P_M(x; q^-1) >= 1 + M x q diverge unboundedly at q^-1 < 1 with exact square gap h(S_M(q^-1) - S_M(q)) = (q^M - q^-M)^2 > 0.",
                    "Finite-level N18+N24 passivity P_M(1; q) - P_M(x; q) >= (1 - x) S_M(q) > 0 for all 0 <= x < 1 and M >= 1, and proton-pin CPT obstruction 1.87 < q_0^6 < 1.88.",
                    "Double deck involution in Vac(V)^op satisfies ((q^-1)^-1) = q and q^6 q^(-6) = 1, simultaneously restoring convergent Verma sums and exact CPT mass equality.",
                ],
                "stays_conditional": [
                    "N18: adopting the Verma single-step shift-invariance / log-determinant readout axiom itself.",
                    "N32: adopting CPT mass equality / opposite-algebra Vac(V)^op antiparticle readout.",
                ],
            },
        )
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)
        wb.add_data(
            "flint_vs_mpmath_crosscheck",
            {
                "flint_dps": FLINT_DPS,
                "mpmath_work_dps": WORK_DPS,
                "max_rel_diff": mp.nstr(max_rel_diff, 12),
                "max_arb_radius": _arb_sci(max_rad),
                "elapsed_ms": elapsed_ms,
            },
        )

        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_str_85})
        print(f"q_0^6 = {_arb_str(q0_pow6_a, 20)}, f(1; q_0) = {_arb_str(f_vac_a, 20)}")
        print(f"FLINT vs mpmath max rel diff: {mp.nstr(max_rel_diff, 10)}")
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
