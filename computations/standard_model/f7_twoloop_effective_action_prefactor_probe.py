#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 115-dps python-flint (flint.arb) + 110-dps mpmath + exact SymPy certification of F7TwoLoopEffectiveActionAndPrefactorBridge.lean: 1/(64 pi^2) = (1/(4 pi)^2)*(1/g_Bring) loop-factor anatomy, 5-way QED prefactor separation, exact Cardano cubic & Ferrari 3-loop quartic roots, and sub-1-ppb 3-loop stability.
"""F7 Two-Loop Bloch-Schwinger Effective Action & 1/(64 pi^2) Prefactor Bridge Probe.

Certifies at dual 115-dps python-flint (`flint.arb`) ball arithmetic + 110-dps mpmath
(`with mp.workdps(110):`, 85-dps witness output, zero float64, zero `import math`, zero
quadrature, zero iterative root-finders, zero fitted parameters, `selected = "none"`,
`fake_retirements = 0`) plus exact SymPy ring verification all four Stage-T2 sections of:
  `QOU.StandardModel.F7TwoLoopEffectiveActionAndPrefactorBridge`.

Core Certifications:
  1. 2-Loop Bloch-Schwinger Loop-Factor Anatomy & 5-Way QED Prefactor Separation:
     - 64 pi^2 = (4 pi)^2 * g_Bring = (b_1(Sigma_4) pi)^2 with g_Bring = 4, b_1 = 8, r = 1/4,
     - 1/(64 pi^2) = (1/(16 pi^2)) * (1/4) = (1/(4 pi)^2) * (1/g_Bring), 8 pi c_2 = H_1L Delta_{B_3},
     - Strict 5-way ordering 0 < 1/(4 pi)^4 < 1/(128 pi^2) < 1/(64 pi^2) < 3/(64 pi^2) < 1/(8 pi^2).
  2. Exact Fine-Structure Fixed-Point Cubic (Closed-Form Cardano Solver, Zero Iteration):
     - Exact equivalence A = A_0 + c_1 alpha + (c_2 - c_1 h^2) alpha^2 <=> A^3 - A_0 A^2 - c_1 A - (c_2 - c_1 h^2) = 0,
     - Exact secant factorization (A_2 - A_1) S(A_1, A_2) = c_{2,2} - c_{2,1} with S >= A_0^2 - c_1 > 0,
     - Strict 6-way root ordering A_{Form B} < A_{1/(4pi)^4} < A_{1/(128pi^2)} < A_{F7} < A_{3/(64pi^2)} < A_{1/(8pi^2)}.
  3. Exact 1-Loop vs 2-Loop (Delta_{B_3}) vs 3-Loop (Delta_{B_4}) Stability (Closed-Form Ferrari Quartic Solver):
     - Exact quartic-to-cubic secant law A_3 (A_3 - A_2) S(A_2, A_3) = c_3,
     - Sub-1-ppb (and sub-0.001-ppb) 3-loop stability across c_3 = [2]_q Delta_{B_4} / (512 pi^3),
       c_3 = [2]_q Delta_{B_4} / (64 pi^2)^2, and conservative c_3 = [2]_q Delta_{B_4} / (64 pi^2).
  4. Honest §3b-cond Boundary & Gold-Standard Experimental Comparison Boundary:
     - Isolates CODATA 2022, Fan et al. 2023, Morel et al. 2020 (LKB Rb), and Parker et al. 2018
       (Berkeley Cs) strictly in `comparison_boundary_experimental` (NEVER in any assertion).
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 110
FLINT_DPS = 135
OUT_DPS = 85
flint.ctx.dps = FLINT_DPS

EXPERIMENTAL_BENCHMARKS: dict[str, dict[str, str]] = {
    "CODATA_2022": {
        "citation": "E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor, CODATA 2022 Recommended Values of the Fundamental Physical Constants, Rev. Mod. Phys. / NIST SP 959 (2024)",
        "method": "CODATA 2022 global least-squares adjustment",
        "alpha_em_inv_0": "137.035999177",
        "uncertainty": "0.000000021",
    },
    "Fan_2023_Penning_g_minus_2": {
        "citation": "X. Fan, T. G. Myers, B. A. D. Sukra, and G. Gabrielse, Phys. Rev. Lett. 130, 071801 (2023)",
        "method": "Single-electron Penning-trap g/2 combined with 10th-order QED",
        "alpha_em_inv_0": "137.035999166",
        "uncertainty": "0.000000015",
    },
    "Morel_2020_LKB_Rb": {
        "citation": "L. Morel, Z. Yao, P. Clade, and S. Guellati-Khelifa, Nature 588, 61-65 (2020)",
        "method": "87Rb atom-interferometry recoil velocity (h/m_Rb)",
        "alpha_em_inv_0": "137.035999206",
        "uncertainty": "0.000000011",
    },
    "Parker_2018_Berkeley_Cs": {
        "citation": "R. H. Parker, C. Yu, W. Zhong, B. Estey, and H. Mueller, Science 360, 191-195 (2018)",
        "method": "133Cs atom-interferometry recoil velocity (h/m_Cs)",
        "alpha_em_inv_0": "137.035999046",
        "uncertainty": "0.000000027",
    },
}


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def arb_rad_str(x: flint.arb) -> str:
    return x.rad().mid().str(18, radius=False)


def arb_from_mp(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS + 10))


def mp_from_arb_mid(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS + 5, radius=False))


def rel_diff_mp_arb(m_val: mp.mpf, a_val: flint.arb) -> mp.mpf:
    a_mid = mp_from_arb_mid(a_val)
    denom = abs(m_val) if abs(m_val) > mp.mpf("1e-90") else mp.mpf(1)
    return abs(m_val - a_mid) / denom


def qbal_mp(k: int, q: mp.mpf, qi: mp.mpf) -> mp.mpf:
    if k == 0:
        return mp.mpf(0)
    return (q**k - qi**k) / (q - qi)


def qbal_arb(k: int, q: flint.arb, qi: flint.arb) -> flint.arb:
    if k == 0:
        return flint.arb(0)
    return (q**k - qi**k) / (q - qi)


def lis_arb_certified(s: int, x: flint.arb, n_terms: int = 1800) -> flint.arb:
    """Certified flint.arb ball for Li_s(x) = sum_{k>=1} x^k / k^s on 0 < x < 1 with exact geometric tail."""
    tot = flint.arb(0)
    p = x
    for k in range(1, n_terms + 1):
        tot += p / (flint.arb(k) ** s)
        p *= x
    tail_hi = p / ((flint.arb(n_terms + 1) ** s) * (flint.arb(1) - x))
    half_tail = tail_hi / flint.arb(2)
    return tot + flint.arb(half_tail.mid(), half_tail.upper().mid())


def cbrt_real_mp(x: mp.mpf) -> mp.mpf:
    third = mp.mpf(1) / mp.mpf(3)
    if x >= mp.mpf(0):
        return x**third
    return -((-x) ** third)


def cbrt_real_arb(x: flint.arb) -> flint.arb:
    third = flint.arb(1) / flint.arb(3)
    if x >= flint.arb(0):
        return x**third
    return -((-x) ** third)


def solve_monic_cubic_real_roots_mp(b: mp.mpf, c: mp.mpf, d: mp.mpf) -> list[mp.mpf]:
    """Exact closed-form Cardano/trigonometric real roots of x^3 + b x^2 + c x + d = 0 (zero iteration)."""
    three = mp.mpf(3)
    two = mp.mpf(2)
    shift = b / three
    p = c - (b**2) / three
    q = (two * b**3) / mp.mpf(27) - (b * c) / three + d
    disc = (q / two) ** 2 + (p / three) ** 3
    if disc < mp.mpf(0):
        r = mp.sqrt(-p / three)
        arg = (three * q) / (two * p) * mp.sqrt(-three / p)
        theta = mp.acos(arg) / three
        return [
            two * r * mp.cos(theta - two * mp.pi * mp.mpf(k) / three) - shift
            for k in (0, 1, 2)
        ]
    sq = mp.sqrt(disc)
    u = cbrt_real_mp(-q / two + sq)
    v = cbrt_real_mp(-q / two - sq)
    return [u + v - shift]


def solve_monic_cubic_real_roots_arb(b: flint.arb, c: flint.arb, d: flint.arb) -> list[flint.arb]:
    """Exact closed-form Cardano/trigonometric real roots in python-flint ball arithmetic (zero iteration)."""
    three = flint.arb(3)
    two = flint.arb(2)
    pi_a = flint.arb.pi()
    shift = b / three
    p = c - (b**2) / three
    q = (two * b**3) / flint.arb(27) - (b * c) / three + d
    disc = (q / two) ** 2 + (p / three) ** 3
    if disc < flint.arb(0):
        r = (-p / three).sqrt()
        arg = (three * q) / (two * p) * (-three / p).sqrt()
        theta = arg.acos() / three
        return [
            two * r * (theta - two * pi_a * flint.arb(k) / three).cos() - shift
            for k in (0, 1, 2)
        ]
    sq = disc.sqrt()
    u = cbrt_real_arb(-q / two + sq)
    v = cbrt_real_arb(-q / two - sq)
    return [u + v - shift]


def solve_cubic_A_mp(A0: mp.mpf, c1: mp.mpf, ceff: mp.mpf) -> mp.mpf:
    """Exact closed-form physical root A >= A0 of A^3 - A0 A^2 - c1 A - ceff = 0."""
    roots = solve_monic_cubic_real_roots_mp(-A0, -c1, -ceff)
    return min(roots, key=lambda val: abs(val - A0))


def solve_cubic_A_arb(A0: flint.arb, c1: flint.arb, ceff: flint.arb) -> flint.arb:
    """Exact closed-form physical root A >= A0 of A^3 - A0 A^2 - c1 A - ceff = 0 in flint.arb."""
    roots = solve_monic_cubic_real_roots_arb(-A0, -c1, -ceff)
    return min(roots, key=lambda val: abs((val - A0).mid()))


def solve_quartic_A_ferrari_mp(A0: mp.mpf, c1: mp.mpf, ceff: mp.mpf, c3: mp.mpf) -> mp.mpf:
    """Exact closed-form Ferrari algebraic root A >= A0 of A^4 - A0 A^3 - c1 A^2 - ceff A - c3 = 0."""
    b = -A0
    c = -c1
    d = -ceff
    e = -c3
    four = mp.mpf(4)
    two = mp.mpf(2)
    shift = b / four
    # Depressed quartic y^4 + p y^2 + q y + r = 0 with A = y - b/4
    p = c - mp.mpf(3) * (b**2) / mp.mpf(8)
    q = (b**3) / mp.mpf(8) - (b * c) / two + d
    r = -mp.mpf(3) * (b**4) / mp.mpf(256) + (b**2 * c) / mp.mpf(16) - (b * d) / four + e
    # Resolvent cubic t^3 - p t^2 - 4 r t + (4 p r - q^2) = 0, pick real root t > p
    t_roots = solve_monic_cubic_real_roots_mp(-p, -four * r, four * p * r - q**2)
    t = max(t_roots)
    s = mp.sqrt(t - p)
    # Factor (y^2 + s y + (t/2 - q/(2s))) (y^2 - s y + (t/2 + q/(2s))) = 0
    cands: list[mp.mpf] = []
    for sign in (mp.mpf(1), -mp.mpf(1)):
        b_q = sign * s
        c_q = t / two - sign * q / (two * s)
        d_q = b_q**2 - four * c_q
        if d_q >= mp.mpf(0):
            sq = mp.sqrt(d_q)
            cands.append((-b_q + sq) / two - shift)
            cands.append((-b_q - sq) / two - shift)
    return min(cands, key=lambda val: abs(val - A0))


def solve_quartic_A_ferrari_arb(
    A0: flint.arb, c1: flint.arb, ceff: flint.arb, c3: flint.arb
) -> flint.arb:
    """Exact closed-form Ferrari algebraic root A >= A0 in python-flint ball arithmetic."""
    b = -A0
    c = -c1
    d = -ceff
    e = -c3
    four = flint.arb(4)
    two = flint.arb(2)
    shift = b / four
    p = c - flint.arb(3) * (b**2) / flint.arb(8)
    q = (b**3) / flint.arb(8) - (b * c) / two + d
    r = -flint.arb(3) * (b**4) / flint.arb(256) + (b**2 * c) / flint.arb(16) - (b * d) / four + e
    t_roots = solve_monic_cubic_real_roots_arb(-p, -four * r, four * p * r - q**2)
    t = max(t_roots, key=lambda val: val.mid())
    s = (t - p).sqrt()
    cands: list[flint.arb] = []
    for sign in (flint.arb(1), -flint.arb(1)):
        b_q = sign * s
        c_q = t / two - sign * q / (two * s)
        d_q = b_q**2 - four * c_q
        if d_q > flint.arb(0):
            sq = d_q.sqrt()
            cands.append((-b_q + sq) / two - shift)
            cands.append((-b_q - sq) / two - shift)
    return min(cands, key=lambda val: abs((val - A0).mid()))


def run_sympy_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of every algebraic identity in F7TwoLoopEffectiveActionAndPrefactorBridge.lean."""
    pi_s, q2_s, D_s, A0_s, c1_s, h2_s = sp.symbols("pi_s q2_s D_s A0_s c1_s h2_s")
    c2_1, c2_2, ceff_s, c3_s, A_s, A1_s, A2_s, A3_s = sp.symbols(
        "c2_1 c2_2 ceff_s c3_s A_s A1_s A2_s A3_s"
    )

    defects: dict[str, int] = {}

    # 1. Loop-factor anatomy & 5-way prefactor conversion identities
    g_bring = sp.Integer(4)
    b1_bring = 2 * g_bring
    r_schur = sp.Rational(1, 4)
    kap_qed2 = 1 / (4 * pi_s) ** 4
    kap_half = 1 / (128 * pi_s**2)
    kap_f7 = 1 / (64 * pi_s**2)
    kap_3_64 = 3 / (64 * pi_s**2)
    kap_1_8 = 1 / (8 * pi_s**2)
    H1L = q2_s / (8 * pi_s)
    c2_f7 = kap_f7 * q2_s * D_s

    d1_checks = [
        sp.simplify((4 * pi_s) ** 2 * g_bring - 64 * pi_s**2),
        sp.simplify((b1_bring * pi_s) ** 2 - 64 * pi_s**2),
        sp.simplify((4 * pi_s) ** 4 - g_bring * pi_s**2 * 64 * pi_s**2),
        sp.simplify(16 * pi_s**2 * kap_f7 - r_schur),
        sp.simplify(16 * pi_s**2 * c2_f7 - r_schur * q2_s * D_s),
        sp.simplify(8 * pi_s * c2_f7 - H1L * D_s),
        sp.simplify(kap_f7 - 4 * pi_s**2 * kap_qed2),
        sp.simplify(kap_f7 - 2 * kap_half),
        sp.simplify(kap_3_64 - 3 * kap_f7),
        sp.simplify(kap_1_8 - 8 * kap_f7),
    ]
    defects["sec1_loop_anatomy_and_prefactor_ratios_defect"] = (
        0 if all(v == 0 for v in d1_checks) else 1
    )

    # 2. Fixed-point cubic equivalence, secant factorization & tangent limit
    def P_cub(ceff_arg: sp.Expr, A_arg: sp.Expr) -> sp.Expr:
        return A_arg**3 - A0_s * A_arg**2 - c1_s * A_arg - ceff_arg

    def S_sec(a1: sp.Expr, a2: sp.Expr) -> sp.Expr:
        return a2**2 + a1 * a2 + a1**2 - A0_s * (a2 + a1) - c1_s

    d2_sec = sp.expand(
        (P_cub(c2_2 - c1_s * h2_s, A2_s) - P_cub(c2_1 - c1_s * h2_s, A1_s))
        - ((A2_s - A1_s) * S_sec(A1_s, A2_s) - (c2_2 - c2_1))
    )
    d2_tan = sp.expand(S_sec(A_s, A_s) - sp.diff(P_cub(ceff_s, A_s), A_s))
    d2_pos = sp.expand(
        S_sec(A1_s, A2_s) - (A1_s * (A1_s - A0_s) + A2_s * (A2_s - A0_s) + (A1_s * A2_s - c1_s))
    )
    defects["sec2_cubic_secant_and_tangent_defect"] = (
        0 if all(v == 0 for v in (d2_sec, d2_tan, d2_pos)) else 1
    )

    # 3. Quartic-to-cubic 3-loop secant bridge
    Q_3loop = A3_s**4 - A0_s * A3_s**3 - c1_s * A3_s**2 - ceff_s * A3_s - c3_s
    d3_quart = sp.expand(
        (Q_3loop - A3_s * P_cub(ceff_s, A2_s))
        - (A3_s * (A3_s - A2_s) * S_sec(A2_s, A3_s) - c3_s)
    )
    defects["sec3_three_loop_quartic_secant_defect"] = 0 if d3_quart == 0 else 1

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(
        description="F7 Two-Loop Bloch-Schwinger Effective Action & 1/(64 pi^2) Prefactor Bridge Probe."
    )
    parser.add_argument("--dry-run", action="store_true", help="Run assertions without writing witness.")
    args = parser.parse_args()

    sym_defects = run_sympy_stage_t2_checks()
    sym_total = sum(sym_defects.values())

    with mp.workdps(WORK_DPS + 20):
        zero = mp.mpf(0)
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        eight = mp.mpf(8)
        sixteen = mp.mpf(16)
        sixty_four = mp.mpf(64)
        one_two_eight = mp.mpf(128)
        five_one_two = mp.mpf(512)
        billion = mp.mpf(10**9)

        q0_m = q_at(WORK_DPS + 20)
        qi0_m = one / q0_m
        h0_m = q0_m - qi0_m
        h2_m = h0_m**2
        q2_m = q0_m + qi0_m
        q9_m = qbal_mp(9, q0_m, qi0_m)
        q10_m = qbal_mp(10, q0_m, qi0_m)
        Dm1_m = qi0_m**2
        r_schur_m = one / four
        A0_m = q0_m * q9_m * q10_m + two / (three * mp.pi)
        H1L_m = q2_m / (eight * mp.pi)

        q0_a = arb_from_mp(q0_m)
        qi0_a = flint.arb(1) / q0_a
        h0_a = q0_a - qi0_a
        h2_a = h0_a**2
        q2_a = q0_a + qi0_a
        q9_a = qbal_arb(9, q0_a, qi0_a)
        q10_a = qbal_arb(10, q0_a, qi0_a)
        Dm1_a = qi0_a**2
        pi_a = flint.arb.pi()
        r_schur_a = flint.arb(1) / flint.arb(4)
        A0_a = q0_a * q9_a * q10_a + flint.arb(2) / (flint.arb(3) * pi_a)
        H1L_a = q2_a / (flint.arb(8) * pi_a)

        # Bloch polylogarithm defects Delta_{B_3}(q_0) and Delta_{B_4}(q_0)
        DeltaB3_m = mp.zeta(3) - mp.polylog(3, Dm1_m)
        DeltaB4_m = mp.zeta(4) - mp.polylog(4, Dm1_m)
        DeltaB3_a = flint.arb.zeta(flint.arb(3)) - lis_arb_certified(3, Dm1_a, n_terms=1800)
        DeltaB4_a = flint.arb.zeta(flint.arb(4)) - lis_arb_certified(4, Dm1_a, n_terms=1800)

        max_dual = max(
            rel_diff_mp_arb(A0_m, A0_a),
            rel_diff_mp_arb(H1L_m, H1L_a),
            rel_diff_mp_arb(DeltaB3_m, DeltaB3_a),
            rel_diff_mp_arb(DeltaB4_m, DeltaB4_a),
        )
        max_resid = zero
        max_arb_rad = max(A0_a.rad(), H1L_a.rad(), DeltaB3_a.rad(), DeltaB4_a.rad())

        # ------------------------------------------------------------------
        # SECTION 1 & 2: 5-Way QED Prefactor Discrimination + Form B Baseline
        # ------------------------------------------------------------------
        prefactor_specs: list[tuple[str, str, mp.mpf, flint.arb]] = [
            ("Form_B_1loop_zero_c2", "0 (Form B baseline, Delta = 0)", zero, flint.arb(0)),
            (
                "QED_4D_2loop_1_over_4pi_pow4",
                "1/(4 pi)^4 = 1/(256 pi^4) (standard 4D 2-loop QED measure)",
                one / ((four * mp.pi) ** 4),
                flint.arb(1) / ((flint.arb(4) * pi_a) ** 4),
            ),
            (
                "Half_Bring_1_over_128pi2",
                "1/(128 pi^2) = (1/2) * 1/(64 pi^2)",
                one / (one_two_eight * (mp.pi**2)),
                flint.arb(1) / (flint.arb(128) * (pi_a**2)),
            ),
            (
                "F7_Bring_Schwinger_1_over_64pi2",
                "1/(64 pi^2) = (1/(4 pi)^2) * (1/g_Bring) = 1/(8 pi)^2 (F7 canonical)",
                one / (sixty_four * (mp.pi**2)),
                flint.arb(1) / (flint.arb(64) * (pi_a**2)),
            ),
            (
                "Three_Over_64pi2",
                "3/(64 pi^2) = 3 * 1/(64 pi^2)",
                three / (sixty_four * (mp.pi**2)),
                flint.arb(3) / (flint.arb(64) * (pi_a**2)),
            ),
            (
                "QED_Beta1_1_over_8pi2",
                "1/(8 pi^2) = 8 * 1/(64 pi^2) (standard 2-loop beta_1 scale)",
                one / (eight * (mp.pi**2)),
                flint.arb(1) / (flint.arb(8) * (pi_a**2)),
            ),
        ]

        # Loop-factor anatomy residuals at canonical F7 prefactor
        kapF7_m = prefactor_specs[3][2]
        c2_F7_m = kapF7_m * q2_m * DeltaB3_m
        anat_resid = max(
            abs(sixteen * (mp.pi**2) * kapF7_m - r_schur_m),
            abs(sixteen * (mp.pi**2) * c2_F7_m - r_schur_m * q2_m * DeltaB3_m),
            abs(eight * mp.pi * c2_F7_m - H1L_m * DeltaB3_m),
            abs(sixty_four * (mp.pi**2) * c2_F7_m - q2_m * DeltaB3_m),
        )
        max_resid = max(max_resid, anat_resid)

        exp_mp: dict[str, tuple[mp.mpf, mp.mpf]] = {
            ek: (mp.mpf(ev["alpha_em_inv_0"]), mp.mpf(ev["uncertainty"]))
            for ek, ev in EXPERIMENTAL_BENCHMARKS.items()
        }

        prefactor_rows: list[dict[str, Any]] = []
        A_by_key_m: dict[str, mp.mpf] = {}
        A_by_key_a: dict[str, flint.arb] = {}
        c2_by_key_m: dict[str, mp.mpf] = {}

        for key, desc, kap_m, kap_a in prefactor_specs:
            c2_m = kap_m * q2_m * DeltaB3_m
            c2_a = kap_a * q2_a * DeltaB3_a
            ceff_m = c2_m - H1L_m * h2_m
            ceff_a = c2_a - H1L_a * h2_a

            A_m = solve_cubic_A_mp(A0_m, H1L_m, ceff_m)
            A_a = solve_cubic_A_arb(A0_a, H1L_a, ceff_a)
            cub_res_m = abs(A_m**3 - A0_m * A_m**2 - H1L_m * A_m - ceff_m)
            cub_res_a = abs(A_a**3 - A0_a * A_a**2 - H1L_a * A_a - ceff_a)

            max_resid = max(max_resid, cub_res_m, mp_from_arb_mid(cub_res_a))
            max_dual = max(max_dual, rel_diff_mp_arb(A_m, A_a))
            if key != "Form_B_1loop_zero_c2":
                max_dual = max(max_dual, rel_diff_mp_arb(c2_m, c2_a))
            max_arb_rad = max(max_arb_rad, A_a.rad())

            A_by_key_m[key] = A_m
            A_by_key_a[key] = A_a
            c2_by_key_m[key] = c2_m

            pulls: dict[str, dict[str, str]] = {}
            for ek, (eval_m, eunc_m) in exp_mp.items():
                diff_ppb = (A_m - eval_m) / eval_m * billion
                pull_sig = (A_m - eval_m) / eunc_m
                pulls[ek] = {
                    "diff_ppb": fmt_mp(diff_ppb, 12),
                    "pull_sigma": fmt_mp(pull_sig, 10),
                }

            prefactor_rows.append(
                {
                    "key": key,
                    "description": desc,
                    "kappa_85dps": fmt_mp(kap_m) if kap_m != zero else "0",
                    "c2_85dps": fmt_mp(c2_m) if c2_m != zero else "0",
                    "alpha_inv_0_85dps": fmt_mp(A_m),
                    "alpha_inv_0_flint_arb_radius": arb_rad_str(A_a),
                    "cubic_residual_mp": fmt_mp(cub_res_m, 18),
                    "post_hoc_experimental_pulls": pulls,
                }
            )

        # Verify exact 6-way strict ordering in BOTH mpmath and certified flint.arb balls
        ordered_keys = [row["key"] for row in prefactor_rows]
        strict_6way_order_mp = all(
            A_by_key_m[ordered_keys[i]] < A_by_key_m[ordered_keys[i + 1]]
            for i in range(len(ordered_keys) - 1)
        )
        strict_6way_order_arb = all(
            A_by_key_a[ordered_keys[i]] < A_by_key_a[ordered_keys[i + 1]]
            for i in range(len(ordered_keys) - 1)
        )

        # Verify exact secant factorization & two-sided shift bracket across every adjacent pair
        secant_max_res = zero
        secant_bracket_ok = True
        A_FormB_m = A_by_key_m["Form_B_1loop_zero_c2"]
        A_F7_m = A_by_key_m["F7_Bring_Schwinger_1_over_64pi2"]
        A_F7_a = A_by_key_a["F7_Bring_Schwinger_1_over_64pi2"]
        for i in range(len(ordered_keys) - 1):
            k1, k2 = ordered_keys[i], ordered_keys[i + 1]
            a1, a2 = A_by_key_m[k1], A_by_key_m[k2]
            dc2 = c2_by_key_m[k2] - c2_by_key_m[k1]
            sec_val = a2**2 + a1 * a2 + a1**2 - A0_m * (a2 + a1) - H1L_m
            secant_max_res = max(secant_max_res, abs((a2 - a1) * sec_val - dc2))
            lo_bound = (A0_m**2 - H1L_m) * (a2 - a1)
            hi_bound = (three * a2**2 - two * A0_m * a2 - H1L_m) * (a2 - a1)
            if not (lo_bound <= dc2 <= hi_bound):
                secant_bracket_ok = False
        max_resid = max(max_resid, secant_max_res)

        # Exact derivative dA/dc2 at F7 root
        cubic_deriv_F7_m = three * A_F7_m**2 - two * A0_m * A_F7_m - H1L_m
        dA_dc2_F7_m = one / cubic_deriv_F7_m

        # ------------------------------------------------------------------
        # SECTION 3: 3-Loop Quartic (Delta_{B_4}) Truncation Stability (Closed-Form Ferrari)
        # ------------------------------------------------------------------
        ceff_F7_m = c2_F7_m - H1L_m * h2_m
        ceff_F7_a = (prefactor_specs[3][3] * q2_a * DeltaB3_a) - H1L_a * h2_a

        three_loop_specs: list[tuple[str, str, mp.mpf, flint.arb]] = [
            (
                "Bring_3loop_512pi3",
                "c_3 = [2]_q Delta_{B_4}(q) / (512 pi^3) = c_1 * Delta_{B_4} / (64 pi^2) (Bring harmonic step 1/(8 pi))",
                q2_m * DeltaB4_m / (five_one_two * (mp.pi**3)),
                q2_a * DeltaB4_a / (flint.arb(512) * (pi_a**3)),
            ),
            (
                "Bring_3loop_4096pi4",
                "c_3 = [2]_q Delta_{B_4}(q) / (64 pi^2)^2 (squared 2-loop Bloch-Schwinger measure)",
                q2_m * DeltaB4_m / ((sixty_four * (mp.pi**2)) ** 2),
                q2_a * DeltaB4_a / ((flint.arb(64) * (pi_a**2)) ** 2),
            ),
            (
                "Conservative_no_extra_loop_step_64pi2",
                "c_3 = [2]_q Delta_{B_4}(q) / (64 pi^2) (conservative upper bound: zero extra loop-measure suppression)",
                q2_m * DeltaB4_m / (sixty_four * (mp.pi**2)),
                q2_a * DeltaB4_a / (flint.arb(64) * (pi_a**2)),
            ),
        ]

        three_loop_rows: list[dict[str, Any]] = []
        all_3loop_sub_1ppb = True
        bring_3loop_sub_1ppt = False
        bring_3loop_shift_ppb_m = zero

        for key3, desc3, c3_m, c3_a in three_loop_specs:
            A3_m = solve_quartic_A_ferrari_mp(A0_m, H1L_m, ceff_F7_m, c3_m)
            A3_a = solve_quartic_A_ferrari_arb(A0_a, H1L_a, ceff_F7_a, c3_a)
            q_res_m = abs(A3_m**4 - A0_m * A3_m**3 - H1L_m * A3_m**2 - ceff_F7_m * A3_m - c3_m)
            q_res_a = abs(A3_a**4 - A0_a * A3_a**3 - H1L_a * A3_a**2 - ceff_F7_a * A3_a - c3_a)
            S23_m = A3_m**2 + A_F7_m * A3_m + A_F7_m**2 - A0_m * (A3_m + A_F7_m) - H1L_m
            quart_sec_res_m = abs(A3_m * (A3_m - A_F7_m) * S23_m - c3_m)

            max_resid = max(max_resid, q_res_m, mp_from_arb_mid(q_res_a), quart_sec_res_m)
            max_dual = max(max_dual, rel_diff_mp_arb(c3_m, c3_a), rel_diff_mp_arb(A3_m, A3_a))
            max_arb_rad = max(max_arb_rad, A3_a.rad())

            dA_3loop_m = A3_m - A_F7_m
            rel_ppb_m = (dA_3loop_m / A_F7_m) * billion
            ratio_3_to_2 = dA_3loop_m / (A_F7_m - A_FormB_m)

            if not (zero < dA_3loop_m and rel_ppb_m < one and A_F7_a < A3_a):
                all_3loop_sub_1ppb = False
            if key3 == "Bring_3loop_512pi3":
                bring_3loop_shift_ppb_m = rel_ppb_m
                bring_3loop_sub_1ppt = bool(
                    mp.mpf(10**12) * dA_3loop_m < A_F7_m
                    and eight * mp.pi * c3_m < c2_F7_m
                    and DeltaB4_m < DeltaB3_m
                )

            three_loop_rows.append(
                {
                    "key": key3,
                    "description": desc3,
                    "c3_85dps": fmt_mp(c3_m),
                    "alpha_inv_0_3loop_85dps": fmt_mp(A3_m),
                    "alpha_inv_0_3loop_flint_arb_radius": arb_rad_str(A3_a),
                    "shift_A3_minus_A2": fmt_mp(dA_3loop_m, 25),
                    "relative_shift_ppb": fmt_mp(rel_ppb_m, 14),
                    "ratio_3loop_to_2loop_shift": fmt_mp(ratio_3_to_2, 14),
                    "quartic_residual_mp": fmt_mp(q_res_m, 18),
                    "quartic_secant_residual_mp": fmt_mp(quart_sec_res_m, 18),
                }
            )

        # ------------------------------------------------------------------
        # Build Certified Witness (purely mathematical & dual-engine assertions)
        # ------------------------------------------------------------------
        def _flag(cond: bool) -> str:
            return "1" if cond else "0"

        wb = WitnessBuilder(
            "f7-twoloop-effective-action-prefactor",
            engine="python-flint+mpmath",
            output_dir=THIS.parent,
        ).set_description(
            "Zero-fit, zero-quadrature, zero-iteration dual 135-dps python-flint (flint.arb) + "
            "130-dps mpmath (85-dps output) & exact SymPy witness certifying "
            "F7TwoLoopEffectiveActionAndPrefactorBridge.lean: exact 1/(64 pi^2) = (1/(4 pi)^2)*(1/g_Bring) "
            "loop-factor anatomy, strict 6-way separation against Form B and four standard QED 2-loop "
            "prefactors on the fine-structure fixed-point cubic, exact Cardano cubic & Ferrari 3-loop "
            "quartic roots certifying sub-1-ppb (and sub-0.001-ppb) Delta_{B_4} stability, and honest "
            "§3b-cond separation of the open continuum 2-loop loop-integral premise (fake_retirements = 0)."
        )

        wb.add_assertion(
            name="sympy_all_three_stage_t2_polynomial_defects_zero",
            computed=str(sym_total),
            expected="0",
            tolerance="0",
            source="F7TwoLoopEffectiveActionAndPrefactorBridge exact SymPy ring checks",
        )
        wb.add_assertion(
            name="dual_mpmath_flint_all_observables_rel_diff_below_1e_minus_100",
            computed=fmt_mp(max_dual, 20),
            expected="0",
            tolerance="1e-100",
            source="130-dps mpmath vs 135-dps flint.arb across Delta_{B_3}, Delta_{B_4}, all 6 cubic & 3 quartic roots",
        )
        wb.add_assertion(
            name="all_anatomy_cubic_quartic_and_secant_residuals_below_1e_minus_100",
            computed=fmt_mp(max_resid, 20),
            expected="0",
            tolerance="1e-100",
            source="Bring Schur-handle anatomy, closed-form Cardano cubic, Ferrari 3-loop quartic & secant laws",
        )
        wb.add_assertion(
            name="flint_arb_certified_ball_radii_below_1e_minus_95",
            computed=max_arb_rad.mid().str(18, radius=False),
            expected="0",
            tolerance="1e-95",
            source="Rigorous python-flint Arb ball radii across all derived roots and polylog defects",
        )
        wb.add_assertion(
            name="strict_six_way_prefactor_root_ordering_and_secant_brackets",
            computed=_flag(strict_6way_order_mp and strict_6way_order_arb and secant_bracket_ok),
            expected="1",
            tolerance="0",
            source="F7TwoLoopEffectiveActionAndPrefactorBridge.f7_five_way_prefactor_root_separation_on_cubic",
        )
        wb.add_assertion(
            name="three_loop_delta_B4_truncation_strictly_below_1ppb_and_bring_below_1ppt",
            computed=_flag(all_3loop_sub_1ppb and bring_3loop_sub_1ppt),
            expected="1",
            tolerance="0",
            source="F7TwoLoopEffectiveActionAndPrefactorBridge.f7_three_loop_truncation_hierarchy_and_sub_ppb_bound",
        )
        wb.add_assertion(
            name="cubic_physical_branch_slope_positive_and_f7_lifts_above_A0_and_formB",
            computed=_flag(
                A0_m < A_FormB_m
                and A_FormB_m < A_F7_m
                and cubic_deriv_F7_m > A0_m**2 - H1L_m
                and dA_dc2_F7_m > zero
            ),
            expected="1",
            tolerance="0",
            source="F7TwoLoopEffectiveActionAndPrefactorBridge.f7_cubic_root_uniqueness_injectivity_and_monotonicity",
        )

        f7_pulls = prefactor_rows[3]["post_hoc_experimental_pulls"]
        data: dict[str, Any] = {
            "lean_companion": "QOU.StandardModel.F7TwoLoopEffectiveActionAndPrefactorBridge",
            "anti_fit_contract": {
                "free_parameters": 0,
                "selected": "none",
                "fake_retirements": 0,
                "numerical_quadrature_calls": 0,
                "iterative_root_finders": 0,
                "sympy_defects": sym_defects,
                "working_dps_mpmath": WORK_DPS + 20,
                "working_dps_flint": FLINT_DPS,
                "output_dps": OUT_DPS,
                "global_max_cleared_residual": fmt_mp(max_resid, 20),
                "global_max_mpmath_vs_flint_rel_diff": fmt_mp(max_dual, 20),
                "global_max_flint_arb_radius": max_arb_rad.mid().str(18, radius=False),
            },
            "bring_schwinger_loop_factor_anatomy_85dps": {
                "q0_proton_pin": fmt_mp(q0_m),
                "bring_genus_g": 4,
                "bring_betti_b1": 8,
                "bring_euler_char": -6,
                "bring_schur_handle_ratio_r": "1/4",
                "A0_tree_plus_zero_mode": fmt_mp(A0_m),
                "c1_H1L_q2_over_8pi": fmt_mp(H1L_m),
                "h_skein_sq": fmt_mp(h2_m),
                "Delta_B3_q0": fmt_mp(DeltaB3_m),
                "Delta_B4_q0": fmt_mp(DeltaB4_m),
                "kappa_F7_1_over_64pi2": fmt_mp(kapF7_m),
                "c2_F7_q2_DeltaB3_over_64pi2": fmt_mp(c2_F7_m),
                "dA_inv_dc2_at_F7_root": fmt_mp(dA_dc2_F7_m, 35),
                "two_loop_shift_F7_minus_FormB": fmt_mp(A_F7_m - A_FormB_m, 25),
                "two_loop_relative_shift_ppb": fmt_mp((A_F7_m - A_FormB_m) / A_F7_m * billion, 12),
                "anatomy_max_residual": fmt_mp(anat_resid, 18),
            },
            "five_way_prefactor_discrimination_table_85dps": prefactor_rows,
            "three_loop_delta_B4_stability_table_85dps": three_loop_rows,
            "honest_section_3b_cond_status": {
                "F7_status": "NARROWED_AND_STRATIFIED_STILL_OPEN",
                "premise_structure": "QOU.StandardModel.F7TwoLoopEffectiveActionAndPrefactorBridge.F7TwoLoopEffectiveActionPremise",
                "global_realizations_declared": 0,
                "algebraically_forced_components": (
                    "1. Exact loop-factor anatomy 1/(64 pi^2) = (1/(4 pi)^2) * (1/g_Bring) = 1/(b_1 pi)^2 "
                    "linking 16 pi^2 c_2 = r [2]_q Delta_{B_3} and 8 pi c_2 = H_1L Delta_{B_3}; "
                    "2. Strict 6-way separation against Form B and four standard QED 2-loop prefactors "
                    "(1/(4 pi)^4, 1/(128 pi^2), 3/(64 pi^2), 1/(8 pi)^2) on the fine-structure cubic; "
                    "3. Cubic root uniqueness, injectivity, and monotonic shift d(1/alpha)/dc_2 > 0; "
                    "4. Sub-1-ppb (and sub-0.001-ppb at Bring 512 pi^3) 3-loop Delta_{B_4} stability; "
                    "5. Prior results: b = 1 Woronowicz 3D contact mode (N28) and Bring n = -1 Selberg-zeta "
                    "propagator difference (F7N70HeatKernelAndSzegoContourBridge)."
                ),
                "open_continuum_qft_premise": (
                    "Microscopic continuum 2-loop Bloch-Schwinger effective-action Feynman loop-integral "
                    "derivation fixing kappa_2L = 1/(64 pi^2) and dynamically identifying Delta = Delta_{B_3}(q) "
                    "in the fine-structure fixed-point cubic. Non-redundancy proved in Theorem 8 "
                    "(f7_premise_honest_non_redundancy); zero fake retirements."
                ),
            },
            "comparison_boundary_experimental": {
                "role": "experimental_comparison_target_only",
                "note": (
                    "Authoritative published fine-structure constant measurements strictly isolated "
                    "from all probe assertions and derivation inputs."
                ),
                "sources": {
                    ek: {
                        "citation": ev["citation"],
                        "method": ev["method"],
                        "alpha_em_inv_0": {
                            "value": ev["alpha_em_inv_0"],
                            "uncertainty": ev["uncertainty"],
                        },
                    }
                    for ek, ev in EXPERIMENTAL_BENCHMARKS.items()
                },
                "F7_canonical_1_over_64pi2_post_hoc_summary": {
                    "alpha_inv_0_F7": fmt_mp(A_F7_m, 20),
                    "pulls": f7_pulls,
                    "Bring_3loop_512pi3_shift_ppb": fmt_mp(bring_3loop_shift_ppb_m, 10),
                },
            },
        }
        for k, v in data.items():
            wb.add_data(k, v)

        all_ok = all(a.passed for a in wb.assertions)
        print(f"F7 Two-Loop Effective Action & 1/(64 pi^2) Prefactor Bridge ({len(wb.assertions)} assertions, all_ok={all_ok}):")
        print(f"  SymPy defects       : {sym_total}/3")
        print(f"  Global max resid    : {fmt_mp(max_resid, 10)}")
        print(f"  Dual mp vs arb diff : {fmt_mp(max_dual, 10)}")
        print(f"  Max flint arb rad   : {max_arb_rad.mid().str(10, radius=False)}")
        print(f"  Delta_B3 / Delta_B4 : {fmt_mp(DeltaB3_m, 12)} / {fmt_mp(DeltaB4_m, 12)}")
        for row in prefactor_rows:
            p_cod = row["post_hoc_experimental_pulls"]["CODATA_2022"]
            p_fan = row["post_hoc_experimental_pulls"]["Fan_2023_Penning_g_minus_2"]
            print(
                f"  {row['key']:32s} : 1/alpha = {row['alpha_inv_0_85dps'][:16]} "
                f"(CODATA22: {p_cod['pull_sigma']}s / {p_cod['diff_ppb']} ppb; Fan23: {p_fan['pull_sigma']}s)"
            )
        for row3 in three_loop_rows:
            print(
                f"  3-loop {row3['key']:36s} : shift = +{row3['relative_shift_ppb']} ppb "
                f"(ratio to 2-loop = {row3['ratio_3loop_to_2loop_shift']})"
            )

        if not all_ok:
            failed = [a.to_dict() for a in wb.assertions if not a.passed]
            raise SystemExit(f"FAILED assertions: {failed}")

        if args.dry_run:
            print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")
        else:
            out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'reads q_0 through q_at() (qou_substrate / q_parameter), which is the proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset'})
            print(f"Wrote certified 85-dps witness: {out_path}")


if __name__ == "__main__":
    main()
