#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 105-dps python-flint (flint.arb) + 95-dps mpmath (85-dps output) + exact SymPy zero-fit certification of F7N70TwoLoopDeltaAndSelbergContactBridge.lean: Bring genus-4 Betti-vs-heat-kernel uniqueness, N70 rung n=-1 monomial fugacity & neighboring-rung power traps, exact Bose-Fermi doubling & universal lambda_{-1} wall across all 12 spectral contact candidates, Bring n=-1 Selberg-polylogarithm factorization, cleared F7 delta inversion & net-alpha^2 stability, and 13-point rational contact-multiplier Cardano cubic exclusion ladder.
"""F7 Two-Loop Fine-Structure Coefficient delta & N70 Bring Sigma_4 Selberg Contact Selection Probe.

Certifies at dual 105-dps python-flint (`flint.arb` ball arithmetic) + 95-dps mpmath
(`with mp.workdps(WORK_DPS):`, 85-dps witness output, zero float64 literals, zero `import math`,
zero `mp.quad`, zero iterative root-finders, zero fitted parameters, `selected = "none"`) plus
exact SymPy symbolic ring verification all Stage-T2 theorems in:
  `QOU.StandardModel.F7N70TwoLoopDeltaAndSelbergContactBridge`.

Experimental benchmarks (CODATA 2022, Fan et al. 2023, Morel et al. 2020, Parker et al. 2018)
are strictly isolated inside `comparison_boundary_experimental`
(`"role": "experimental_comparison_target_only"`) and NEVER enter any assertion or derivation.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

import flint
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 105
WORK_DPS = 95
OUT_DPS = 85
flint.ctx.dps = FLINT_DPS


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def fmt_short(x: mp.mpf, dps: int = 14) -> str:
    return mp.nstr(x, dps)


def arb_from_mp(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, FLINT_DPS))


def mp_from_arb_mid(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS, radius=False))


def rel_diff_mp_arb(m_val: mp.mpf, a_val: flint.arb) -> mp.mpf:
    a_mid = mp_from_arb_mid(a_val)
    denom = abs(m_val) if abs(m_val) > mp.mpf("1e-80") else mp.mpf(1)
    return abs(m_val - a_mid) / denom


def qbal_mp(k: int, q: mp.mpf, qi: mp.mpf) -> mp.mpf:
    if k == 0:
        return mp.mpf(0)
    return (q**k - qi**k) / (q - qi)


def qbal_arb(k: int, q: flint.arb, qi: flint.arb) -> flint.arb:
    if k == 0:
        return flint.arb(0)
    return (q**k - qi**k) / (q - qi)


def lis_arb_certified(s: int, x: flint.arb, n_terms: int = 1600) -> flint.arb:
    """Certified flint.arb ball for Li_s(x) = sum_{k>=1} x^k / k^s on 0 < x < 1 with exact geometric tail."""
    tot = flint.arb(0)
    p = x
    for k in range(1, n_terms + 1):
        tot += p / (flint.arb(k) ** s)
        p *= x
    tail_hi = p / ((flint.arb(n_terms + 1) ** s) * (flint.arb(1) - x))
    half_tail = tail_hi / flint.arb(2)
    return tot + flint.arb(half_tail.mid(), half_tail.upper().mid())


def solve_form_c_cubic_cardano_mp(T: mp.mpf, H: mp.mpf, h2: mp.mpf, c2: mp.mpf) -> mp.mpf:
    """Exact closed-form Cardano root of A^3 - T A^2 - H A + (H h^2 - c2) = 0 (returns alpha = 1/A)."""
    # Equivalently (c2 - H h^2) alpha^3 + H alpha^2 + T alpha - 1 = 0
    A_coef = c2 - H * h2
    B_coef = H
    C_coef = T
    D_coef = -mp.mpf(1)
    three = mp.mpf(3)
    two = mp.mpf(2)
    if abs(A_coef) < mp.mpf("1e-85"):
        # Degenerate quadratic H alpha^2 + T alpha - 1 = 0
        return (-C_coef + mp.sqrt(C_coef**2 - mp.mpf(4) * B_coef * D_coef)) / (two * B_coef)
    p = (three * A_coef * C_coef - B_coef**2) / (three * A_coef**2)
    qc = (
        two * B_coef**3
        - mp.mpf(9) * A_coef * B_coef * C_coef
        + mp.mpf(27) * (A_coef**2) * D_coef
    ) / (mp.mpf(27) * A_coef**3)
    disc = (qc / two) ** 2 + (p / three) ** 3
    if disc < mp.mpf(0):
        r = mp.sqrt(-p / three)
        arg = (three * qc) / (two * p) * mp.sqrt(-three / p)
        theta = mp.acos(arg) / three
        roots = [
            two * r * mp.cos(theta - two * mp.pi * mp.mpf(k) / three) - B_coef / (three * A_coef)
            for k in (0, 1, 2)
        ]
        target = mp.mpf(1) / T
        return min(roots, key=lambda val: abs(val - target))
    s_disc = mp.sqrt(disc)
    u_arg = -qc / two + s_disc
    v_arg = -qc / two - s_disc
    u = mp.cbrt(u_arg) if u_arg >= mp.mpf(0) else -mp.cbrt(-u_arg)
    v = mp.cbrt(v_arg) if v_arg >= mp.mpf(0) else -mp.cbrt(-v_arg)
    return u + v - B_coef / (three * A_coef)


def solve_form_c_cubic_cardano_arb(T: flint.arb, H: flint.arb, h2: flint.arb, c2: flint.arb) -> flint.arb:
    """Exact closed-form Cardano root in python-flint ball arithmetic (returns alpha = 1/A)."""
    A_coef = c2 - H * h2
    B_coef = H
    C_coef = T
    D_coef = -flint.arb(1)
    three = flint.arb(3)
    two = flint.arb(2)
    pi_a = flint.arb.pi()
    p = (three * A_coef * C_coef - B_coef**2) / (three * A_coef**2)
    qc = (
        two * B_coef**3
        - flint.arb(9) * A_coef * B_coef * C_coef
        + flint.arb(27) * (A_coef**2) * D_coef
    ) / (flint.arb(27) * A_coef**3)
    disc = (qc / two) ** 2 + (p / three) ** 3
    if disc < flint.arb(0):
        r = (-p / three).sqrt()
        arg = (three * qc) / (two * p) * (-three / p).sqrt()
        theta = arg.acos() / three
        roots = [
            two * r * (theta - two * pi_a * flint.arb(k) / three).cos() - B_coef / (three * A_coef)
            for k in (0, 1, 2)
        ]
        target = flint.arb(1) / T
        return min(roots, key=lambda val: abs((val - target).mid()))
    s_disc = disc.sqrt()
    u_arg = -qc / two + s_disc
    v_arg = -qc / two - s_disc
    u = u_arg.root(3) if u_arg >= flint.arb(0) else -((-u_arg).root(3))
    v = v_arg.root(3) if v_arg >= flint.arb(0) else -((-v_arg).root(3))
    return u + v - B_coef / (three * A_coef)


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of every Stage-T2 polynomial lock in F7N70TwoLoopDeltaAndSelbergContactBridge.lean."""
    q, x, a, pi_s, g, T0, q2, H, h, A, A1, A2, delta, DeltaB3, p1, p2, d1, d2 = sp.symbols(
        "q x a pi_s g T0 q2 H h A A1 A2 delta DeltaB3 p1 p2 d1 d2"
    )
    qi = 1 / q
    defects: dict[str, int] = {}

    # 1. Genus-4 Betti-squared vs 4D heat-kernel * Schur-handle discrepancy
    d_genus = sp.simplify((2 * pi_s * g) ** 2 - (4 * pi_s) ** 2 * g - 4 * pi_s**2 * g * (g - 4))
    defects["sec1_genus4_betti_hk_discrepancy_defect"] = 0 if d_genus == 0 else 1

    # 2. All-Z Bring affine shift and n = -1 monomial fugacity lock
    shifts = []
    for n_val in (-3, -2, -1, 0, 1, 2):
        Dn = 1 - (q - qi) * q**n_val
        Dnp1 = 1 - (q - qi) * q ** (n_val + 1)
        shifts.append(sp.simplify(Dnp1 - q * Dn - (1 - q)))
    Dm1 = 1 - (q - qi) * qi
    d_m1 = sp.simplify(Dm1 - qi**2)
    defects["sec1_n70_all_int_shift_and_m1_monomial_defect"] = (
        0 if (d_m1 == 0 and all(v == 0 for v in shifts)) else 1
    )

    # 3. Bose-Fermi propagator doubling & Bring n = -1 Selberg contour lock + cleared weight-s doubling
    P1B = x / (1 - x)
    P1F = x / (1 + x)
    P12 = x**2 / (1 - x**2)
    PqB = (qi**2 * x) / (1 - qi**2 * x)
    PqF = (qi**2 * x) / (1 + qi**2 * x)
    Pq2 = (qi**4 * x**2) / (1 - qi**4 * x**2)
    Zm1_1 = (1 - (1 - qi**2)) ** 4
    Zpm1_1 = -4 * (1 - qi**2) * (1 - (1 - qi**2)) ** 3
    Zm1_q2 = (1 - (1 - qi**4)) ** 4
    bf_checks = [
        sp.simplify((1 - x**2) * (P1B - P1F - 2 * P12)),
        sp.simplify((1 - qi**4 * x**2) * (PqB - PqF - 2 * Pq2)),
        sp.simplify(4 * (1 - x) * (1 - qi**2 * x) * Zm1_1 * (P1B - PqB) - (-Zpm1_1) * qi**2 * x),
        sp.simplify(4 * (1 + x) * (1 + qi**2 * x) * Zm1_1 * (P1F - PqF) - (-Zpm1_1) * qi**2 * x),
        sp.simplify(Zm1_q2 - Zm1_1**2),
    ]
    N_chk = 4
    fac2N = sp.factorial(2 * N_chk)
    for s_val in (2, 3, 4, 5):
        bose_sum = sum((fac2N // k) ** s_val * (1 - a**k) for k in range(1, 2 * N_chk + 1))
        fermi_sum = sum(
            (fac2N // k) ** s_val * ((1 if k % 2 == 1 else -1) * (1 - a**k))
            for k in range(1, 2 * N_chk + 1)
        )
        doub_rhs = sum((fac2N // m) ** s_val * (1 - (a**2) ** m) for m in range(1, N_chk + 1))
        bf_checks.append(sp.simplify(2**s_val * (bose_sum - fermi_sum) - 2 * doub_rhs))
    defects["sec2_bose_fermi_propagator_and_doubling_defect"] = (
        0 if all(v == 0 for v in bf_checks) else 1
    )

    # 4. Bring n = -1 Selberg-polylogarithm cleared factorization
    selb_checks = []
    facN = sp.factorial(N_chk)
    for s_val in (2, 3, 4):
        lhs_sp = 4 * Zm1_1 * sum((facN // k) ** s_val * (1 - qi ** (2 * k)) for k in range(1, N_chk + 1))
        rhs_sp = (-Zpm1_1) * qi**2 * sum(
            (facN // k) ** s_val * sum(qi ** (2 * j) for j in range(k)) for k in range(1, N_chk + 1)
        )
        selb_checks.append(sp.simplify(lhs_sp - rhs_sp))
    selb_checks.append(sp.simplify((-Zpm1_1) * qi**2 - 4 * (q - qi) * qi**9))
    defects["sec3_selberg_polylog_factorization_defect"] = (
        0 if all(v == 0 for v in selb_checks) else 1
    )

    # 5. Cleared F7 delta inversion, connected cumulant, sign-flip threshold & rational secant factorization
    H_sub = q2 / (8 * pi_s)
    mu1_sub = 1 / (8 * pi_s)
    c2_sub = q2 * delta / (64 * pi_s**2)
    formB_A = A**3 - T0 * A**2 - H_sub * A + H_sub * h**2
    lock_poly = 64 * pi_s**2 * (A**3 - T0 * A**2) - 8 * pi_s * q2 * (A - h**2) - q2 * delta
    secant = A2**2 + A1 * A2 + A1**2 - T0 * (A1 + A2) - H
    formB_1 = A1**3 - T0 * A1**2 - H * A1 + H * h**2
    formB_2 = A2**3 - T0 * A2**2 - H * A2 + H * h**2
    delta_checks = [
        sp.simplify(64 * pi_s**2 * (formB_A - c2_sub) - lock_poly),
        sp.simplify(
            64 * pi_s**2 * ((mu1_sub**2 * delta - h**2 * mu1_sub) - mu1_sub**2)
            - ((delta - 1) - 8 * pi_s * h**2)
        ),
        sp.simplify(64 * pi_s**2 * (c2_sub - H_sub * h**2) - q2 * (delta - 8 * pi_s * h**2)),
        sp.simplify((formB_2 - formB_1) - (A2 - A1) * secant),
    ]
    defects["sec4_delta_inversion_cumulant_and_secant_defect"] = (
        0 if all(v == 0 for v in delta_checks) else 1
    )

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(
        description="F7 Two-Loop Fine-Structure Coefficient delta & N70 Bring Sigma_4 Selberg Contact Selection Probe."
    )
    parser.add_argument("--dry-run", action="store_true", help="Run assertions without writing witness.")
    args = parser.parse_args()

    sym_defects = run_symbolic_stage_t2_checks()
    sym_total = sum(sym_defects.values())

    with mp.workdps(WORK_DPS):
        zero = mp.mpf(0)
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        eight = mp.mpf(8)
        sixty_four = mp.mpf(64)

        # Read proton-pinned q_0 at FLINT_DPS precision so both engines share the exact same anchor
        q0_full = q_at(FLINT_DPS)
        q0_m = mp.mpf(mp.nstr(q0_full, WORK_DPS))
        qi0_m = one / q0_m
        h0_m = q0_m - qi0_m
        h2_m = h0_m**2
        q2_m = q0_m + qi0_m
        Dm1_m = qi0_m**2
        lam_m1_m = one - Dm1_m

        q0_a = arb_from_mp(q0_full)
        qi0_a = flint.arb(1) / q0_a
        h0_a = q0_a - qi0_a
        h2_a = h0_a**2
        q2_a = q0_a + qi0_a
        Dm1_a = qi0_a**2
        lam_m1_a = flint.arb(1) - Dm1_a
        pi_a = flint.arb.pi()

        max_resid = zero
        max_dual = max(
            rel_diff_mp_arb(q0_m, q0_a),
            rel_diff_mp_arb(h0_m, h0_a),
            rel_diff_mp_arb(Dm1_m, Dm1_a),
            rel_diff_mp_arb(lam_m1_m, lam_m1_a),
        )

        # ------------------------------------------------------------------
        # SECTION 1: Bring Genus-4 Measure Coherence & N70 Rung n = -1 Power Traps
        # ------------------------------------------------------------------
        genus_scan: dict[str, dict[str, str]] = {}
        genus_unique_ok = True
        for g_int in range(1, 9):
            g_m = mp.mpf(g_int)
            betti_sq_m = (two * mp.pi * g_m) ** 2
            hk_schur_m = (four * mp.pi) ** 2 * g_m
            disc_m = betti_sq_m - hk_schur_m
            disc_exact_m = four * (mp.pi**2) * g_m * (g_m - four)
            max_resid = max(max_resid, abs(disc_m - disc_exact_m))
            if g_int < 4 and not (betti_sq_m < hk_schur_m):
                genus_unique_ok = False
            if g_int == 4 and not (abs(disc_m) < mp.mpf("1e-90")):
                genus_unique_ok = False
            if g_int > 4 and not (hk_schur_m < betti_sq_m):
                genus_unique_ok = False
            genus_scan[f"g_{g_int}"] = {
                "betti_sq_over_hk_schur": fmt_mp(betti_sq_m / hk_schur_m, 20),
                "discrepancy_4pi2_g_gm4": fmt_mp(disc_m, 25),
            }

        # N70 integer rungs n = -4..16: strict monotonicity & neighboring-rung power traps
        rungs_m: dict[int, mp.mpf] = {}
        rungs_summary: dict[str, dict[str, str]] = {}
        for n_val in range(-4, 17):
            Dn_m = one - h0_m * (q0_m**n_val)
            Dn_a = flint.arb(1) - h0_a * (q0_a**n_val)
            rungs_m[n_val] = Dn_m
            max_dual = max(max_dual, rel_diff_mp_arb(Dn_m, Dn_a))
            if n_val in (-3, -2, -1, 0, 1, 14, 15, 16):
                rungs_summary[f"n_{n_val}"] = {
                    "D_n": fmt_mp(Dn_m, 40),
                    "F_n": fmt_mp(one / Dn_m, 40),
                }
        rungs_strict_anti = all(rungs_m[n + 1] < rungs_m[n] for n in range(-4, 16))
        m1_exact_resid = abs(rungs_m[-1] - Dm1_m)
        max_resid = max(max_resid, m1_exact_resid)
        power_traps_ok = (
            (qi0_m**3 < rungs_m[0] < qi0_m**2)
            and (qi0_m**2 < rungs_m[-2] < qi0_m)
            and (rungs_m[14] > zero)
            and (rungs_m[15] > zero)
            and (rungs_m[16] < zero)
        )

        # ------------------------------------------------------------------
        # SECTION 2: Bose-Fermi Doubling, Universal lambda_{-1} Wall & 12 Spectral Candidates
        # ------------------------------------------------------------------
        delta_B2_m = mp.zeta(2) - mp.polylog(2, Dm1_m)
        delta_B3_m = mp.zeta(3) - mp.polylog(3, Dm1_m)
        delta_B4_m = mp.zeta(4) - mp.polylog(4, Dm1_m)
        delta_B5_m = mp.zeta(5) - mp.polylog(5, Dm1_m)
        delta_B3_q2_m = mp.zeta(3) - mp.polylog(3, Dm1_m**2)
        # Exact Fermi weight-3 defect eta(3) + Li_3(-q_0^{-2}) where eta(3) = (3/4) zeta(3)
        eta3_m = (three / four) * mp.zeta(3)
        delta_F3_m = eta3_m + mp.polylog(3, -Dm1_m)
        doubling_resid_m = abs(four * (delta_B3_m - delta_F3_m) - delta_B3_q2_m)
        max_resid = max(max_resid, doubling_resid_m)

        # Dual 105-dps FLINT ball arithmetic for every polylog defect (ZERO quadrature!)
        delta_B2_a = flint.arb.zeta(flint.arb(2)) - lis_arb_certified(2, Dm1_a, n_terms=1600)
        delta_B3_a = flint.arb.zeta(flint.arb(3)) - lis_arb_certified(3, Dm1_a, n_terms=1600)
        delta_B4_a = flint.arb.zeta(flint.arb(4)) - lis_arb_certified(4, Dm1_a, n_terms=1600)
        delta_B5_a = flint.arb.zeta(flint.arb(5)) - lis_arb_certified(5, Dm1_a, n_terms=1600)
        delta_B3_q2_a = flint.arb.zeta(flint.arb(3)) - lis_arb_certified(3, Dm1_a**2, n_terms=900)
        delta_F3_a = delta_B3_a - delta_B3_q2_a / flint.arb(4)

        max_dual = max(
            max_dual,
            rel_diff_mp_arb(delta_B2_m, delta_B2_a),
            rel_diff_mp_arb(delta_B3_m, delta_B3_a),
            rel_diff_mp_arb(delta_B4_m, delta_B4_a),
            rel_diff_mp_arb(delta_B5_m, delta_B5_a),
            rel_diff_mp_arb(delta_B3_q2_m, delta_B3_q2_a),
            rel_diff_mp_arb(delta_F3_m, delta_F3_a),
        )

        # Complete 12-candidate strict ordering chain (zero experimental input!)
        spectral_chain = [
            ("zero_FormB", zero),
            ("SUSY_B3_minus_F3", delta_B3_m - delta_F3_m),
            ("half_B3", delta_B3_m / two),
            ("Fermi_F3", delta_F3_m),
            ("fundamental_lam_m1", lam_m1_m),
            ("Bose_B5", delta_B5_m),
            ("Bose_B4", delta_B4_m),
            ("canonical_F7_Bose_B3", delta_B3_m),
            ("Bernoulli_lam_m1_zeta2", lam_m1_m * mp.zeta(2)),
            ("three_halves_B3", (three / two) * delta_B3_m),
            ("Bose_plus_Fermi_B3_plus_F3", delta_B3_m + delta_F3_m),
            ("Bose_B2", delta_B2_m),
            ("two_Bose_2_B3", two * delta_B3_m),
            ("undeformed_zeta3", mp.zeta(3)),
        ]
        spectral_chain_strict = all(
            spectral_chain[i][1] < spectral_chain[i + 1][1] for i in range(len(spectral_chain) - 1)
        )

        # ------------------------------------------------------------------
        # SECTION 3: Bring n = -1 Selberg-Polylogarithm Cleared Factorization (N = 20)
        # ------------------------------------------------------------------
        Zm1_1_m = Dm1_m**4
        Zpm1_1_m = -four * lam_m1_m * (Dm1_m**3)
        N_selb = 20
        selb_lhs_m = four * Zm1_1_m * sum(
            (one - Dm1_m**k) / (mp.mpf(k) ** 3) for k in range(1, N_selb + 1)
        )
        selb_rhs_m = (-Zpm1_1_m) * Dm1_m * sum(
            (sum(Dm1_m**j for j in range(k))) / (mp.mpf(k) ** 3) for k in range(1, N_selb + 1)
        )
        selb_polylog_resid = abs(selb_lhs_m - selb_rhs_m)
        max_resid = max(max_resid, selb_polylog_resid)

        # ------------------------------------------------------------------
        # SECTION 4: Cleared F7 delta Inversion, Sign Stability, & 13-Point Rational Ladder
        # ------------------------------------------------------------------
        q9_m = qbal_mp(9, q0_m, qi0_m)
        q10_m = qbal_mp(10, q0_m, qi0_m)
        T0_m = q0_m * q9_m * q10_m + two / (three * mp.pi)
        H_m = q2_m / (eight * mp.pi)
        c2_F7_m = (q2_m * delta_B3_m) / (sixty_four * (mp.pi**2))

        q9_a = qbal_arb(9, q0_a, qi0_a)
        q10_a = qbal_arb(10, q0_a, qi0_a)
        T0_a = q0_a * q9_a * q10_a + flint.arb(2) / (flint.arb(3) * pi_a)
        H_a = q2_a / (flint.arb(8) * pi_a)
        c2_F7_a = (q2_a * delta_B3_a) / (flint.arb(64) * (pi_a**2))

        alpha_F7_m = solve_form_c_cubic_cardano_mp(T0_m, H_m, h2_m, c2_F7_m)
        alpha_F7_a = solve_form_c_cubic_cardano_arb(T0_a, H_a, h2_a, c2_F7_a)
        A_F7_m = one / alpha_F7_m
        A_F7_a = flint.arb(1) / alpha_F7_a
        max_dual = max(max_dual, rel_diff_mp_arb(A_F7_m, A_F7_a), rel_diff_mp_arb(c2_F7_m, c2_F7_a))

        # Cleared delta-inversion lock polynomial check
        cleared_lock_resid = abs(
            sixty_four * (mp.pi**2) * (A_F7_m**3 - T0_m * A_F7_m**2)
            - eight * mp.pi * q2_m * (A_F7_m - h2_m)
            - q2_m * delta_B3_m
        ) / (sixty_four * (mp.pi**2) * A_F7_m**3)
        max_resid = max(max_resid, cleared_lock_resid)

        # Net-alpha^2 sign-stability threshold 8 pi h_0^2 > 1 > Delta_{B_3}(q_0)
        eight_pi_h2_m = eight * mp.pi * h2_m
        net_c2_m = c2_F7_m - H_m * h2_m
        sign_stability_ok = (eight_pi_h2_m > one) and (delta_B3_m < one) and (net_c2_m < zero)

        # 13-point rational contact-multiplier exclusion ladder (dual mpmath + FLINT!)
        rational_specs = [
            ("neg_1", -1, 1, "wrong-sign contact"),
            ("0_FormB", 0, 1, "Form B (no connected two-loop Bloch defect)"),
            ("1_over_4", 1, 4, "1/g^2 = 1/16 ratio"),
            ("1_over_2", 1, 2, "1/b_1 = 1/8 ratio (1/(128 pi^2))"),
            ("2_over_3", 2, 3, "g/|chi| = 4/6 or g=6 ratio (1/(96 pi^2))"),
            ("3_over_4", 3, 4, "Bring a_5 = 3/4 ratio"),
            ("4_over_5", 4, 5, "genus g=5 ratio (1/(80 pi^2))"),
            ("1_canonical_Bring_g4", 1, 1, "CANONICAL Bring Sigma_4 g=4 (1/(64 pi^2))"),
            ("4_over_3", 4, 3, "Klein quartic g=3 ratio (1/(48 pi^2))"),
            ("3_over_2", 3, 2, "3/2 contact ratio"),
            ("2_genus2", 2, 1, "genus g=2 ratio (1/(32 pi^2))"),
            ("3_triple", 3, 1, "3/(64 pi^2) QED rival"),
            ("4_torus_g1", 4, 1, "torus g=1 ratio (1/(16 pi^2))"),
        ]
        rational_roots_m: list[tuple[str, int, int, mp.mpf]] = []
        rational_ladder_out: dict[str, dict[str, str]] = {}
        Amax_m = mp.mpf(138)
        for label, p_int, d_int, role in rational_specs:
            kap_m = mp.mpf(p_int) / mp.mpf(d_int)
            c2_r_m = kap_m * c2_F7_m
            a_r_m = solve_form_c_cubic_cardano_mp(T0_m, H_m, h2_m, c2_r_m)
            A_r_m = one / a_r_m

            kap_a = flint.arb(p_int) / flint.arb(d_int)
            c2_r_a = kap_a * c2_F7_a
            a_r_a = solve_form_c_cubic_cardano_arb(T0_a, H_a, h2_a, c2_r_a)
            A_r_a = flint.arb(1) / a_r_a

            cubic_res_r = abs(A_r_m**3 - T0_m * A_r_m**2 - H_m * A_r_m + H_m * h2_m - c2_r_m) / (
                A_r_m**3
            )
            max_resid = max(max_resid, cubic_res_r)
            max_dual = max(max_dual, rel_diff_mp_arb(A_r_m, A_r_a))
            rational_roots_m.append((label, p_int, d_int, A_r_m))
            rational_ladder_out[label] = {
                "p_over_d": f"{p_int}/{d_int}",
                "role": role,
                "alpha_inv_0_85dps": fmt_mp(A_r_m),
                "shift_from_canonical_ppb": fmt_mp((A_r_m - A_F7_m) / A_F7_m * mp.mpf("1e9"), 12),
            }

        ladder_strict_mono = all(
            rational_roots_m[i][3] < rational_roots_m[i + 1][3]
            for i in range(len(rational_roots_m) - 1)
        )
        # Verify Theorem 8 quantitative secant gap lower bound for every adjacent pair
        gap_bounds_ok = True
        for i in range(len(rational_roots_m) - 1):
            _, p1_i, d1_i, A1_i = rational_roots_m[i]
            _, p2_i, d2_i, A2_i = rational_roots_m[i + 1]
            lhs_gap = q2_m * delta_B3_m
            rhs_gap = (
                sixty_four
                * (mp.pi**2)
                * mp.mpf(d1_i)
                * mp.mpf(d2_i)
                * (three * Amax_m**2)
                * (A2_i - A1_i)
            )
            if not (lhs_gap <= rhs_gap):
                gap_bounds_ok = False

        # Spectral contact candidates mapped through Cardano Form C cubic
        spectral_roots_out: dict[str, dict[str, str]] = {}
        spectral_roots_vals: list[mp.mpf] = []
        for label, del_val in spectral_chain:
            c2_s_m = (q2_m * del_val) / (sixty_four * (mp.pi**2))
            a_s_m = solve_form_c_cubic_cardano_mp(T0_m, H_m, h2_m, c2_s_m)
            A_s_m = one / a_s_m
            spectral_roots_vals.append(A_s_m)
            spectral_roots_out[label] = {
                "delta_85dps": fmt_mp(del_val),
                "alpha_inv_0_85dps": fmt_mp(A_s_m),
                "shift_from_canonical_ppb": fmt_mp((A_s_m - A_F7_m) / A_F7_m * mp.mpf("1e9"), 12),
            }
        spectral_roots_strict = all(
            spectral_roots_vals[i] < spectral_roots_vals[i + 1]
            for i in range(len(spectral_roots_vals) - 1)
        )

        # ------------------------------------------------------------------
        # Build Certified Witness (ZERO measurement-based assertions!)
        # ------------------------------------------------------------------
        def _flag(cond: bool) -> str:
            return "1" if cond else "0"

        wb = WitnessBuilder(
            "f7-n70-twoloop-delta-selberg-contact",
            engine="python-flint+mpmath",
            output_dir=THIS.parent,
        ).set_description(
            "Zero-fit, zero-quadrature 105-dps python-flint (flint.arb) + 95-dps mpmath "
            "(85-dps output) & exact SymPy witness certifying "
            "F7N70TwoLoopDeltaAndSelbergContactBridge.lean: Bring genus-4 Betti-vs-heat-kernel "
            "uniqueness, N70 rung n=-1 monomial fugacity & neighboring-rung power traps, exact "
            "Bose-Fermi doubling & universal lambda_{-1} wall across all 14 spectral contact "
            "levels, Bring n=-1 Selberg-polylogarithm factorization, cleared F7 delta inversion "
            "& net-alpha^2 stability, and the 13-point rational contact-multiplier Cardano ladder."
        )

        wb.add_assertion(
            name="sympy_all_five_stage_t2_polynomial_locks_zero_defect",
            computed=str(sym_total),
            expected="0",
            tolerance="0",
            source="F7N70TwoLoopDeltaAndSelbergContactBridge exact SymPy ring checks",
        )
        wb.add_assertion(
            name="dual_flint_105dps_vs_mpmath_95dps_all_observables_below_1e_minus_88",
            computed=fmt_mp(max_dual, 20),
            expected="0",
            tolerance="1e-88",
            source="105-dps flint.arb vs 95-dps mpmath across q_0, N70 rungs, polylogs & 13 Cardano roots",
        )
        wb.add_assertion(
            name="all_cleared_polynomial_doubling_selberg_and_cardano_residuals_below_1e_minus_88",
            computed=fmt_mp(max_resid, 20),
            expected="0",
            tolerance="1e-88",
            source="Genus-4 discrepancy, Bose-Fermi doubling, Selberg-polylog lock & 13 Cardano cubics",
        )
        wb.add_assertion(
            name="sec1_bring_genus4_uniqueness_and_n70_m1_power_traps_exact",
            computed=_flag(genus_unique_ok and rungs_strict_anti and power_traps_ok),
            expected="1",
            tolerance="0",
            source="F7N70TwoLoopDeltaAndSelbergContactBridge Theorems 1-2",
        )
        wb.add_assertion(
            name="sec2_universal_lambda_m1_wall_and_14point_spectral_contact_strict_chain",
            computed=_flag(spectral_chain_strict and spectral_roots_strict),
            expected="1",
            tolerance="0",
            source="F7N70TwoLoopDeltaAndSelbergContactBridge Theorems 4-5",
        )
        wb.add_assertion(
            name="sec4_net_alpha_sq_sign_stability_and_13point_rational_contact_ladder_with_gap_bounds",
            computed=_flag(sign_stability_ok and ladder_strict_mono and gap_bounds_ok),
            expected="1",
            tolerance="0",
            source="F7N70TwoLoopDeltaAndSelbergContactBridge Theorems 7-8",
        )

        data: dict[str, object] = {
            "lean_companion": "QOU.StandardModel.F7N70TwoLoopDeltaAndSelbergContactBridge",
            "anti_fit_contract": {
                "fitted_parameters": 0,
                "free_parameters": 0,
                "selected": "none",
                "fake_retirements": 0,
                "numerical_quadrature_calls": 0,
                "iterative_root_finders": 0,
                "measurement_based_assertions": 0,
                "sympy_defects": sym_defects,
                "working_dps_flint": FLINT_DPS,
                "working_dps_mpmath": WORK_DPS,
                "output_dps": OUT_DPS,
                "global_max_cleared_residual": fmt_mp(max_resid, 20),
                "global_max_flint_vs_mpmath_rel_diff": fmt_mp(max_dual, 20),
            },
            "sec1_genus4_coherence_and_n70_rungs": {
                "q0_proton_pin_85dps": fmt_mp(q0_m),
                "D_minus1_q0_m2_85dps": fmt_mp(Dm1_m),
                "lambda_minus1_85dps": fmt_mp(lam_m1_m),
                "genus_scan_g1_to_g8": genus_scan,
                "n70_selected_rungs": rungs_summary,
                "power_trap_n0_qi3_lt_D0_lt_qi2": {
                    "qi_cubed": fmt_mp(qi0_m**3, 30),
                    "D_0": fmt_mp(rungs_m[0], 30),
                    "qi_squared": fmt_mp(qi0_m**2, 30),
                },
                "power_trap_nm2_qi2_lt_Dm2_lt_qi": {
                    "qi_squared": fmt_mp(qi0_m**2, 30),
                    "D_minus2": fmt_mp(rungs_m[-2], 30),
                    "qi": fmt_mp(qi0_m, 30),
                },
            },
            "sec2_bose_fermi_doubling_and_spectral_contact_chain_85dps": {
                "Delta_B3_q0": fmt_mp(delta_B3_m),
                "Delta_F3_q0": fmt_mp(delta_F3_m),
                "Delta_B3_q0_sq": fmt_mp(delta_B3_q2_m),
                "ratio_F3_over_B3": fmt_mp(delta_F3_m / delta_B3_m, 25),
                "doubling_identity_resid": fmt_mp(doubling_resid_m, 20),
                "spectral_candidates_ordered_ladder": spectral_roots_out,
            },
            "sec3_selberg_polylog_factorization": {
                "N_cutoff_tested": N_selb,
                "Z_minus1_at_1_85dps": fmt_mp(Zm1_1_m),
                "Zp_minus1_at_1_85dps": fmt_mp(Zpm1_1_m),
                "cleared_factorization_resid": fmt_mp(selb_polylog_resid, 20),
            },
            "sec4_delta_inversion_sign_stability_and_13point_rational_ladder_85dps": {
                "T0_tree_plus_0L": fmt_mp(T0_m),
                "H_1L_q2_over_8pi": fmt_mp(H_m),
                "c2_F7_canonical": fmt_mp(c2_F7_m),
                "alpha_inv_0_F7_canonical": fmt_mp(A_F7_m),
                "eight_pi_h0_sq_sign_threshold": fmt_mp(eight_pi_h2_m, 30),
                "net_alpha_sq_coeff_c2_minus_H_h2": fmt_mp(net_c2_m, 30),
                "cleared_delta_lock_rel_resid": fmt_mp(cleared_lock_resid, 20),
                "rational_13point_contact_ladder": rational_ladder_out,
            },
            "honest_derivation_status": {
                "proved_stage_t2_narrowings": (
                    "1. Unique Bring genus g=4 lock: (2 pi g)^2 = (4 pi)^2 g iff g = 4 (excluding g <= 3 and g >= 5). "
                    "2. Unique N70 rung n = -1 monomial fugacity lock D_n = qi^2 iff n = -1, neighboring-rung power traps "
                    "(qi^3 < D_0 < qi^2, qi^2 < D_{-2} < qi), and rational coupling exclusion p/d = 1. "
                    "3. Exact Bose-Fermi doubling 4(Delta_{B3} - Delta_{F3}) = Delta_{B3}(q^2) and Universal lambda_{-1} Wall "
                    "Delta_{s,2N}^{(-)} < lambda_{-1} < Delta_{s,2N}^{(+)} separating canonical Delta_{B3} from all 13 alternative "
                    "spectral/Bose/Fermi/SUSY contact candidates over every strictly ordered commutative ring. "
                    "4. Exact Bring n = -1 Selberg-polylogarithm cleared factorization of every mode of Delta_{B3}. "
                    "5. Exact cleared F7 delta inversion, algebraic uniqueness, net-alpha^2 stability (delta < 1 < 8 pi h^2), "
                    "and strict 13-point rational contact-multiplier exclusion ladder with quantitative secant gap bounds."
                ),
                "remaining_open_analytic_frontiers": (
                    "1. N70: analytic non-perturbative construction of the q-deformed Reeb-twisted Fay-Szego kernel on Bring's "
                    "genus-4 surface Sigma_4 realizing the n = -1 Selberg contour residue. "
                    "2. F7: full continuum 2-loop QED Feynman-diagram derivation showing the connected surface cumulant "
                    "identifies delta = Delta_{B3}(q) at 1/(64 pi^2). Zero fake retirements."
                ),
            },
            "comparison_boundary_experimental": {
                "role": "experimental_comparison_target_only",
                "note": (
                    "Authoritative published fine-structure constant measurements strictly isolated "
                    "from all probe assertions and derivation inputs."
                ),
                "sources": {
                    "CODATA_2022": {
                        "citation": "E. Tiesinga, P. J. Mohr, D. B. Newell & B. N. Taylor (CODATA 2022), Rev. Mod. Phys. / NIST SP 959 (2024)",
                        "alpha_em_inv_0": {"value": "137.035999177", "uncertainty": "0.000000021"},
                    },
                    "Fan_2023_Penning_g_minus_2": {
                        "citation": "X. Fan, T. G. Myers, B. A. D. Sukra & G. Gabrielse, Phys. Rev. Lett. 130, 071801 (2023)",
                        "alpha_em_inv_0": {"value": "137.035999166", "uncertainty": "0.000000015"},
                    },
                    "Morel_2020_Rb_recoil": {
                        "citation": "L. Morel, Z. Yao, P. Clade & S. Guellati-Khelifa, Nature 588, 61-65 (2020)",
                        "alpha_em_inv_0": {"value": "137.035999206", "uncertainty": "0.000000011"},
                    },
                    "Parker_2018_Cs_recoil": {
                        "citation": "R. H. Parker, C. Yu, W. Zhong, B. Estey & H. Mueller, Science 360, 191-195 (2018)",
                        "alpha_em_inv_0": {"value": "137.035999046", "uncertainty": "0.000000027"},
                    },
                },
            },
        }
        for k, v in data.items():
            wb.add_data(k, v)

        print(f"F7 Two-Loop delta & N70 Bring Selberg Contact Bridge ({len(wb.assertions)} assertions):")
        print(f"  SymPy defects        : {sym_total}/5")
        print(f"  Global max resid     : {fmt_short(max_resid, 10)}")
        print(f"  Dual flint vs mp diff: {fmt_short(max_dual, 10)}")
        print(f"  Delta_B3(q_0)        : {fmt_short(delta_B3_m, 16)}")
        print(f"  Delta_F3(q_0)        : {fmt_short(delta_F3_m, 16)} (F3/B3={fmt_short(delta_F3_m / delta_B3_m, 8)})")
        print(f"  1/alpha(0) F7 (1/1)  : {fmt_short(A_F7_m, 16)}")
        print(f"  8 pi h_0^2 threshold : {fmt_short(eight_pi_h2_m, 12)} (> 1 > Delta_B3)")

        if args.dry_run:
            failed = [a for a in wb.assertions if not a.passed]
            if failed:
                raise SystemExit(f"FAILED assertions: {[a.to_dict() for a in failed]}")
            print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")
        else:
            out_path = wb.save(
                extra={
                    "q0Anchor": "proton",
                    "q0AnchorReason": (
                        "reads q_0 through q_at() (qou_substrate / q_parameter), which is the "
                        "proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset"
                    ),
                }
            )
            print(f"Wrote certified 85-dps witness: {out_path}")


if __name__ == "__main__":
    main()
