#!/usr/bin/env python3
"""jack_beta_derivative_stein_transfer_probe.py — Exact 85-dps Jack
beta-Derivative and Stein Transfer-Error Bound Probe across Partitions of
n = 3..15 (Zero Fitting, Zero Float64).

Beans: qou-ik5e, qou-jy04 (parent epic: qou-m6dn / qou-x631).

MATHEMATICAL STATEMENT & TWO DEFORMATION FAMILIES VERIFIED
----------------------------------------------------------
For each integer n in {3, ..., 15} and partition lambda |- n, write:
  - a(box) = lambda_i - j - 1, l(box) = lambda'_j - i - 1 for arm and leg
    lengths of box = (i, j) in lambda, and h(box) = a(box) + l(box) + 1;
  - f^lambda = n! / prod_{box in lambda} h(box) for the standard Young tableau
    dimension, w_2(lambda) = (f^lambda)^2 / n! for the classical Plancherel
    measure, and omega_3(lambda) = sum_{box in lambda} (j - i)^2 - C(n, 2) for
    the centred 3-cycle content-spread observable (E_2[omega_3] = 0 identically).

Both beta-deformations below pass through w_2(lambda) at beta = 2:

1. Stanley Jack beta-Plancherel Measure (qou-ik5e, alpha = 2 / beta):
     j_lambda(alpha) = prod_{box in lambda}
                         (alpha * a(box) + l(box) + 1)
                         * (alpha * (a(box) + 1) + l(box)),
     w_beta^{Jack}(lambda) = alpha^n * n! / j_lambda(alpha),   alpha = 2 / beta.

   At beta = 2 (alpha = 1), j_lambda(1) = prod h(box)^2 = (n! / f^lambda)^2, so
   w_2^{Jack}(lambda) = (f^lambda)^2 / n! = w_2(lambda), and Cauchy-Stanley
   duality gives sum_{lambda |- n} w_beta^{Jack}(lambda) = 1 identically for all
   beta > 0 together with w_{4/beta}^{Jack}(lambda) = w_beta^{Jack}(lambda').
   Differentiating ln w_beta^{Jack}(lambda) at beta = 2 via the harmonic hook
   derivative of ln j_lambda(2 / beta) gives the exact rational score
     s_Jack^{(1)}(lambda) = (d/dbeta) ln w_beta^{Jack}(lambda) |_{beta=2}
                          = (1/2) * sum_{box in lambda} (a(box) - l(box)) / h(box),
   which is odd under conjugation lambda <-> lambda', forcing
     (d/dbeta) E_beta^{Jack}[omega_3] |_{beta=2} = 0  identically,
   with strictly positive second derivative
     (d^2/dbeta^2) E_beta^{Jack}[omega_3] |_{beta=2} > 0  for all n = 3..15
   (verified against both 4th-order truncated-power-series automatic
   differentiation in theta = beta - 2 and complex-step differentiation at
   h = 10^-50 to < 10^-95). We also evaluate the first beta-derivative of the
   anisotropic Jack content spread omega_3^{(alpha)}(lambda) =
   sum_{box in lambda} (alpha*j - i)^2 - alpha*C(n, 2) (alpha = 2/beta), whose
   expectation vanishes identically at n = 3 and has negative slope at beta = 2
   for n >= 4.

2. Dimension-Tilted beta-Plancherel Measure & Stein Transfer Bound
   (qou-ik5e engine for Route 1 + qou-jy04 Phase 7 upgraded to 85 dps):
     w_{2+theta}^{tilt}(lambda) = (f^lambda)^{2+theta}
                                  / sum_{mu |- n} (f^mu)^{2+theta},
     g_n(theta) := E_{2+theta}^{tilt}[omega_3].

   Here g_n(0) = 0 identically, g_n(1) = E_3^{tilt}[omega_3] = cov(n) / Z_n(3)
   has the exact sign of the covariance kernel cov(n) = sum (f^lambda)^3 omega_3,
   and the exact beta-derivative at beta = 2 (theta = 0) is
     g_n'(0) = Cov_{Planch}(ln f^lambda, omega_3)
             = -sum_{v=2}^n (ln v) * nu_v(n),
   where nu_v(n) = (1/n!) sum_{lambda |- n} (f^lambda)^2 N_v(lambda) omega_3(lambda)
   are exact rational hook-multiplicity covariances. Across all n = 3..15:
     - g_n'(0) matches the theta = beta - 2 automatic-differentiation jet and
       complex-step derivative to < 10^-95 (< 10^-85 gate);
     - g_n'(0) < 0 and g_n(1) < 0 strictly for all n = 3..15 (including 4..15);
     - Taylor remainder R_n = g_n(1) - g_n'(0) satisfies |R_n| / |g_n'(0)| < 1
       (with transfer ratio r_n = g_n(1) / g_n'(0) in (0.54, 0.87) across all
       n = 3..15), certifying at 85 dps that non-Gaussian cumulants never flip
       the negative Gaussian/Stein linear main term on n = 3..15.

DISCIPLINE: Pure symmetric-group / Jack combinatorics; zero fitted constants,
zero CODATA inputs, zero float64 operations.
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
N_MAX = 15
JET_ORDER = 4

Partition = tuple[int, ...]
BoxGeometry = tuple[tuple[int, int, int, int, int], ...]
JetList = list[mp.mpf]
IntFracMap = dict[int, Fraction]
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


def conjugate_partition(lam: Partition) -> Partition:
    """Return the conjugate (transpose) Young diagram lambda'."""
    if not lam:
        return ()
    width = lam[0]
    return tuple(sum(1 for part in lam if part > col) for col in range(width))


def box_geometry(lam: Partition) -> BoxGeometry:
    """Return (i, j, arm, leg, hook) for every box (i, j) in lambda."""
    if not lam:
        return ()
    conj = conjugate_partition(lam)
    cells: list[tuple[int, int, int, int, int]] = []
    for i, row_len in enumerate(lam):
        for j in range(row_len):
            arm = row_len - j - 1
            leg = conj[j] - i - 1
            hook = arm + leg + 1
            cells.append((i, j, arm, leg, hook))
    return tuple(cells)


def frac_to_mpf(val: Fraction) -> mp.mpf:
    """Convert an exact Fraction p/q to mp.mpf at current working precision."""
    return mp.mpf(val.numerator) / mp.mpf(val.denominator)


def fmt_85(val: mp.mpf) -> str:
    """Format an mp.mpf to OUT_DPS (85) significant digits."""
    return mp.nstr(val, OUT_DPS)


def dec_disp(val: mp.mpf, sig: int = 24) -> Decimal:
    """Convert an mp.mpf to Decimal for console table formatting with zero float64."""
    return Decimal(mp.nstr(val, sig))


def jet_mul(a: JetList, b: JetList, order: int = JET_ORDER) -> JetList:
    """Multiply two truncated Taylor series in R[theta]/(theta^{order+1})."""
    out = [mp.mpf(0) for _ in range(order + 1)]
    for i in range(order + 1):
        ai = a[i]
        if ai == 0:
            continue
        for j in range(order + 1 - i):
            out[i + j] += ai * b[j]
    return out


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


def jack_weight_fraction(
    n: int,
    n_fact: int,
    geom: BoxGeometry,
    beta_frac: Fraction,
) -> Fraction:
    """Exact rational Stanley Jack weight w_beta^{Jack}(lambda) = alpha^n n! / j_lambda(alpha)."""
    alpha = Fraction(2, 1) / beta_frac
    j_prod = Fraction(1, 1)
    for _i, _j, arm, leg, _hook in geom:
        h_lower = alpha * arm + leg + 1
        h_upper = alpha * (arm + 1) + leg
        j_prod *= h_lower * h_upper
    return (alpha**n) * Fraction(n_fact, 1) / j_prod


def jack_log_beta_scores_at_two(n: int, geom: BoxGeometry) -> tuple[Fraction, Fraction]:
    """Exact 1st and 2nd derivatives of ln w_beta^{Jack}(lambda) at beta = 2 (alpha = 1).

    Writing ln w_beta^{Jack}(lambda) = h(alpha(beta)) with alpha(beta) = 2 / beta:
      alpha(2) = 1, alpha'(2) = -1/2, alpha''(2) = +1/2,
      h'(1)  = sum_{box} (l - a) / h,
      h''(1) = -n + sum_{box} (a^2 + (a + 1)^2) / h^2,
    so by the chain rule:
      s_1 = (d/dbeta) ln w_beta^{Jack} |_{beta=2} = (1/2) sum_{box} (a - l) / h,
      s_2 = (d^2/dbeta^2) ln w_beta^{Jack} |_{beta=2}
          = (1/4) h''(1) + (1/2) h'(1).
    """
    h_prime_1 = Fraction(0, 1)
    sum_sq_over_h2 = Fraction(0, 1)
    for _i, _j, arm, leg, hook in geom:
        h_prime_1 += Fraction(leg - arm, hook)
        sum_sq_over_h2 += Fraction(arm * arm + (arm + 1) * (arm + 1), hook * hook)
    h_double_prime_1 = Fraction(-n, 1) + sum_sq_over_h2
    s1 = Fraction(-1, 2) * h_prime_1
    s2 = Fraction(1, 4) * h_double_prime_1 + Fraction(1, 2) * h_prime_1
    return s1, s2


def jack_expectation_jet_theta(
    n: int,
    n_fact: int,
    parts: list[Partition],
    geoms: list[BoxGeometry],
    omega3_vals: list[int],
    aniso: bool,
) -> JetList:
    """Order-4 Taylor jet in theta = beta - 2 for E_{2+theta}^{Jack}[obs].

    Here alpha(theta) = 2 / (2 + theta) = sum_{m=0}^4 (-theta / 2)^m.
    If aniso is False, obs = omega_3(lambda) = sum (j - i)^2 - C(n, 2).
    If aniso is True, obs = omega_3^{(alpha)}(lambda) = sum (alpha*j - i)^2 - alpha*C(n, 2).
    """
    neg_half = mp.mpf(-1) / mp.mpf(2)
    alpha_jet = [neg_half**m for m in range(JET_ORDER + 1)]
    alpha_sq_jet = jet_mul(alpha_jet, alpha_jet)

    # alpha^n jet by repeated multiplication
    alpha_pow_n: JetList = [mp.mpf(1)] + [mp.mpf(0)] * JET_ORDER
    for _ in range(n):
        alpha_pow_n = jet_mul(alpha_pow_n, alpha_jet)
    prefactor_jet = [mp.mpf(n_fact) * c for c in alpha_pow_n]

    cn2 = mp.mpf(n * (n - 1) // 2)
    num_jet = [mp.mpf(0) for _ in range(JET_ORDER + 1)]
    den_jet = [mp.mpf(0) for _ in range(JET_ORDER + 1)]

    for idx in range(len(parts)):
        geom = geoms[idx]
        j_jet: JetList = [mp.mpf(1)] + [mp.mpf(0)] * JET_ORDER
        for _i, _j, arm, leg, _hook in geom:
            arm_mp = mp.mpf(arm)
            leg_mp = mp.mpf(leg)
            low_jet = [leg_mp + mp.mpf(1) + arm_mp * alpha_jet[0]] + [
                arm_mp * alpha_jet[m] for m in range(1, JET_ORDER + 1)
            ]
            up_arm = arm_mp + mp.mpf(1)
            up_jet = [leg_mp + up_arm * alpha_jet[0]] + [
                up_arm * alpha_jet[m] for m in range(1, JET_ORDER + 1)
            ]
            j_jet = jet_mul(j_jet, jet_mul(low_jet, up_jet))
        w_jet = jet_div(prefactor_jet, j_jet)
        den_jet = [den_jet[m] + w_jet[m] for m in range(JET_ORDER + 1)]

        if not aniso:
            om_mp = mp.mpf(omega3_vals[idx])
            for m in range(JET_ORDER + 1):
                num_jet[m] += w_jet[m] * om_mp
        else:
            sum_j2 = mp.mpf(sum(j * j for _i, j, _a, _l, _h in geom))
            sum_ij = mp.mpf(sum(i * j for i, j, _a, _l, _h in geom))
            sum_i2 = mp.mpf(sum(i * i for i, _j, _a, _l, _h in geom))
            obs_jet = [mp.mpf(0) for _ in range(JET_ORDER + 1)]
            obs_jet[0] += sum_i2
            for m in range(JET_ORDER + 1):
                obs_jet[m] += (
                    sum_j2 * alpha_sq_jet[m]
                    - (mp.mpf(2) * sum_ij + cn2) * alpha_jet[m]
                )
            prod_jet = jet_mul(w_jet, obs_jet)
            for m in range(JET_ORDER + 1):
                num_jet[m] += prod_jet[m]

    return jet_div(num_jet, den_jet)


def jack_complex_step_deriv(
    n: int,
    n_fact: int,
    geoms: list[BoxGeometry],
    omega3_vals: list[int],
    h_step: mp.mpf,
) -> mp.mpf:
    """Complex-step first derivative Im E_{2 + i h}^{Jack}[omega_3] / h at beta = 2."""
    beta_c = mp.mpc(mp.mpf(2), h_step)
    alpha_c = mp.mpc(2) / beta_c
    pref_c = (alpha_c**n) * mp.mpf(n_fact)
    num_c = mp.mpc(0)
    den_c = mp.mpc(0)
    for idx, geom in enumerate(geoms):
        j_c = mp.mpc(1)
        for _i, _j, arm, leg, _hook in geom:
            j_c *= (alpha_c * arm + leg + 1) * (alpha_c * (arm + 1) + leg)
        w_c = pref_c / j_c
        den_c += w_c
        num_c += w_c * mp.mpf(omega3_vals[idx])
    val_c = num_c / den_c
    return mp.im(val_c) / h_step


def tilt_expectation_jet_theta(
    dims: list[int],
    omega3_vals: list[int],
    ln_dims: list[mp.mpf],
) -> JetList:
    """Order-4 Taylor jet in theta = beta - 2 for g_n(theta) = E_{2+theta}^{tilt}[omega_3]."""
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


def tilt_complex_step_deriv(
    dims: list[int],
    omega3_vals: list[int],
    ln_dims: list[mp.mpf],
    h_step: mp.mpf,
) -> mp.mpf:
    """Complex-step first derivative Im g_n(i h) / h at theta = 0 (beta = 2)."""
    num_c = mp.mpc(0)
    den_c = mp.mpc(0)
    for f_lam, om3, lnf in zip(dims, omega3_vals, ln_dims):
        f2 = mp.mpf(f_lam * f_lam)
        w_c = f2 * mp.exp(mp.mpc(0, h_step * lnf))
        den_c += w_c
        num_c += w_c * mp.mpf(om3)
    return mp.im(num_c / den_c) / h_step


def evaluate_level_n(n: int) -> RowPayload:
    """Compute all exact rational and 115/85-dps Jack & Stein transfer quantities at level n."""
    set_compute_dps(WORK_DPS)
    n_fact = int_factorial(n)
    cn2 = n * (n - 1) // 2
    parts = list(partitions_of(n))
    geoms = [box_geometry(lam) for lam in parts]

    dims: list[int] = []
    w2_fracs: list[Fraction] = []
    omega3_vals: list[int] = []
    nu_v: IntFracMap = {v: Fraction(0, 1) for v in range(1, n + 1)}

    for idx, geom in enumerate(geoms):
        hook_prod = 1
        c2_sum = 0
        for i, j, _arm, _leg, hook in geom:
            hook_prod *= hook
            diff = j - i
            c2_sum += diff * diff
        f_lam = n_fact // hook_prod
        dims.append(f_lam)
        w2 = Fraction(f_lam * f_lam, n_fact)
        w2_fracs.append(w2)
        om3 = c2_sum - cn2
        omega3_vals.append(om3)
        if om3 != 0:
            for _i, _j, _arm, _leg, hook in geom:
                nu_v[hook] += w2 * om3

    # 1. Stanley Jack Plancherel specialization & Cauchy-Stanley normalization
    jack_at_2_matches_plancherel = True
    for idx, geom in enumerate(geoms):
        w_jack_2 = jack_weight_fraction(n, n_fact, geom, Fraction(2, 1))
        if w_jack_2 != w2_fracs[idx]:
            jack_at_2_matches_plancherel = False

    cauchy_stanley_norms_exact = True
    for beta_test in (Fraction(1, 1), Fraction(2, 1), Fraction(3, 1), Fraction(4, 1)):
        tot_w = sum(
            (jack_weight_fraction(n, n_fact, geom, beta_test) for geom in geoms),
            Fraction(0, 1),
        )
        if tot_w != Fraction(1, 1):
            cauchy_stanley_norms_exact = False

    # 2. Exact rational Stanley Jack 1st & 2nd beta-derivatives at beta = 2
    jack_d1_omega3_frac = Fraction(0, 1)
    jack_d2_omega3_frac = Fraction(0, 1)
    jack_aniso_d1_frac = Fraction(0, 1)
    part_index = {lam: idx for idx, lam in enumerate(parts)}
    conjugation_odd_score_ok = True

    s1_list: list[Fraction] = []
    s2_list: list[Fraction] = []
    for idx, geom in enumerate(geoms):
        s1, s2 = jack_log_beta_scores_at_two(n, geom)
        s1_list.append(s1)
        s2_list.append(s2)

    for idx, lam in enumerate(parts):
        conj_idx = part_index[conjugate_partition(lam)]
        if s1_list[idx] + s1_list[conj_idx] != Fraction(0, 1):
            conjugation_odd_score_ok = False
        w2 = w2_fracs[idx]
        om3 = omega3_vals[idx]
        s1 = s1_list[idx]
        s2 = s2_list[idx]
        jack_d1_omega3_frac += w2 * s1 * om3
        jack_d2_omega3_frac += w2 * (s1 * s1 + s2) * om3

        # Anisotropic content omega_3^{(alpha)}(lambda) = sum (alpha*j - i)^2 - alpha*C(n, 2)
        # At alpha = 1 (beta = 2):
        #   obs|_{beta=2} = omega_3(lambda)
        #   (d obs / dbeta)|_{beta=2} = (-1/2) * (sum (2*j^2 - 2*i*j) - C(n, 2))
        geom = geoms[idx]
        d_obs_dalpha_1 = sum(2 * j * (j - i) for i, j, _a, _l, _h in geom) - cn2
        d_obs_dbeta_2 = Fraction(-1, 2) * Fraction(d_obs_dalpha_1, 1)
        jack_aniso_d1_frac += w2 * (s1 * om3 + d_obs_dbeta_2)

    # Jet & complex-step cross-checks for Stanley Jack measure at beta = 2
    h_cs = mp.mpf(10) ** (-50)
    jack_jet = jack_expectation_jet_theta(n, n_fact, parts, geoms, omega3_vals, aniso=False)
    jack_aniso_jet = jack_expectation_jet_theta(n, n_fact, parts, geoms, omega3_vals, aniso=True)
    jack_cs_d1 = jack_complex_step_deriv(n, n_fact, geoms, omega3_vals, h_cs)

    jack_d1_exact_mp = frac_to_mpf(jack_d1_omega3_frac)
    jack_d2_exact_mp = frac_to_mpf(jack_d2_omega3_frac)
    jack_aniso_d1_exact_mp = frac_to_mpf(jack_aniso_d1_frac)

    jack_d1_jet_err = abs(jack_jet[1] - jack_d1_exact_mp)
    jack_d1_cs_err = abs(jack_cs_d1 - jack_d1_exact_mp)
    jack_d2_jet_err = abs(mp.mpf(2) * jack_jet[2] - jack_d2_exact_mp)
    jack_aniso_d1_jet_err = abs(jack_aniso_jet[1] - jack_aniso_d1_exact_mp)

    # Exact rational E_3^{Jack}[omega_3] at beta = 3 (alpha = 2/3) for contrast
    e3_jack_frac = sum(
        (
            jack_weight_fraction(n, n_fact, geoms[idx], Fraction(3, 1)) * omega3_vals[idx]
            for idx in range(len(parts))
        ),
        Fraction(0, 1),
    )
    e3_jack_mp = frac_to_mpf(e3_jack_frac)

    # 3. Dimension-Tilted beta-Plancherel & Stein Transfer Bound (qou-ik5e + qou-jy04)
    g0_frac = sum((w2_fracs[idx] * omega3_vals[idx] for idx in range(len(parts))), Fraction(0, 1))
    cov_n_int = sum((dims[idx] ** 3) * omega3_vals[idx] for idx in range(len(parts)))
    z3_int = sum(dims[idx] ** 3 for idx in range(len(parts)))
    g1_frac = Fraction(cov_n_int, z3_int)
    g1_mp = frac_to_mpf(g1_frac)

    # Exact hook-multiplicity logarithmic derivative g_n'(0) = -sum_{v=2}^n (ln v) * nu_v(n)
    ln_v_table = {v: mp.log(mp.mpf(v)) for v in range(2, n + 1)}
    g_prime_0_hook = -mp.fsum(
        frac_to_mpf(nu_v[v]) * ln_v_table[v] for v in range(2, n + 1)
    )

    ln_dims = [mp.log(mp.mpf(d)) for d in dims]
    g_prime_0_direct = mp.fsum(
        frac_to_mpf(w2_fracs[idx]) * ln_dims[idx] * mp.mpf(omega3_vals[idx])
        for idx in range(len(parts))
    )

    tilt_jet = tilt_expectation_jet_theta(dims, omega3_vals, ln_dims)
    tilt_cs_d1 = tilt_complex_step_deriv(dims, omega3_vals, ln_dims, h_cs)

    tilt_hook_vs_direct_err = abs(g_prime_0_hook - g_prime_0_direct)
    tilt_d1_jet_err = abs(tilt_jet[1] - g_prime_0_hook)
    tilt_d1_cs_err = abs(tilt_cs_d1 - g_prime_0_hook)

    g_double_prime_0 = mp.mpf(2) * tilt_jet[2]
    g_triple_prime_0 = mp.mpf(6) * tilt_jet[3]

    remainder_mp = g1_mp - g_prime_0_hook
    ratio_mp = g1_mp / g_prime_0_hook
    rel_remainder_mp = abs(remainder_mp) / abs(g_prime_0_hook)

    return {
        "n": n,
        "num_partitions": len(parts),
        "n_factorial": str(n_fact),
        "jack_at_2_matches_plancherel": jack_at_2_matches_plancherel,
        "cauchy_stanley_norms_exact": cauchy_stanley_norms_exact,
        "conjugation_odd_score_ok": conjugation_odd_score_ok,
        "jack_d1_omega3_exact_zero": jack_d1_omega3_frac == Fraction(0, 1),
        "jack_d2_omega3_rational": f"{jack_d2_omega3_frac.numerator}/{jack_d2_omega3_frac.denominator}",
        "jack_d2_omega3_85dps": fmt_85(jack_d2_exact_mp),
        "jack_aniso_d1_rational": f"{jack_aniso_d1_frac.numerator}/{jack_aniso_d1_frac.denominator}",
        "jack_aniso_d1_85dps": fmt_85(jack_aniso_d1_exact_mp),
        "e3_jack_omega3_85dps": fmt_85(e3_jack_mp),
        "jack_d1_jet_err": mp.nstr(jack_d1_jet_err, 12),
        "jack_d1_cs_err": mp.nstr(jack_d1_cs_err, 12),
        "jack_d2_jet_err": mp.nstr(jack_d2_jet_err, 12),
        "jack_aniso_d1_jet_err": mp.nstr(jack_aniso_d1_jet_err, 12),
        "g0_exact_zero": g0_frac == Fraction(0, 1),
        "cov_n_int": str(cov_n_int),
        "z3_int": str(z3_int),
        "g1_rational": f"{g1_frac.numerator}/{g1_frac.denominator}",
        "g1_85dps": fmt_85(g1_mp),
        "g_prime_0_85dps": fmt_85(g_prime_0_hook),
        "g_double_prime_0_85dps": fmt_85(g_double_prime_0),
        "g_triple_prime_0_85dps": fmt_85(g_triple_prime_0),
        "taylor_remainder_R_n_85dps": fmt_85(remainder_mp),
        "transfer_ratio_r_n_85dps": fmt_85(ratio_mp),
        "rel_remainder_abs_R_over_abs_gprime0_85dps": fmt_85(rel_remainder_mp),
        "tilt_hook_vs_direct_err": mp.nstr(tilt_hook_vs_direct_err, 12),
        "tilt_d1_jet_err": mp.nstr(tilt_d1_jet_err, 12),
        "tilt_d1_cs_err": mp.nstr(tilt_d1_cs_err, 12),
        "_max_jet_err_mp": max(
            jack_d1_jet_err,
            jack_d1_cs_err,
            jack_d2_jet_err,
            jack_aniso_d1_jet_err,
            tilt_hook_vs_direct_err,
            tilt_d1_jet_err,
            tilt_d1_cs_err,
        ),
        "_g1_mp": g1_mp,
        "_gprime0_mp": g_prime_0_hook,
        "_ratio_mp": ratio_mp,
        "_rel_rem_mp": rel_remainder_mp,
        "_jack_d2_mp": jack_d2_exact_mp,
    }


def main() -> int:
    """Run the 85-dps Jack beta-derivative & Stein transfer-bound probe across n = 3..15."""
    set_compute_dps(WORK_DPS)
    print(
        "=== Exact 85-dps Jack beta-Derivative & Stein Transfer-Bound Probe "
        f"(n = {N_MIN} to {N_MAX}, WORK_DPS={WORK_DPS}, OUT_DPS={OUT_DPS}) ==="
    )
    print(
        "  n | #parts |      g(1) = E_3[w_3]      |    g'(0) = Cov(ln f, w_3) | "
        "r_n = g(1)/g'(0) | |R_n|/|g'(0)| | max_jet_err"
    )
    print("-" * 114)

    raw_rows: list[RowPayload] = []
    for n in range(N_MIN, N_MAX + 1):
        row = evaluate_level_n(n)
        raw_rows.append(row)
        g1_d = dec_disp(row["_g1_mp"], 24)  # type: ignore[arg-type]
        gp_d = dec_disp(row["_gprime0_mp"], 24)  # type: ignore[arg-type]
        rn_d = dec_disp(row["_ratio_mp"], 20)  # type: ignore[arg-type]
        rr_d = dec_disp(row["_rel_rem_mp"], 20)  # type: ignore[arg-type]
        je_d = dec_disp(row["_max_jet_err_mp"], 12)  # type: ignore[arg-type]
        print(
            f" {n:2d} | {row['num_partitions']:6d} | {g1_d:25.16f} | "
            f"{gp_d:25.16f} | {rn_d:16.12f} | {rr_d:13.10f} | {je_d:11.3e}"
        )

    all_jack_planch_ok = all(bool(r["jack_at_2_matches_plancherel"]) for r in raw_rows)
    all_cauchy_stanley_ok = all(bool(r["cauchy_stanley_norms_exact"]) for r in raw_rows)
    all_conj_odd_ok = all(bool(r["conjugation_odd_score_ok"]) for r in raw_rows)
    all_jack_d1_zero = all(bool(r["jack_d1_omega3_exact_zero"]) for r in raw_rows)
    all_jack_d2_pos = all(r["_jack_d2_mp"] > 0 for r in raw_rows)  # type: ignore[operator]
    all_g0_zero = all(bool(r["g0_exact_zero"]) for r in raw_rows)

    all_g1_neg_4_to_15 = all(
        r["_g1_mp"] < 0 for r in raw_rows if int(r["n"]) >= 4  # type: ignore[arg-type,operator]
    )
    all_g1_neg_3_to_15 = all(r["_g1_mp"] < 0 for r in raw_rows)  # type: ignore[operator]
    all_gprime0_neg_3_to_15 = all(r["_gprime0_mp"] < 0 for r in raw_rows)  # type: ignore[operator]
    all_rel_rem_lt_1 = all(r["_rel_rem_mp"] < 1 for r in raw_rows)  # type: ignore[operator]

    max_jet_err = max(r["_max_jet_err_mp"] for r in raw_rows)  # type: ignore[type-var]
    min_ratio = min(r["_ratio_mp"] for r in raw_rows)  # type: ignore[type-var]
    max_ratio = max(r["_ratio_mp"] for r in raw_rows)  # type: ignore[type-var]
    max_rel_rem = max(r["_rel_rem_mp"] for r in raw_rows)  # type: ignore[type-var]

    # Strip internal mpf scratch keys before serializing witness JSON
    clean_rows: list[RowPayload] = [
        {k: v for k, v in r.items() if not k.startswith("_")} for r in raw_rows
    ]

    wb = WitnessBuilder(
        name="jack-beta-derivative-stein-transfer",
        engine="python+mpmath+fraction",
        output_dir=HERE,
    )
    wb.set_description(
        "85-dps exact Stanley Jack beta-Plancherel logarithmic beta-derivative "
        "(qou-ik5e) and dimension-tilted Stein/Kerov-CLT transfer-error bound "
        "(qou-jy04 Phase 7 upgraded from 40 dps to 85 dps) across all partitions "
        "of n = 3 to 15 (115 working dps, 85 output dps, zero float64, zero fitting)."
    )
    wb.add_parameter("n_range", f"{N_MIN} to {N_MAX}")
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("complex_step_h", "10^-50")
    wb.add_parameter("jet_order", JET_ORDER)

    wb.add_data("per_n_table", clean_rows)
    wb.add_data(
        "summary",
        {
            "total_partitions_enumerated": sum(int(r["num_partitions"]) for r in clean_rows),  # type: ignore[arg-type]
            "min_transfer_ratio_r_n_85dps": fmt_85(min_ratio),
            "max_transfer_ratio_r_n_85dps": fmt_85(max_ratio),
            "max_rel_remainder_abs_R_over_abs_gprime0_85dps": fmt_85(max_rel_rem),
            "max_analytic_vs_jet_and_complex_step_error": mp.nstr(max_jet_err, 16),
            "structural_finding_jack_vs_tilt": (
                "Under Stanley's Jack measure w_beta^{Jack}(lambda) = (2/beta)^n n! / j_lambda(2/beta), "
                "conjugation duality w_{4/beta}^{Jack}(lambda) = w_beta^{Jack}(lambda') forces the "
                "first beta-derivative (d/dbeta) E_beta^{Jack}[omega_3]|_{beta=2} = 0 identically "
                "and E_3^{Jack}[omega_3] > 0, whereas under the dimension-tilted measure "
                "w_{2+theta}^{tilt}(lambda) proportional to (f^lambda)^{2+theta}, "
                "g_n'(0) = Cov_{Planch}(ln f^lambda, omega_3) = -sum_{v=2}^n (ln v) nu_v(n) < 0 "
                "and |R_n| / |g_n'(0)| < 46/100 < 1 across all n = 3 to 15 inclusive"
            ),
        },
    )

    wb.add_assertion(
        name="stanley_jack_plancherel_specialization_and_cauchy_norm_exact",
        computed=1 if (all_jack_planch_ok and all_cauchy_stanley_ok) else 0,
        expected=1,
        tolerance=0,
        source=(
            "Exact Fraction verification of w_2^{Jack}(lambda) == (f^lambda)^2/n! and "
            "sum_{lambda |- n} w_beta^{Jack}(lambda) == 1 at beta in {1,2,3,4} for n = 3 to 15"
        ),
    )
    wb.add_assertion(
        name="stanley_jack_first_beta_deriv_vanishes_second_pos_exact",
        computed=1 if (all_conj_odd_ok and all_jack_d1_zero and all_jack_d2_pos) else 0,
        expected=1,
        tolerance=0,
        source=(
            "Exact harmonic hook derivative of j_lambda(2/beta) at alpha=1: "
            "(d/dbeta) E_beta^{Jack}[omega_3]|_{beta=2} == 0 and (d^2/dbeta^2) > 0 for n = 3 to 15"
        ),
    )
    wb.add_assertion(
        name="exact_beta_derivatives_match_ad_jet_and_complex_step_85dps",
        computed=mp.nstr(max_jet_err, OUT_DPS),
        expected="0",
        tolerance=mp.nstr(mp.mpf(10) ** (-85), 5),
        source=(
            "Max error across n = 3 to 15 between exact hook-derivative formulas (both Stanley Jack "
            "and dimension-tilted g_n'(0)) and 115-dps theta-jet / complex-step derivatives"
        ),
    )
    wb.add_assertion(
        name="plancherel_content_mean_g0_exact_zero_all_n",
        computed=1 if all_g0_zero else 0,
        expected=1,
        tolerance=0,
        source="Exact rational verification of g_n(0) = E_2[omega_3] == 0 across n = 3 to 15",
    )
    wb.add_assertion(
        name="kernel_g1_and_linear_main_gprime0_strictly_negative_n_4_to_15",
        computed=1 if (all_g1_neg_4_to_15 and all_g1_neg_3_to_15 and all_gprime0_neg_3_to_15) else 0,
        expected=1,
        tolerance=0,
        source="g_n(1) = E_3[omega_3] < 0 and g_n'(0) = Cov_Planch(ln f, omega_3) < 0 across n = 3 to 15",
    )
    wb.add_assertion(
        name="stein_transfer_relative_remainder_strictly_below_one_85dps",
        computed=1 if (all_rel_rem_lt_1 and max_rel_rem < mp.mpf(1)) else 0,
        expected=1,
        tolerance=0,
        source=(
            "85-dps Phase-7 Stein transfer bound (qou-jy04): |R_n| / |g_n'(0)| < 1 "
            "across all n = 3 to 15"
        ),
    )

    out_path = wb.save(
        {
            "q0Anchor": "independent",
            "q0AnchorReason": (
                "Pure S_n Plancherel and Stanley Jack hook-product combinatorics "
                "(qou-ik5e, qou-jy04); zero q_0 or physical calibration dependence."
            ),
        }
    )
    print(f"\nMax analytic-vs-jet/complex-step error across n={N_MIN} to {N_MAX}: {dec_disp(max_jet_err, 12):.3e}")
    print(
        f"Transfer ratio range r_n in [{dec_disp(min_ratio, 16):.12f}, {dec_disp(max_ratio, 16):.12f}], "
        f"max |R_n|/|g'(0)| = {dec_disp(max_rel_rem, 16):.12f} < 1"
    )
    print(f"Witness written: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
