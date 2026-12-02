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
     (`= -Li_2^q(-x)`) via the `[n]_q` ladder for `|x| < 1/q` (`0` `mp.log1p` calls), matching
     the raw slot product to full working `mp.dps`.

4. **Garoufalidis-Gu-Marino `4_1` Wronskian series**
   (`QCalculus.GGMFigureEight.coefAR_succ`, `DR_eq_two`):
   - `ggm_wronskian_g0_exact(q_num, q_den, n_terms)` (binary-split exact `Fraction`) &
     `ggm_casoratian_coeffs_int(deg)` (exact `Z[[q]]` coefficients `[2, 0, ..., 0]`).

Zero `float64` (`probe-float64-guard.py` clean).
"""
from __future__ import annotations

from fractions import Fraction
from mpmath import mp, mpf

#: Divided-power q-exponential coefficient cache `c_n = p^n / (p; p)_n`, keyed by `(mp.prec, q_inv)`.
_QEXP_DIVIDED_POWER_CACHE: dict = {}

#: Symmetric `[n]_q` ladder cache for `slot_f_commring_mpf`, keyed by `(mp.prec, q)`.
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


def _slot_qint_inv_ladder(q: mpf, q_inv: mpf, upto: int) -> list[mpf]:
    """Cached `[0, 1/(1*[1]_q), 1/(2*[2]_q), ..., 1/(upto*[upto]_q)]` ladder."""
    key = (mp.prec, q)
    st = _SLOT_QINT_INV_CACHE.get(key)
    if st is None:
        st = {"inv_nq": [mpf(0)], "qp": mpf(1), "qip": mpf(1), "h": q - q_inv}
        _SLOT_QINT_INV_CACHE[key] = st
    inv_nq = st["inv_nq"]
    while len(inv_nq) <= upto:
        n = len(inv_nq)
        st["qp"] = st["qp"] * q
        st["qip"] = st["qip"] * q_inv
        qn = mpf(1) if n == 1 else (st["qp"] - st["qip"]) / st["h"]
        inv_nq.append(mpf(1) / (mpf(n) * qn))
    return inv_nq


def slot_f_commring_mpf(
    x: mpf,
    q: mpf,
    q_inv: mpf | None = None,
    eps: mpf | None = None,
) -> mpf:
    """Evaluate `slotF(q, x) = h * sum_{m>=0} ln(1 + x q^{-(2m+1)}) = -Li_2^q(-x)`.

    Lean: `QOU.MTower.ColourFidelity.formalSlotFSeries` &
    `one_sub_p_pow_mul_coeff_formalSlotLogSum`.
    For `0 <= |x| < 1/q`, sums `sum_{n>=1} (-1)^{n-1} x^n / (n [n]_q)` using the cached
    reciprocal `[n]_q` ladder (`0` `mp.log1p` calls!). For `|x| >= 1/q` (e.g. `x = 1`),
    switches at the derived `|x| = 1/q` crossover to the geometric `q^{-2}` slot product.
    """
    if q_inv is None:
        q_inv = mpf(1) / q
    if eps is None:
        eps = mpf(10) ** -(mp.dps + 5)
    if x == 0:
        return mpf(0)
    if mp.fabs(x) < q_inv:
        total = mpf(0)
        neg_x = -x
        z_pow = mpf(1)
        inv_nq = _slot_qint_inv_ladder(q, q_inv, 64)
        for n in range(1, 50_000):
            if n >= len(inv_nq):
                inv_nq = _slot_qint_inv_ladder(q, q_inv, len(inv_nq) * 2)
            z_pow = z_pow * neg_x  # (-x)^n
            term = -z_pow * inv_nq[n]  # (-1)^{n-1} x^n / (n [n]_q)
            total = total + term
            if mp.fabs(term) < eps:
                return total
    # Crossover `|x| >= 1/q`: geometric `q^{-2}` slot continuation
    h = q - q_inv
    tot = mpf(0)
    step = q_inv * q_inv
    t = x * q_inv
    for _ in range(100_000):
        term = mp.log1p(t)
        tot = tot + term
        if mp.fabs(term) < eps:
            break
        t = t * step
    return h * tot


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


# ── 6. Divided-Power Series Composition & Bessel Evaluators (DP-1, DP-7, DP-8) ──


def exp_series_dp_coeffs(
    kappa_dp: list[int | Fraction], n_max: int | None = None
) -> list[int | Fraction]:
    """Return divided-power coefficients `[M_0, ..., M_N]` of `hurwitzExp(K)` for `K_0 = 0`.

    Computes `M_0 = 1`, `M_{n+1} = sum_{i=0}^n C(n, i) * K_{i+1} * M_{n-i}` with **zero divisions**
    whenever `kappa_dp` consists of integers (`Lean: MathlibExt.PowerSeriesDividedPowers.coeff_succ_hurwitzExp`).
    """
    if not kappa_dp:
        return [1]
    limit = (len(kappa_dp) - 1) if n_max is None else n_max
    if limit < 0:
        return []
    zero = 0 if all(isinstance(x, int) for x in kappa_dp) else Fraction(0, 1)
    one = 1 if isinstance(zero, int) else Fraction(1, 1)
    out: list[int | Fraction] = [one]
    row = [1]
    k_len = len(kappa_dp)
    for n in range(limit):
        if n > 0:
            row = [1] + [row[j - 1] + row[j] for j in range(1, n)] + [1]
        acc: int | Fraction = zero
        i_hi = min(n, k_len - 2)
        for i in range(i_hi + 1):
            ki = kappa_dp[i + 1]
            if ki != 0:
                acc = acc + row[i] * ki * out[n - i]
        out.append(acc)
    return out


def log1p_series_dp_coeffs(
    f_dp: list[int | Fraction], n_max: int | None = None
) -> list[int | Fraction]:
    """Return divided-power coefficients `[0, L_1, ..., L_N]` of `hurwitzPdLog(F)` (`log(1 + F)`, `F_0 = 0`).

    Solves `(1 + F) * dpDeriv(L) = dpDeriv(F)` via the exact division-free integer recurrence
    `L_{n+1} = F_{n+1} - sum_{i=0}^{n-1} C(n, i) * L_{i+1} * F_{n-i}`, satisfying
    `exp_series_dp_coeffs(log1p_series_dp_coeffs(F)) == 1 + F` and
    `log1p_series_dp_coeffs(exp_series_dp_coeffs(K) - 1) == K` over `Z`
    (`Lean: MathlibExt.PowerSeriesDividedPowers.hurwitzExp_hurwitzPdLog`,
    `hurwitzPdLog_hurwitzExp_sub_one`).
    """
    if not f_dp:
        return [0]
    limit = (len(f_dp) - 1) if n_max is None else n_max
    if limit < 0:
        return []
    zero = 0 if all(isinstance(x, int) for x in f_dp) else Fraction(0, 1)
    out: list[int | Fraction] = [zero]
    row = [1]
    f_len = len(f_dp)
    for n in range(limit):
        if n > 0:
            row = [1] + [row[j - 1] + row[j] for j in range(1, n)] + [1]
        fn1 = f_dp[n + 1] if (n + 1) < f_len else zero
        sub_acc: int | Fraction = zero
        for i in range(n):
            fj = n - i
            if fj < f_len:
                li = out[i + 1]
                ff = f_dp[fj]
                if li != 0 and ff != 0:
                    sub_acc = sub_acc + row[i] * li * ff
        out.append(fn1 - sub_acc)
    return out


def bessel_siegel_jet_exact(nu: int, z_num: int, z_den: int, n_terms: int) -> Fraction:
    """Exact `Fraction` value of `E_nu(z) = sum_{k=0..n_terms-1} (-1)^k z^k / (k! (nu + k)!)` at `z = z_num / z_den`.

    Uses backward Horner evaluation of the cleared `[CommRing A]` Bessel ratio
    `(k + 1)(nu + 1 + k) t_{k+1} = -z t_k` (`Lean: QBesselAndQJacobiPerturbationJets.bessel_siegel_dp_ode`),
    performing only one final `Fraction` reduction.
    """
    if nu < 0:
        raise ValueError(f"nu must be >= 0, got {nu}")
    if n_terms <= 0:
        return Fraction(0, 1)
    nu_fact = 1
    for j in range(2, nu + 1):
        nu_fact *= j
    acc_num = 1
    acc_den = 1
    for k in range(n_terms - 2, -1, -1):
        step_den = (k + 1) * (nu + 1 + k) * z_den
        new_den = acc_den * step_den
        acc_num = new_den - z_num * acc_num
        acc_den = new_den
    return Fraction(acc_num, nu_fact * acc_den)


def bessel_dp_eval_mp(
    nu: int,
    x_val: mpf,
    max_k: int = 2000,
    eps: mpf | None = None,
) -> mpf:
    """Evaluate `J_nu(x) = (x / 2)^nu * sum_{k>=0} (-1)^k (x^2 / 4)^k / (k! (nu + k)!)` in arbitrary-precision `mpf`.

    Uses the homogeneous divided-power step `(k + 1)(nu + 1 + k) t_{k+1} = -(x^2 / 4) t_k`
    (`Lean: QOU.Core.QBesselAndQJacobiPerturbationJets.bessel_siegel_dp_ode`) with zero per-term
    factorial or Gamma evaluations (`0` `float64`).
    """
    if nu < 0:
        raise ValueError(f"nu must be >= 0, got {nu}")
    if eps is None:
        eps = mpf(10) ** -(mp.dps + 5)
    half_x = x_val / mpf(2)
    if half_x == 0:
        return mpf(1) if nu == 0 else mpf(0)
    neg_z = -(half_x * half_x)
    nu_fact = 1
    for j in range(2, nu + 1):
        nu_fact *= j
    pref = mp.power(half_x, nu) / mpf(nu_fact)
    term = mpf(1)
    total = mpf(1)
    for k in range(max_k):
        term = (term * neg_z) / mpf((k + 1) * (nu + 1 + k))
        total = total + term
        if mp.fabs(term) < eps:
            return pref * total
    raise RuntimeError(
        f"bessel_dp_eval_mp did not converge within max_k={max_k} at nu={nu}, x={mp.nstr(x_val, 8)}"
    )


def chen_dp_segment_sig_int(t_dpow: list[int], x_vec: list[int], word: list[int]) -> int:
    """Evaluate `[CommRing R]` divided-power Chen signature `gamma_{|w|}(t) * wordProd(x, w)`.

    `Lean: QOU.Torsion.ChenMultiplicativeIntegralBridge.dpSegmentSig` &
    `isShuffleGroupLike_dpSegmentSig`.
    """
    prod = 1
    for letter in word:
        prod *= x_vec[letter]
    return t_dpow[len(word)] * prod


