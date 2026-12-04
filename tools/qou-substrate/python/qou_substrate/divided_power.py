"""Lean-backed `[CommRing R]` divided-power, formal-series, and Chebyshev evaluators.

Every recurrence and closed form in this module is backed by a `0 sorry` `[CommRing R]` or
`[Field K]` Lean 4 theorem in the QOU algebraic core (`epic qou-dk7p`, Wave 4b):

1. **Homogeneous Chebyshev / `K_0(Rep U_q(sl_2))` state recurrences**
   (`QOU.MTower.MassStatesDownstream.qiHomog`, `qiHomog_colour_weight_cleared`,
   `colour_weight_partial_sum_homog`, `colour_weight_tail_hasSum`):
   - `qi_homog_pair(a_int, b_int, n)`: exact `int` `O(log n)` 2x2 matrix binary exponentiation
     for `(U_n(A, B), U_{n+1}(A, B))` with `U_{k+2} = A U_{k+1} - B^2 U_k`.
   - `colour_weight_partial_sum_exact(q_num, q_den, n_max)`: single-fraction exact evaluation of
     `sum_{k=0..N-1} [k+1]_q / [2]_q^k` with zero in-loop `gcd` / `Fraction` reductions.
   - `colour_weight_ladder_mpf(q, k_max)` & `colour_weight_tail_closed_mpf(q, k_cut)`: exact
     `mpmath.mpf` Chebyshev ladder and closed-form tail `sum_{k > K} tau(P_k)`, replacing
     `mp.nsum` numerical quadrature in `mtower_colour_fidelity.py`.

2. **Divided-power `q`-exponential ladder for compact quantum dilogarithm `phi_q`**
   (`QOU.QCalculus.GaroufalidisWheelerPochhammerModule.qExp_divided_power_qdiff_trunc`):
   - `phi_q_divided_power(z_val, q_inv, max_k, eps)`: evaluates `(q^{-1} z; q^{-1})_inf^{-1}`
     inside `|z| < 1` via the cached `[Field K]` divided-power ladder
     `c_0 = 1`, `c_n = (q^{-1} / (1 - q^{-n})) c_{n-1}` (`0` divisions in the `z` loop).

3. **Plethystic slot logarithm / symmetric `q`-dilogarithm**
   (`QOU.MTower.ColourFidelity.one_sub_pow_mul_coeff_formalSlotLogTrunc`,
   `one_sub_p_pow_mul_coeff_formalSlotLogSum`, `formalSlotFSeries`):
   - `plethystic_slot_log_exact(p_num, p_den, x_num, x_den, n_max)`: exact `Fraction` evaluation
     via divide-and-conquer binary splitting over `(x p)^n / (n (1 - p^{2n}))`.
   - `slot_f_commring_mpf(x, q, q_inv, eps)`: evaluates `f(x) = h sum_{m>=0} ln(1 + x q^{-(2m+1)})`
     (`= -Li_2^q(-x)`) as `h ln E(x)`, `E(x) = sum_n x^n q^{-n^2} / (q^{-2}; q^{-2})_n` (Euler
     divided powers), one series for all `x > -q` and one `log1p`; matches the raw slot
     product to full working `mp.dps`.

4. **Garoufalidis-Gu-Marino `4_1` Wronskian series**
   (`QCalculus.GGMFigureEight.coefAR_succ`, `DR_eq_two`):
   - `ggm_wronskian_g0_exact(q_num, q_den, n_terms)` (binary-split exact `Fraction`) &
     `ggm_casoratian_coeffs_int(deg)` (exact `Z[[q]]` coefficients `[2, 0, ..., 0]`).

5. **Exact divided-power and dyadic-Todd integer recurrences** (merged from
   ``divided_powers``; `qou-ifwe`, `qou-a2ea`, `qou-vipn`):
   - `dyadic_todd_int_table(max_n)`: `d_n = 2^n (2^n - 1) B'_n` in pure `int`
     arithmetic, `d_0 = 0`, `d_{m+1} = [m == 0] + sum_{i=0}^m C(m+1, i) (-2)^{m-i} d_i`.
   - `bernoulli_prime_table`, `bernoulli_minus_table`: exact `Fraction` Bernoulli numbers
     from one final ratio per `n`.
   - `hurwitz_moments_from_cumulants(kappa)`: exact Hurwitz moments in `Z` by binomial
     convolution, with no `1/n!` denominators.
   - `todd_dp_eval_mp(t, order)`: `t / (1 - exp(-t)) = sum_n B'_n t^[n]` in mpmath with no
     small-`t` cancellation.

Zero `float64` (`probe-float64-guard.py` clean).
"""
from __future__ import annotations

import math
from fractions import Fraction
from typing import Sequence

from mpmath import mp, mpf

#: Divided-power q-exponential coefficient cache `c_n = p^n / (p; p)_n`, keyed by `(mp.prec, q_inv)`.
_QEXP_DIVIDED_POWER_CACHE: dict = {}

#: Euler divided-power ladder cache for `slot_f_commring_mpf`, keyed by `(mp.prec, q_inv)`.
_SLOT_QINT_INV_CACHE: dict = {}


def _binary_split_sum(terms: list[tuple[int, int]]) -> Fraction:
    """Sum a list of `(numerator, denominator)` integer pairs in `O(N log^2 N)` via binary splitting."""
    if not terms:
        return Fraction(0, 1)

    def combine(lo: int, hi: int) -> tuple[int, int]:
        if hi - lo == 1:
            return terms[lo]
        mid = (lo + hi) // 2
        n1, d1 = combine(lo, mid)
        n2, d2 = combine(mid, hi)
        return n1 * d2 + n2 * d1, d1 * d2

    num, den = combine(0, len(terms))
    return Fraction(num, den)


# ── 1. Homogeneous Chebyshev & Markov Colour-Weight Evaluators ──────────────


def qi_homog_pair(a_int: int, b_int: int, n: int) -> tuple[int, int]:
    """Return `(qiHomog(A, B, n), qiHomog(A, B, n + 1))` in `O(log n)` exact integer arithmetic.

    Uses 2x2 matrix binary exponentiation of `M = [[A, -B^2], [1, 0]]` over `Z`:
    `M^n * [1, 0]^T = [U_{n+1}, U_n]^T`.
    Lean: `QOU.MTower.MassStatesDownstream.qiHomog`.
    """
    if n < 0:
        raise ValueError(f"n must be >= 0, got {n}")
    if n == 0:
        return 0, 1
    b_sq = b_int * b_int
    # Identity matrix [[1, 0], [0, 1]]
    r00, r01, r10, r11 = 1, 0, 0, 1
    # Base matrix [[A, -B^2], [1, 0]]
    m00, m01, m10, m11 = a_int, -b_sq, 1, 0
    exp = n
    while exp > 0:
        if exp & 1:
            r00, r01, r10, r11 = (
                r00 * m00 + r01 * m10,
                r00 * m01 + r01 * m11,
                r10 * m00 + r11 * m10,
                r10 * m01 + r11 * m11,
            )
        exp >>= 1
        if exp > 0:
            m00, m01, m10, m11 = (
                m00 * m00 + m01 * m10,
                m00 * m01 + m01 * m11,
                m10 * m00 + m11 * m10,
                m10 * m01 + m11 * m11,
            )
    # [U_{n+1}, U_n]^T = R * [1, 0]^T = [r00, r10]^T
    return r10, r00


def colour_weight_partial_sum_exact(q_num: int, q_den: int, n_max: int) -> Fraction:
    """Exact `Fraction` value of `sum_{k=0..N-1} [k+1]_q / [2]_q^k` at `q = q_num / q_den`.

    Lean: `QOU.MTower.MassStatesDownstream.colour_weight_partial_sum_homog` &
    `qiHomog_colour_weight_cleared`:
      `sum_{k<N} qi(A/B, k+1) / (A/B)^k = (A^2 * (A^N - U_{N+1}) + A * B^2 * U_N) / (B^2 * A^N)`.
    """
    if n_max <= 0:
        return Fraction(0, 1)
    a_int = q_num * q_num + q_den * q_den
    b_int = q_num * q_den
    b_sq = b_int * b_int
    u_n, u_n1 = qi_homog_pair(a_int, b_int, n_max)
    a_pow_n = a_int ** n_max
    num = a_int * a_int * (a_pow_n - u_n1) + a_int * b_sq * u_n
    den = b_sq * a_pow_n
    return Fraction(num, den)


def qi_ladder_mpf(delta: mpf, n_max: int) -> list[mpf]:
    """Return `[qi(delta, 0), qi(delta, 1), ..., qi(delta, n_max)]` via `qi_add_two`."""
    if n_max <= 0:
        return [mpf(0)]
    out = [mpf(0), mpf(1)]
    for _ in range(2, n_max + 1):
        out.append(delta * out[-1] - out[-2])
    return out


def colour_weight_ladder_mpf(q: mpf, k_max: int) -> list[mpf]:
    """Return `[w_0, w_1, ..., w_{k_max}]` with `w_k = [k+1]_q / [2]_q^k` via Chebyshev recurrence."""
    delta = q + mpf(1) / q
    inv_delta = mpf(1) / delta
    qis = qi_ladder_mpf(delta, k_max + 1)
    weights: list[mpf] = []
    inv_pow = mpf(1)
    for k in range(k_max + 1):
        weights.append(qis[k + 1] * inv_pow)
        inv_pow *= inv_delta
    return weights


def colour_weight_tail_closed_mpf(q: mpf, k_cut: int) -> mpf:
    """Exact closed-form tail `sum_{k=k_cut+1}^inf [k+1]_q / [2]_q^k` for `q > 1`.

    Setting `N = k_cut + 1` in `QOU.MTower.MassStatesDownstream.colour_weight_tail_hasSum`:
      `sum_{j>=0} w_{j + N} = delta^2 * (qi(delta, N+1) / delta^N - qi(delta, N) / delta^{N+1})`.
    """
    n_idx = k_cut + 1
    delta = q + mpf(1) / q
    qis = qi_ladder_mpf(delta, n_idx + 1)
    delta_n = mp.power(delta, n_idx)
    return (delta * delta) * (qis[n_idx + 1] / delta_n - qis[n_idx] / (delta_n * delta))


# ── 2. Divided-Power q-Exponential Evaluator for Compact `phi_q` ────────────


def _qexp_divided_power_ladder(q_inv: mpf, upto: int) -> list[mpf]:
    """Return `[c_0, c_1, ..., c_{upto}]` where `(1 - q_inv^n) c_n = q_inv c_{n-1}`, `c_0 = 1`.

    Lean: `QOU.QCalculus.GaroufalidisWheelerPochhammerModule.qExp_divided_power_qdiff_trunc`.
    """
    key = (mp.prec, q_inv)
    st = _QEXP_DIVIDED_POWER_CACHE.get(key)
    if st is None:
        st = {"coeffs": [mpf(1)], "p_pow": mpf(1)}
        _QEXP_DIVIDED_POWER_CACHE[key] = st
    coeffs = st["coeffs"]
    while len(coeffs) <= upto:
        st["p_pow"] = st["p_pow"] * q_inv
        denom = mpf(1) - st["p_pow"]
        coeffs.append(coeffs[-1] * q_inv / denom)
    return coeffs


def phi_q_divided_power(
    z_val: mpf,
    q_inv: mpf,
    max_k: int = 4000,
    eps: mpf | None = None,
) -> mpf:
    """Evaluate `phi_q(z) = (q^{-1} z; q^{-1})_inf^{-1} = sum_{n>=0} c_n z^n` for `|z| < 1`.

    Uses the cached divided-power recurrence `c_n = (q^{-1} / (1 - q^{-n})) c_{n-1}` so each
    call performs only multiplications and additions in `z` (`0` divisions in the inner loop).
    """
    if eps is None:
        eps = mpf(10) ** (5 - mp.dps)
    total = mpf(1)
    z_pow = mpf(1)
    coeffs = _qexp_divided_power_ladder(q_inv, 64)
    for n in range(1, max_k + 1):
        if n >= len(coeffs):
            coeffs = _qexp_divided_power_ladder(q_inv, min(max_k, len(coeffs) * 2))
        z_pow = z_pow * z_val
        term = coeffs[n] * z_pow
        total = total + term
        if mp.fabs(term) < eps:
            return total
    raise RuntimeError(f"phi_q_divided_power did not converge within max_k={max_k} at z={mp.nstr(z_val, 8)}")


# ── 3. Plethystic Slot Logarithm & Fock-Goncharov `slotF` Evaluators ────────


def plethystic_slot_log_exact(
    p_num: int, p_den: int, x_num: int, x_den: int, n_max: int
) -> Fraction:
    """Exact `Fraction` evaluation of `sum_{n=1..N} (-1)^{n-1}/n * (x p)^n / (1 - p^{2n})`.

    Lean: `QOU.MTower.ColourFidelity.one_sub_p_pow_mul_coeff_formalSlotLogSum`.
    Uses integer power updates + binary splitting (`O(N log^2 N)` instead of quadratic `gcd`).
    """
    xp_num = x_num * p_num
    xp_den = x_den * p_den
    p2_num = p_num * p_num
    p2_den = p_den * p_den

    xp_pow_num = 1
    xp_pow_den = 1
    p2_pow_num = 1
    p2_pow_den = 1

    raw_terms: list[tuple[int, int]] = []
    sign = 1
    for n in range(1, n_max + 1):
        xp_pow_num *= xp_num
        xp_pow_den *= xp_den
        p2_pow_num *= p2_num
        p2_pow_den *= p2_den
        # (-1)^{n-1}/n * (xp_num^n / xp_den^n) * (p2_den^n / (p2_den^n - p2_num^n))
        # Simplify p_den^n out of xp_den^n = x_den^n * p_den^n against p2_den^n = p_den^{2n}:
        # leaves p_den^n in numerator and x_den^n in denominator!
        num = sign * xp_pow_num * (p_den ** n)
        den = n * (x_den ** n) * (p2_pow_den - p2_pow_num)
        raw_terms.append((num, den))
        sign = -sign
    return _binary_split_sum(raw_terms)


def _slot_euler_divided_power_ladder(q_inv: mpf, upto: int) -> list[mpf]:
    """Cached `[e_0, ..., e_upto]`, `e_n = p^{n^2} / (p^2; p^2)_n`, `p = q^{-1}`.

    These are the `q`-divided powers of the exclusion product
    `E(x) = prod_{m>=0} (1 + x p^{2m+1}) = sum_n e_n x^n` (Euler). Recurrence
    `(1 - p^{2n}) e_n = p^{2n-1} e_{n-1}`, `e_0 = 1`.
    Lean: `QOU.MTower.ColourFidelity.formalExclusionPexp_coeff_qdiff`.
    """
    key = (mp.prec, q_inv)
    st = _SLOT_QINT_INV_CACHE.get(key)
    if st is None:
        st = {"e": [mpf(1)], "p2n": mpf(1), "p2": q_inv * q_inv}
        _SLOT_QINT_INV_CACHE[key] = st
    e = st["e"]
    while len(e) <= upto:
        # p2n holds p^{2(n-1)} on entry
        num = q_inv * st["p2n"]          # p^{2n-1}
        st["p2n"] = st["p2n"] * st["p2"]  # p^{2n}
        e.append(e[-1] * num / (mpf(1) - st["p2n"]))
    return e


def slot_e_minus_one_mpf(x: mpf, q_inv: mpf, eps: mpf | None = None) -> mpf:
    """`E(x) - 1 = sum_{n>=1} x^n p^{n^2} / (p^2; p^2)_n`, `p = q^{-1}`.

    Entire in `x` for `0 < p < 1`; one series for every `x`, no crossover. The sum is
    returned without the leading `1` so `log1p` keeps full relative precision at small `x`.
    """
    if eps is None:
        eps = mpf(10) ** -(mp.dps + 5)
    total = mpf(0)
    x_pow = mpf(1)
    ax = mp.fabs(x)
    e = _slot_euler_divided_power_ladder(q_inv, 64)
    for n in range(1, 100_000):
        if n + 1 >= len(e):
            e = _slot_euler_divided_power_ladder(q_inv, len(e) * 2)
        x_pow = x_pow * x
        total = total + e[n] * x_pow
        if total != 0:
            tail = slot_e_tail_bound(e[n + 1], ax, q_inv, n)
            if tail is not None and tail < eps * mp.fabs(total):
                return total
    raise RuntimeError(f"slot divided-power series did not converge at x={mp.nstr(x, 8)}")


def slot_e_tail_bound(e_next: mpf, ax: mpf, q_inv: mpf, n_done: int) -> mpf | None:
    """Certified bound on `sum_{m>n} |e_m x^m|` after summing through `n = n_done`.

    The ratio `r_k = e_{k+1}/e_k = p^{2k+1}/(1 - p^{2k+2})` decreases in `k`, so with
    `rho = |x| r_{n+1}` the tail is at most `e_{n+1}|x|^{n+1}/(1 - rho)` when `rho < 1`
    (`None` otherwise). Lean: `QOU.Core.QPochhammerHornSplit.slot_tail_le`
    (and `slotRatio_succ_le`); horn sandwich of `e_n` in `slotCoeff_sandwich`.
    """
    k = n_done + 1
    rho = ax * q_inv ** (2 * k + 1) / (1 - q_inv ** (2 * k + 2))
    if rho >= 1:
        return None
    return e_next * ax ** k / (1 - rho)


def slot_f_commring_mpf(
    x: mpf,
    q: mpf,
    q_inv: mpf | None = None,
    eps: mpf | None = None,
) -> mpf:
    """Evaluate `slotF(q, x) = h * sum_{m>=0} ln(1 + x q^{-(2m+1)}) = -Li_2^q(-x)`.

    Divided powers throughout (owner ruling 2026-12-04): `f(x) = h ln E(x)` with
    `E(x) = sum_n x^n p^{n^2} / (p^2; p^2)_n`, `p = q^{-1}`, the Euler `q`-divided-power
    expansion of the exclusion product. One series for every `x > -q`, one `log` at the
    end; no `|x| = 1/q` crossover and no per-slot `log1p`.

    Lean: `QOU.MTower.ColourFidelity.formalExclusionPexp` (coefficients are the divided
    powers, `formalExclusionPexp_coeff_qdiff`) and `formalSlotLogSum_logDeriv`
    (`X d/dX` of the slot logarithm equals the logarithmic derivative of `Xi`, so the
    slot logarithm is `ln Xi`). Domain: `E(x) > 0` iff `x > -q` (zeros at `x = -q^{2m+1}`).
    """
    if q_inv is None:
        q_inv = mpf(1) / q
    if eps is None:
        eps = mpf(10) ** -(mp.dps + 5)
    if x == 0:
        return mpf(0)
    if x <= -q:
        raise ValueError("slot_f_commring_mpf: E(x) has zeros at x = -q^(2m+1); need x > -q")
    em1 = slot_e_minus_one_mpf(x, q_inv, eps)
    return (q - q_inv) * mp.log1p(em1)


# ── 4. Garoufalidis-Gu-Marino 4_1 Wronskian Formal-Series Evaluators ────────


def ggm_wronskian_g0_exact(q_num: int, q_den: int, n_terms: int) -> Fraction:
    """Exact `Fraction` evaluation of `sum_{n=0..N-1} a_n(q)` via `GGMFigureEight.coefAR_succ`.

    Uses backward Horner evaluation of `a_k = a_{k-1} * (-q_num^k * q_den^k) / (q_den^k - q_num^k)^2`
    so the common denominator `prod_{k=1..N-1} (q_den^k - q_num^k)^2` is accumulated once rather than
    multiplied redundantly across partial sums.
    """
    if n_terms <= 0:
        return Fraction(0, 1)
    if n_terms == 1:
        return Fraction(1, 1)
    num_pows: list[int] = []
    den_pows: list[int] = []
    qp_n = 1
    qp_d = 1
    for _ in range(1, n_terms):
        qp_n *= q_num
        qp_d *= q_den
        num_pows.append(qp_n * qp_d)
        diff = qp_d - qp_n
        den_pows.append(diff * diff)
    acc_num = 1
    acc_den = 1
    for idx in range(len(num_pows) - 1, -1, -1):
        d_sq = den_pows[idx]
        new_den = acc_den * d_sq
        acc_num = new_den - num_pows[idx] * acc_num
        acc_den = new_den
    return Fraction(acc_num, acc_den)


def ggm_casoratian_coeffs_int(deg: int) -> list[int]:
    """Exact `Z[[q]]` coefficients `[q^0 .. q^{deg-1}]` of Casoratian `D_0(q) = 2` (`DR_eq_two`)."""

    def mul_trunc(a: list[int], b: list[int]) -> list[int]:
        out = [0] * deg
        for i, ai in enumerate(a):
            if ai == 0:
                continue
            for j in range(deg - i):
                out[i + j] += ai * b[j]
        return out

    def inv_one_sub_pow(step: int) -> list[int]:
        return [1 if (k % step == 0) else 0 for k in range(deg)]

    e1 = [0] * deg
    e1[0] = 1
    for j in range(1, deg):
        inv_j = inv_one_sub_pow(j)
        for m in range(j, deg):
            e1[m] -= 4 * inv_j[m - j]

    def build_g0_g1(m_idx: int) -> tuple[list[int], list[int]]:
        g0 = [0] * deg
        g1 = [0] * deg
        inv_poch = [0] * deg
        inv_poch[0] = 1
        harm = [0] * deg
        n = 0
        while True:
            expo = n * (n + 1) // 2 + m_idx * n
            if expo >= deg:
                break
            inv_sq = mul_trunc(inv_poch, inv_poch)
            sign = -1 if (n % 2 == 1) else 1
            t0 = [0] * deg
            for k in range(deg - expo):
                t0[expo + k] = sign * inv_sq[k]
            for k in range(deg):
                g0[k] += t0[k]
            factor = [e1[k] + 2 * harm[k] for k in range(deg)]
            factor[0] += 2 * m_idx
            prod = mul_trunc(t0, factor)
            for k in range(deg):
                g1[k] += prod[k]
            step = n + 1
            if step < deg:
                inv_step = inv_one_sub_pow(step)
                inv_poch = mul_trunc(inv_poch, inv_step)
                one_plus = [0] * deg
                one_plus[0] = 1
                one_plus[step] = 1
                h_term = mul_trunc(one_plus, inv_step)
                for k in range(deg):
                    harm[k] += h_term[k]
            n += 1
        return g0, g1

    g0_0, g1_0 = build_g0_g1(0)
    g0_1, g1_1 = build_g0_g1(1)
    lhs = mul_trunc(g0_0, g1_1)
    rhs = mul_trunc(g1_0, g0_1)
    return [lhs[k] - rhs[k] for k in range(deg)]


# ── 5. Formal Borel Divided-Power Basis Evaluators (DP-6, qou-yn6b) ─────────


def hurwitz_mul_int(f_coeffs: list[int], g_coeffs: list[int], max_deg: int | None = None) -> list[int]:
    """Exact integer binomial Borel/Hurwitz convolution `(f * g)_n = sum_{i=0}^n C(n,i) f_i g_{n-i}`.

    Computes the Cauchy product in `HurwitzSeries Z` (`formalBorel Z (borelConv f g)`) with
    zero factorial divisions (`Lean: MathlibExt.FormalBorelDividedPower.formalBorel_borelConv`).
    """
    if not f_coeffs or not g_coeffs:
        return []
    limit = (len(f_coeffs) + len(g_coeffs) - 1) if max_deg is None else max_deg
    if limit <= 0:
        return []
    out = [0] * limit
    row = [1]
    for n in range(limit):
        if n > 0:
            row = [1] + [row[k - 1] + row[k] for k in range(1, n)] + [1]
        acc = 0
        i_lo = max(0, n - (len(g_coeffs) - 1))
        i_hi = min(n, len(f_coeffs) - 1)
        for i in range(i_lo, i_hi + 1):
            acc += row[i] * f_coeffs[i] * g_coeffs[n - i]
        out[n] = acc
    return out


def to_hurwitz_int(monomial_coeffs: list[int]) -> list[int]:
    """Map `[c_0, c_1, ..., c_{N-1}]` in `Z[[zeta]]` to `[n! * c_n]` in `HurwitzSeries Z`.

    Lean: `MathlibExt.FormalBorelDividedPower.toHurwitz_geomSeries_eq_formalBorel_factorial`.
    """
    out: list[int] = []
    fact = 1
    for n, c in enumerate(monomial_coeffs):
        if n > 1:
            fact *= n
        out.append(fact * c)
    return out


def to_hurwitz2_int(monomial_coeffs: list[int]) -> list[int]:
    """Iterated double-Borel basis map `[c_m] -> [(m!)^2 * c_m]` over `Z`.

    Maps `[(-1)^m]` onto the figure-eight leading Vassiliev-Ohtsuki Gevrey-2 jet `(-1)^m (m!)^2`
    (`Lean: MathlibExt.FormalBorelDividedPower.toHurwitz2_altGeom_eq_ohtsuki_jet`).
    """
    out: list[int] = []
    fact = 1
    for m, c in enumerate(monomial_coeffs):
        if m > 1:
            fact *= m
        out.append((fact * fact) * c)
    return out


def q_fact_poly_int(q_int: int, n_max: int) -> list[int]:
    """Exact integer table `[[0]_q!, [1]_q!, ..., [n_max]_q!]` for `[k]_q = sum_{j<k} q^j`.

    At `q_int == 1`, recovers `[k!]` (`Lean: MathlibExt.FormalBorelDividedPower.qFactPoly_one`).
    """
    if n_max < 0:
        return []
    out = [1]
    q_int_k = 0
    q_pow = 1
    acc = 1
    for _k in range(1, n_max + 1):
        q_int_k += q_pow
        q_pow *= q_int
        acc *= q_int_k
        out.append(acc)
    return out


# ── 5. Exact divided-power and dyadic-Todd integer recurrences ──────────
# Merged from `divided_powers.py` (#11252, PR 4b); code unchanged. Lean:
# `MathlibExt/RingTheory/DividedPowers/ExpLog.lean` (`moment_cumulant_ode`,
# `todd_mul_oneSubExpNeg`), `QOU/LiftingDescent/GmFormalExp.lean` (`gmExpDP`),
# `QOU/Nuclear/ToddDilogExpansion.lean` (`dyadicToddInt`,
# `bernoulli'_eq_dyadicToddInt_div`).

def dyadic_todd_int_table(max_n: int) -> list[int]:
    """Compute `d_n = 2^n (2^n - 1) B'_n` (`0 <= n <= max_n`) via Lean's pure-`Z` `dyadicToddInt`."""
    if max_n < 0:
        return []
    d = [0] * (max_n + 1)
    for m in range(max_n):
        acc = 1 if m == 0 else 0
        for i in range(m + 1):
            di = d[i]
            if di != 0:
                acc += math.comb(m + 1, i) * ((-2) ** (m - i)) * di
        d[m + 1] = acc
    return d


def bernoulli_prime_table(max_n: int) -> list[Fraction]:
    """Exact `B'_0 .. B'_{max_n}` (`B'_1 = +1/2`) from `dyadic_todd_int_table` (`1` division per `n`)."""
    if max_n < 0:
        return []
    d = dyadic_todd_int_table(max_n)
    out = [Fraction(1, 1)]
    for n in range(1, max_n + 1):
        dn = d[n]
        if dn == 0:
            out.append(Fraction(0, 1))
        else:
            p2 = 1 << n
            out.append(Fraction(dn, p2 * (p2 - 1)))
    return out


def bernoulli_minus_table(max_n: int) -> list[Fraction]:
    """Exact classical `B_0 .. B_{max_n}` (`B_1 = -1/2`, `B_n = (-1)^n B'_n`)."""
    bp = bernoulli_prime_table(max_n)
    if len(bp) >= 2:
        bp[1] = -bp[1]
    return bp


def hurwitz_moments_from_cumulants(kappa: Sequence[int]) -> list[int]:
    """Exact integer Hurwitz moment-cumulant recursion (`moment_cumulant_ode`, `mu_0 = 1`).

    Given divided-power cumulants `[kappa_0, kappa_1, ..., kappa_N]` (`kappa_0 = 0`), returns
    `[mu_0, mu_1, ..., mu_N]` solving `mu_{n+1} = sum_{i=0}^n C(n, i) kappa_{i+1} mu_{n-i}` in `Z`.
    """
    if not kappa:
        return []
    n_max = len(kappa) - 1
    mu = [0] * (n_max + 1)
    mu[0] = 1
    for n in range(n_max):
        mu[n + 1] = sum(
            math.comb(n, i) * kappa[i + 1] * mu[n - i] for i in range(n + 1)
        )
    return mu


def todd_dp_eval_mp(t: "mp.mpf", order: int = 36) -> "mp.mpf":
    """Evaluate `Todd(t) = t / (1 - exp(-t))` via divided-power basis `gamma_n(t) = t^n / n!`."""
    bp = bernoulli_prime_table(order)
    total = mp.mpf(0)
    gamma_n = mp.mpf(1)  # gamma_0(t) = 1
    for n in range(order + 1):
        if bp[n].numerator != 0:
            coeff = mp.mpf(bp[n].numerator) / mp.mpf(bp[n].denominator)
            total += coeff * gamma_n
        gamma_n = (gamma_n * t) / mp.mpf(n + 1)  # gamma_{n+1}(t) = (t / (n+1)) * gamma_n(t)
    return total


# The public API of this module: what `from qou_substrate.divided_power import *`
# exports and what the API pages document. Names that start with an
# underscore are private. tests/test_public_api.py checks this list.
__all__ = [
    "qi_homog_pair",
    "colour_weight_partial_sum_exact",
    "qi_ladder_mpf",
    "colour_weight_ladder_mpf",
    "colour_weight_tail_closed_mpf",
    "phi_q_divided_power",
    "plethystic_slot_log_exact",
    "slot_f_commring_mpf",
    "ggm_wronskian_g0_exact",
    "ggm_casoratian_coeffs_int",
    "hurwitz_mul_int",
    "to_hurwitz_int",
    "to_hurwitz2_int",
    "q_fact_poly_int",
    "dyadic_todd_int_table",
    "bernoulli_prime_table",
    "bernoulli_minus_table",
    "hurwitz_moments_from_cumulants",
    "todd_dp_eval_mp",
]
