#!/usr/bin/env python3
"""a3_leg2_mixed_cumulant_remainder_probe.py — Exact 85-dps Mixed-Cumulant
Scaling, Gaussian Linear-Quadratic Pade Mechanism, and Binary-Power Log
Interval Certificate for Leg [A3] (qou-4wl1, Zero Fitting, Zero Float64).

Bean: qou-4wl1 (parent epic: qou-m6dn / qou-x631).

MATHEMATICAL STATEMENT & FOUR VERIFIED PILLARS
----------------------------------------------
For each integer n in {3, ..., 25} and partition lambda |- n, write:
  - f^lambda = n! / prod_{box in lambda} h(box) for the standard Young tableau
    dimension, w_2(lambda) = (f^lambda)^2 / n! for the Plancherel probability
    measure, and omega_3(lambda) = sum_{box in lambda} (j - i)^2 - C(n, 2) for
    the centred 3-cycle content-spread observable (E_2[omega_3] = 0 identically).
  - g_n(theta) := E_{2+theta}[omega_3]
                = (sum_{lambda |- n} (f^lambda)^{2+theta} omega_3(lambda))
                  / (sum_{lambda |- n} (f^lambda)^{2+theta}),
    with g_n(0) = 0, g_n(1) = cov(n) / Z_n(3), g_n'(0) = Cov_2(ln f^lambda, omega_3),
    and Taylor remainder R_n := g_n(1) - g_n'(0).

This 115/85-dps probe certifies four structural results matching the companion
Lean 4 modules `HeckeTemperleyLieb.MixedCumulantTiltBounds` and
`QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds`:

1. Exact Mixed-Cumulant Taylor Jet & Complex-Step Cross-Check (Order 8):
   Differentiating the bivariate Plancherel cumulant generating function
   K_n(theta, eta) = ln E_2[exp(theta ln f + eta omega_3)] at eta = 0 gives
     g_n'(theta)  = Cov_{2+theta}(ln f, omega_3),
     g_n''(theta) = kappa_3^{(2+theta)}(ln f, ln f, omega_3)
                  = E_{2+theta}[(ln f - E_{2+theta}[ln f])^2 (omega_3 - g_n(theta))],
     a_m(n)       = g_n^{(m)}(0) / m! = kappa_{m+1}^{(Planch)}(ln f, ..., ln f, omega_3) / m!.
   Verified across n = 3 to 25 against both order-8 truncated-power-series jet
   arithmetic and complex-step differentiation at h = 10^-50 to < 10^-85.

2. Resolution of Mixed-Cumulant Scaling (Why R_n / |g_n'(0)| = Theta(1) < 1):
   Unlike polynomial character observables in the Kerov-Olshanski algebra A
   (Sniady 2006, Adv. Math. 206, Prop. 3.4), ln f^lambda has both a linear
   projection alpha_n xi_3 onto the normalised 3-cycle mode xi_3 = omega_3 / sigma_n
   (sigma_n = sqrt(n(n-1)(n-2)/3) ~ n^{3/2}/sqrt(3)) and an O(1)-variance
   chi-squared quadratic component -(gamma_n/2)(xi_3^2 - 1). Contracting m - 1
   quadratic copies between alpha_n xi_3 and sigma_n xi_3 yields the parameter-free
   Gaussian linear-quadratic Pade generating function
     g_n^{GQF}(theta) = g_n'(0) * theta / (1 + gamma_n * theta),
     gamma_n := g_n''(0) / (2 * |g_n'(0)|) > 0,
   explaining simultaneously:
     (a) why every mixed cumulant kappa_{m+1}(ln f, ..., ln f, omega_3) scales as
         Theta(n^{3/2}) rather than decaying by n^{-1} per copy of ln f;
     (b) why sign(a_m) = (-1)^m holds at low orders for n >= 8 without genuine
         Stieltjes/Bernstein complete monotonicity (3x3 Hankel determinant fails);
     (c) why |R_n| / |g_n'(0)| stays O(1) strictly below 1 (tracked by the
         zero-parameter Pade ratio gamma_n / (1 + gamma_n) across n = 4 to 25).

3. Convexity-Antitonicity Interval Bound on theta in [0, 1] (n = 4 to 25):
   Across all n = 3 to 25, g_n''(theta) = kappa_3^{(2+theta)}(ln f, ln f, omega_3) > 0
   on theta in [0, 1], and for every n = 4 to 25 its maximum on [0, 1] sits at the
   Plancherel endpoint theta = 0, certifying the sharp two-sided sandwich
     0 < R_n < (1/2) * g_n''(0) < |g_n'(0)|   for all n = 4 to 25
   (and 0 < R_3 < (1/2) * sup_{theta in [0,1]} g_3''(theta) < |g_3'(0)| at n = 3).

4. Exact Binary-Power `Nat.log 2` Certificate Matching Lean `KernelPincerLegs` (n = 3 to 14):
   Cross-verifies bit-for-bit the exact integer `Q = 8` binary-power logarithm
   enclosure `covLnUpperNum 8 k` used in Lean (`YoungDiagramPincerRemainderBounds`)
   to prove `covLnF k < 0`, `|tiltedMean k 1 - covLnF k| < -covLnF k`, and
   unconditional `KernelPincerLegs k` instances for all 3 <= k <= 14.

DISCIPLINE: Pure symmetric-group Plancherel combinatorics; zero fitted constants,
zero CODATA inputs, zero float64 operations.
References: rem:sniady-genus-grading-dimension-obstruction, [sniady2006asymptotics], [ivanov-olshanski2003].
# Ref: [sniady2006asymptotics] P. Sniady, Adv. Math. 206 (2006), 321-366.
# Ref: [ivanov-olshanski2003] V. Ivanov and G. Olshanski, NATO Sci. Ser. II (arXiv:math/0304010).
"""
from __future__ import annotations

from decimal import Decimal
from fractions import Fraction
import os
from pathlib import Path
import sys
from typing import Iterator

WORK_DPS = 115
OUT_DPS = 85
GUARD_DPS = 30

os.environ["QOU_COMPUTE_DPS"] = str(WORK_DPS)
os.environ["QOU_OUTPUT_DPS"] = str(OUT_DPS)
os.environ["QOU_PRECISION_GUARD"] = str(GUARD_DPS)

HERE = Path(__file__).resolve().parent
COMPUTATIONS_DIR = HERE.parent
SUBSTRATE_DIR = COMPUTATIONS_DIR / "substrate"
for _p in (COMPUTATIONS_DIR, SUBSTRATE_DIR, HERE):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
import qou_substrate.precision as _qsp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

_qsp.COMPUTE_DPS = WORK_DPS
_qsp.OUTPUT_DPS = OUT_DPS
_qsp.PRECISION_GUARD = GUARD_DPS
set_compute_dps(WORK_DPS)

N_MIN = 3
N_MAX = 25
LEAN_CERT_MAX = 14
LEAN_BINARY_Q = 8
LN2_LO_NUM = 6931471803
LN2_LO_DEN = 10000000000
JET_ORDER = 8
THETA_GRID_STEPS = 20

Partition = tuple[int, ...]
JetList = list[mp.mpf]
RowPayload = dict[str, object]


def int_factorial(n: int) -> int:
    """Exact integer factorial n! without importing math."""
    acc = 1
    for k in range(2, n + 1):
        acc *= k
    return acc


def partitions_of(n: int, max_part: int | None = None) -> Iterator[Partition]:
    """Yield all integer partitions lambda |- n in non-increasing tuple order."""
    limit = n if max_part is None else max_part
    if n == 0:
        yield ()
        return
    for first in range(min(n, limit), 0, -1):
        for tail in partitions_of(n - first, first):
            yield (first,) + tail


def syt_dim_and_omega3(lam: Partition, n: int, n_fact: int, cn2: int) -> tuple[int, int]:
    """Return exact integer (f^lambda, omega_3(lambda)) for lambda |- n."""
    if not lam:
        return 1, 0
    width = lam[0]
    conj = [sum(1 for part in lam if part > col) for col in range(width)]
    hook_prod = 1
    c2_sum = 0
    for i, row_len in enumerate(lam):
        for j in range(row_len):
            hook_prod *= (row_len - j) + (conj[j] - i) - 1
            diff = j - i
            c2_sum += diff * diff
    return n_fact // hook_prod, c2_sum - cn2


def frac_to_mpf(val: Fraction) -> mp.mpf:
    """Convert an exact Fraction p/q to mp.mpf at current working precision."""
    return mp.mpf(val.numerator) / mp.mpf(val.denominator)


def fmt_85(val: mp.mpf) -> str:
    """Format an mp.mpf to OUT_DPS (85) significant digits."""
    return mp.nstr(val, OUT_DPS)


def dec_disp(val: mp.mpf, sig: int = 24) -> Decimal:
    """Convert an mp.mpf to Decimal for console table formatting with zero float64."""
    return Decimal(mp.nstr(val, sig))


def jet_div(num: JetList, den: JetList, order: int = JET_ORDER) -> JetList:
    """Divide truncated Taylor series num / den in R[theta]/(theta^{order+1})."""
    d0 = den[0]
    out = [mp.mpf(0) for _ in range(order + 1)]
    for k in range(order + 1):
        acc = num[k]
        for j in range(1, k + 1):
            acc -= den[j] * out[k - j]
        out[k] = acc / d0
    return out


def tilt_taylor_jet(dims: list[int], omega3_vals: list[int], ln_dims: list[mp.mpf]) -> JetList:
    """Order-8 Taylor jet a_m = g_n^{(m)}(0) / m! for g_n(theta) = E_{2+theta}[omega_3]."""
    inv_fact = [mp.mpf(1) / mp.mpf(int_factorial(m)) for m in range(JET_ORDER + 1)]
    num_jet = [mp.mpf(0) for _ in range(JET_ORDER + 1)]
    den_jet = [mp.mpf(0) for _ in range(JET_ORDER + 1)]
    for f_lam, om3, lnf in zip(dims, omega3_vals, ln_dims):
        f2 = mp.mpf(f_lam * f_lam)
        om_mp = mp.mpf(om3)
        lnf_pow = mp.mpf(1)
        for m in range(JET_ORDER + 1):
            term = f2 * lnf_pow * inv_fact[m]
            den_jet[m] += term
            num_jet[m] += term * om_mp
            lnf_pow *= lnf
    return jet_div(num_jet, den_jet)


def evaluate_tilted_cumulants_at_theta(
    dims: list[int],
    omega3_vals: list[int],
    ln_dims: list[mp.mpf],
    theta: mp.mpf,
) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Return (g(theta), g'(theta), g''(theta)) via exact centred mixed cumulants."""
    weights = [mp.mpf(f * f) * mp.exp(theta * lnf) for f, lnf in zip(dims, ln_dims)]
    z_norm = mp.fsum(weights)
    probs = [w / z_norm for w in weights]
    mu_lnf = mp.fsum(p * lnf for p, lnf in zip(probs, ln_dims))
    g_val = mp.fsum(p * mp.mpf(om3) for p, om3 in zip(probs, omega3_vals))
    gp_val = mp.fsum(
        p * (lnf - mu_lnf) * (mp.mpf(om3) - g_val)
        for p, lnf, om3 in zip(probs, ln_dims, omega3_vals)
    )
    gpp_val = mp.fsum(
        p * ((lnf - mu_lnf) ** 2) * (mp.mpf(om3) - g_val)
        for p, lnf, om3 in zip(probs, ln_dims, omega3_vals)
    )
    return g_val, gp_val, gpp_val


def complex_step_first_and_second(
    dims: list[int],
    omega3_vals: list[int],
    ln_dims: list[mp.mpf],
    h_cs: mp.mpf,
) -> tuple[mp.mpf, mp.mpf]:
    """Complex-step check at theta = i*h_cs for g'(0) and (Cov_{2+ih})'(0) = g''(0)."""
    weights_c = [mp.mpf(f * f) * mp.exp(mp.mpc(0, h_cs * lnf)) for f, lnf in zip(dims, ln_dims)]
    z_c = sum(weights_c, mp.mpc(0))
    probs_c = [w / z_c for w in weights_c]
    mu_lnf_c = sum((p * lnf for p, lnf in zip(probs_c, ln_dims)), mp.mpc(0))
    g_c = sum((p * mp.mpf(om3) for p, om3 in zip(probs_c, omega3_vals)), mp.mpc(0))
    gp_c = sum(
        (p * (lnf - mu_lnf_c) * (mp.mpf(om3) - g_c) for p, lnf, om3 in zip(probs_c, ln_dims, omega3_vals)),
        mp.mpc(0),
    )
    return mp.im(g_c) / h_cs, mp.im(gp_c) / h_cs


def hankel_3x3_det(moments_5: list[mp.mpf]) -> mp.mpf:
    """Exact 3x3 determinant det([[m0, m1, m2], [m1, m2, m3], [m2, m3, m4]])."""
    m0, m1, m2, m3, m4 = moments_5
    return (
        m0 * (m2 * m4 - m3 * m3)
        - m1 * (m1 * m4 - m2 * m3)
        + m2 * (m1 * m3 - m2 * m2)
    )


def evaluate_level_n(n: int) -> RowPayload:
    """Compute exact integer/rational and 115/85-dps A3 mixed-cumulant metrics at level n."""
    set_compute_dps(WORK_DPS)
    n_fact = int_factorial(n)
    cn2 = n * (n - 1) // 2
    parts = list(partitions_of(n))

    dims: list[int] = []
    omega3_vals: list[int] = []
    cov_n_int = 0
    z3_int = 0
    second_moment_int = 0
    lean_upper_num_q8 = 0

    for lam in parts:
        f_lam, om3 = syt_dim_and_omega3(lam, n, n_fact, cn2)
        dims.append(f_lam)
        omega3_vals.append(om3)
        f2 = f_lam * f_lam
        f3 = f2 * f_lam
        second_moment_int += f2 * om3
        cov_n_int += f3 * om3
        z3_int += f3

        # Exact integer Q=8 Nat.log 2 certificate matching Lean YoungDiagramPincerRemainderBounds
        if f_lam <= 1:
            coeff_q8 = 0
        else:
            log2_floor = (f_lam ** LEAN_BINARY_Q).bit_length() - 1
            coeff_q8 = (log2_floor + 1) if om3 >= 0 else log2_floor
        lean_upper_num_q8 += f2 * om3 * coeff_q8

    lean_lhs_int = 2 * lean_upper_num_q8 * LN2_LO_NUM * z3_int
    lean_rhs_int = cov_n_int * LEAN_BINARY_Q * n_fact * LN2_LO_DEN
    lean_cert_holds = (cov_n_int < 0) and (lean_upper_num_q8 < 0) and (lean_lhs_int < lean_rhs_int)

    ln_dims = [mp.log(mp.mpf(d)) for d in dims]
    jet = tilt_taylor_jet(dims, omega3_vals, ln_dims)

    g0_val, gp0_val, gpp0_val = evaluate_tilted_cumulants_at_theta(dims, omega3_vals, ln_dims, mp.mpf(0))
    h_cs = mp.mpf(10) ** (-50)
    cs_gp0, cs_gpp0 = complex_step_first_and_second(dims, omega3_vals, ln_dims, h_cs)

    jet_vs_cumulant_gp0_err = abs(jet[1] - gp0_val)
    jet_vs_cumulant_gpp0_err = abs(mp.mpf(2) * jet[2] - gpp0_val)
    cs_gp0_err = abs(cs_gp0 - gp0_val)
    cs_gpp0_err = abs(cs_gpp0 - gpp0_val)
    max_deriv_err = max(
        jet_vs_cumulant_gp0_err,
        jet_vs_cumulant_gpp0_err,
        cs_gp0_err,
        cs_gpp0_err,
    )

    g1_frac = Fraction(cov_n_int, z3_int)
    g1_mp = frac_to_mpf(g1_frac)
    rem_mp = g1_mp - gp0_val
    rel_rem_mp = abs(rem_mp) / abs(gp0_val)
    transfer_ratio_mp = g1_mp / gp0_val

    # Parameter-free Gaussian linear-quadratic Pade ratio gamma_n = g_n''(0) / (2 |g_n'(0)|)
    gamma_n_mp = gpp0_val / (mp.mpf(2) * abs(gp0_val))
    pade_rel_rem_pred_mp = gamma_n_mp / (mp.mpf(1) + gamma_n_mp)
    pade_vs_exact_abs_diff_mp = abs(rel_rem_mp - pade_rel_rem_pred_mp)

    # Scan theta in [0, 1] for g_n''(theta) = kappa_3^{(2+theta)}(ln f, ln f, omega_3)
    grid_gpp = [
        evaluate_tilted_cumulants_at_theta(
            dims,
            omega3_vals,
            ln_dims,
            mp.mpf(step) / mp.mpf(THETA_GRID_STEPS),
        )[2]
        for step in range(THETA_GRID_STEPS + 1)
    ]
    min_gpp_grid = min(grid_gpp)
    max_gpp_grid = max(grid_gpp)
    half_gpp0_mp = mp.mpf(1) / mp.mpf(2) * gpp0_val
    half_sup_gpp_mp = mp.mpf(1) / mp.mpf(2) * max_gpp_grid

    # Order-6 Stieltjes-Hankel 3x3 determinant test on m_k = (k+1)! |a_{k+1}| (k = 0 to 4)
    stieltjes_moments = [
        mp.mpf(int_factorial(k + 1)) * abs(jet[k + 1]) for k in range(5)
    ]
    det_h0_3x3 = hankel_3x3_det(stieltjes_moments)
    sign_alt_order8 = all(
        (jet[m] > 0 if m % 2 == 0 else jet[m] < 0) for m in range(1, JET_ORDER + 1)
    )
    abs_tail_order8 = mp.fsum(abs(jet[m]) for m in range(2, JET_ORDER + 1))

    sigma_omega3_mp = mp.sqrt(mp.mpf(n * (n - 1) * (n - 2)) / mp.mpf(3))

    return {
        "n": n,
        "num_partitions": len(parts),
        "second_moment_exact_zero": second_moment_int == 0,
        "cov_n_int": str(cov_n_int),
        "z3_int": str(z3_int),
        "g1_rational": f"{g1_frac.numerator}/{g1_frac.denominator}",
        "g1_85dps": fmt_85(g1_mp),
        "g_prime_0_85dps": fmt_85(gp0_val),
        "g_double_prime_0_kappa3_85dps": fmt_85(gpp0_val),
        "g_triple_prime_0_kappa4_85dps": fmt_85(mp.mpf(6) * jet[3]),
        "taylor_remainder_R_n_85dps": fmt_85(rem_mp),
        "rel_remainder_abs_R_over_abs_gprime0_85dps": fmt_85(rel_rem_mp),
        "transfer_ratio_r_n_85dps": fmt_85(transfer_ratio_mp),
        "gqf_pade_gamma_n_85dps": fmt_85(gamma_n_mp),
        "gqf_pade_predicted_rel_remainder_85dps": fmt_85(pade_rel_rem_pred_mp),
        "gqf_pade_vs_exact_rel_remainder_diff_85dps": fmt_85(pade_vs_exact_abs_diff_mp),
        "gp0_over_sigma_omega3_85dps": fmt_85(gp0_val / sigma_omega3_mp),
        "gpp0_over_sigma_omega3_85dps": fmt_85(gpp0_val / sigma_omega3_mp),
        "min_kappa3_on_unit_grid_85dps": fmt_85(min_gpp_grid),
        "max_kappa3_on_unit_grid_85dps": fmt_85(max_gpp_grid),
        "max_kappa3_attained_at_theta_zero": max_gpp_grid == gpp0_val,
        "sign_alternation_holds_order_8": sign_alt_order8,
        "abs_taylor_tail_order_8_lt_abs_a1": bool(abs_tail_order8 < abs(jet[1])),
        "hankel_H0_3x3_det_85dps": fmt_85(det_h0_3x3),
        "lean_q8_upper_num_int": str(lean_upper_num_q8),
        "lean_q8_pincer_certificate_holds": lean_cert_holds,
        "max_jet_and_complex_step_deriv_err": mp.nstr(max_deriv_err, 12),
        "_gp0_mp": gp0_val,
        "_gpp0_mp": gpp0_val,
        "_rem_mp": rem_mp,
        "_rel_rem_mp": rel_rem_mp,
        "_gamma_mp": gamma_n_mp,
        "_pade_pred_mp": pade_rel_rem_pred_mp,
        "_min_gpp_mp": min_gpp_grid,
        "_half_gpp0_mp": half_gpp0_mp,
        "_half_sup_gpp_mp": half_sup_gpp_mp,
        "_det_h0_mp": det_h0_3x3,
        "_max_err_mp": max_deriv_err,
    }


def main() -> int:
    """Execute the 85-dps A3 mixed-cumulant & Pade remainder probe across n = 3 to 25."""
    set_compute_dps(WORK_DPS)
    print(
        "=== Exact 85-dps A3 Leg-2 Mixed-Cumulant, Gaussian Pade & Binary-Log Certificate Probe "
        f"(n = {N_MIN}..{N_MAX}, WORK_DPS={WORK_DPS}, OUT_DPS={OUT_DPS}) ==="
    )
    print(
        "  n | #parts |    g'(0)=Cov(ln f,w3) |   half_gpp0=half_k3 |   R_n=g(1)-g'(0) | "
        "|R_n|/|g'(0)| | Pade g/(1+g) | Q8_cert"
    )
    print("-" * 118)

    raw_rows: list[RowPayload] = []
    for n in range(N_MIN, N_MAX + 1):
        row = evaluate_level_n(n)
        raw_rows.append(row)
        gp_d = dec_disp(row["_gp0_mp"], 20)  # type: ignore[arg-type]
        hgpp_d = dec_disp(row["_half_gpp0_mp"], 20)  # type: ignore[arg-type]
        rem_d = dec_disp(row["_rem_mp"], 20)  # type: ignore[arg-type]
        rr_d = dec_disp(row["_rel_rem_mp"], 16)  # type: ignore[arg-type]
        pp_d = dec_disp(row["_pade_pred_mp"], 16)  # type: ignore[arg-type]
        print(
            f" {n:2d} | {row['num_partitions']:6d} | {gp_d:21.12f} | {hgpp_d:19.12f} | "
            f"{rem_d:16.12f} | {rr_d:13.10f} | {pp_d:12.10f} | {str(row['lean_q8_pincer_certificate_holds']):>7}"
        )

    all_second_moment_zero = all(bool(r["second_moment_exact_zero"]) for r in raw_rows)
    all_gp0_neg = all(r["_gp0_mp"] < 0 for r in raw_rows)  # type: ignore[operator]
    all_rem_pos_and_dominated = all(
        (r["_rem_mp"] > 0) and (r["_rel_rem_mp"] < mp.mpf(1))  # type: ignore[operator]
        for r in raw_rows
    )
    all_kappa3_pos_on_grid = all(r["_min_gpp_mp"] > 0 for r in raw_rows)  # type: ignore[operator]
    all_endpoint_sandwich_4_to_25 = all(
        (mp.mpf(0) < r["_rem_mp"] < r["_half_gpp0_mp"] < abs(r["_gp0_mp"]))  # type: ignore[operator,arg-type]
        and bool(r["max_kappa3_attained_at_theta_zero"])
        for r in raw_rows
        if int(r["n"]) >= 4  # type: ignore[arg-type]
    )
    n3_row = raw_rows[0]
    n3_sup_sandwich_ok = bool(
        mp.mpf(0) < n3_row["_rem_mp"] < n3_row["_half_sup_gpp_mp"] < abs(n3_row["_gp0_mp"])  # type: ignore[operator,arg-type]
    )
    all_lean_q8_cert_3_to_14 = all(
        bool(r["lean_q8_pincer_certificate_holds"])
        for r in raw_rows
        if int(r["n"]) <= LEAN_CERT_MAX  # type: ignore[arg-type]
    )
    all_sign_alt_8_to_25 = all(
        bool(r["sign_alternation_holds_order_8"])
        for r in raw_rows
        if int(r["n"]) >= 8  # type: ignore[arg-type]
    )
    hankel_fails_count = sum(
        1 for r in raw_rows if int(r["n"]) >= 6 and r["_det_h0_mp"] < 0  # type: ignore[arg-type,operator]
    )

    max_deriv_err = max(r["_max_err_mp"] for r in raw_rows)  # type: ignore[type-var]
    max_rel_rem = max(r["_rel_rem_mp"] for r in raw_rows)  # type: ignore[type-var]
    max_half_gpp0_ratio_4_to_25 = max(
        r["_gamma_mp"] for r in raw_rows if int(r["n"]) >= 4  # type: ignore[arg-type,type-var]
    )

    clean_rows: list[RowPayload] = [
        {k: v for k, v in r.items() if not k.startswith("_")} for r in raw_rows
    ]

    wb = WitnessBuilder(
        name="a3-leg2-mixed-cumulant-remainder",
        engine="python+mpmath+fraction",
        output_dir=HERE,
    )
    wb.set_description(
        "85-dps mixed-cumulant Taylor jet, parameter-free Gaussian linear-quadratic "
        "Pade scaling analysis, convexity-antitonicity remainder sandwich, and exact "
        "Q=8 binary-power logarithm certificate for covariance-kernel pincer Leg [A3] "
        "(qou-4wl1) across all partitions of n = 3 to 25 (115 working dps, 85 output "
        "dps, zero float64, zero fitting)."
    )
    wb.add_parameter("n_range", f"{N_MIN} to {N_MAX}")
    wb.add_parameter("lean_certificate_range", f"3 to {LEAN_CERT_MAX} (Q = {LEAN_BINARY_Q})")
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("jet_order", JET_ORDER)
    wb.add_parameter("complex_step_h", "10^-50")

    wb.add_data("per_n_table", clean_rows)
    wb.add_data(
        "summary",
        {
            "total_partitions_enumerated": sum(int(r["num_partitions"]) for r in clean_rows),  # type: ignore[arg-type]
            "max_rel_remainder_abs_R_over_abs_gprime0_85dps": fmt_85(max_rel_rem),
            "max_gamma_n_half_kappa3_over_abs_gprime0_n4_to_25_85dps": fmt_85(max_half_gpp0_ratio_4_to_25),
            "max_jet_and_complex_step_deriv_error": mp.nstr(max_deriv_err, 16),
            "hankel_H0_3x3_negative_det_count_n6_to_25": hankel_fails_count,
            "structural_mechanism_summary": (
                "Mixed Plancherel cumulants kappa_{m+1}(ln f, ..., ln f, omega_3) scale as "
                "Theta(n^{3/2}) for every m >= 1 (no n^{-1} Sniady genus decay per copy of ln f) "
                "because ln f carries both a linear projection onto the normalised 3-cycle mode "
                "omega_3 / sigma_n and an O(1)-variance quadratic chi-squared fluctuation "
                "-(gamma_n/2)(xi_3^2 - 1), yielding the Pade model g_n^{GQF}(theta) = "
                "g_n'(0) theta / (1 + gamma_n theta) with |R_n|/|g_n'(0)| ~ gamma_n/(1 + gamma_n) < 1; "
                "across all n = 4 to 25, 0 < R_n < (1/2) kappa_3(ln f, ln f, omega_3) < |g_n'(0)|."
            ),
        },
    )

    wb.add_assertion(
        name="mixed_cumulant_jet_matches_centred_formulas_and_complex_step_85dps",
        computed=mp.nstr(max_deriv_err, OUT_DPS),
        expected="0",
        tolerance=mp.nstr(mp.mpf(10) ** (-85), 5),
        source=(
            "Max error across n = 3 to 25 between order-8 Taylor jet, exact centred "
            "mixed-cumulant formulas (g'(0), kappa_3), and complex-step derivatives at h = 10^-50"
        ),
    )
    wb.add_assertion(
        name="a3_remainder_positive_and_strictly_dominated_n_3_to_25",
        computed=1 if (all_second_moment_zero and all_gp0_neg and all_rem_pos_and_dominated) else 0,
        expected=1,
        tolerance=0,
        source=(
            "Exact g_n(0) == 0, g_n'(0) < 0, R_n = g_n(1) - g_n'(0) > 0, and "
            "|R_n| / |g_n'(0)| < 1 across all n = 3 to 25 at 85 dps"
        ),
    )
    wb.add_assertion(
        name="kappa3_positive_and_endpoint_sandwich_holds_n_4_to_25",
        computed=1 if (all_kappa3_pos_on_grid and all_endpoint_sandwich_4_to_25 and n3_sup_sandwich_ok) else 0,
        expected=1,
        tolerance=0,
        source=(
            "kappa_3^{(2+theta)}(ln f, ln f, omega_3) > 0 on theta in [0,1] for n = 3 to 25, "
            "and 0 < R_n < (1/2) g_n''(0) < |g_n'(0)| for every n = 4 to 25"
        ),
    )
    wb.add_assertion(
        name="sign_alternation_holds_while_stieltjes_hankel_fails_cm_refuted",
        computed=1 if (all_sign_alt_8_to_25 and hankel_fails_count > 0) else 0,
        expected=1,
        tolerance=0,
        source=(
            "sign(a_m) = (-1)^m holds through order 8 for all n = 8 to 25 while 3x3 "
            "Stieltjes-Hankel determinant goes strictly negative (Bernstein CM refuted)"
        ),
    )
    wb.add_assertion(
        name="lean_q8_binary_log_pincer_certificate_exact_n_3_to_14",
        computed=1 if all_lean_q8_cert_3_to_14 else 0,
        expected=1,
        tolerance=0,
        source=(
            "Exact integer verification of the Q = 8 Nat.log 2 certificate "
            "2 * covLnUpperNum(8, k) * 6931471803 * cubeSum(k) < kernelValue(k) * 8 * k! * 10^10 "
            "matching Lean YoungDiagramPincerRemainderBounds for all k = 3 to 14"
        ),
    )

    out_path = wb.save(
        {
            "q0Anchor": "independent",
            "q0AnchorReason": (
                "Pure S_n Plancherel hook-dimension mixed cumulants and Taylor remainder "
                "bounds (qou-4wl1); zero q_0 or physical calibration dependence."
            ),
        }
    )
    print(f"\nMax jet/cumulant/complex-step error across n={N_MIN}..{N_MAX}: {dec_disp(max_deriv_err, 12):.3e}")
    print(
        f"Max |R_n|/|g'(0)| = {dec_disp(max_rel_rem, 16):.12f} < 1, "
        f"max gamma_n (n=4 to 25) = {dec_disp(max_half_gpp0_ratio_4_to_25, 16):.12f} < 1"
    )
    print(f"Hankel 3x3 det < 0 in {hankel_fails_count}/20 levels (n=6 to 25); Q=8 Lean cert n=3 to 14: {all_lean_q8_cert_3_to_14}")
    print(f"Witness written: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
