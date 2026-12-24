"""Certified q-Hankel (Hahn–Exton) Coulomb shape factor — a closed-form cut.

Milestone qou-sdx0 (owner, 2026-12-04: "strangle on non-exact ... all compute").

The q-Hankel shell density puts weight ``w_k = p^{2k} J_ν(p^k; p²)²`` on the
shell of radius ``r_k = p^k`` (k ∈ Z, p = 1/step < 1), where ``J_ν(·; Q)`` is the
Hahn–Exton q-Bessel function.  The shape factor is

    f = E · r_rms,   E = Σ_k (w_k/r_k)(w_k/2 + Σ_{j>k} w_j),   r_rms² = Σ_k w_k r_k²,

with the weights normalised to total 1.  Two exact identities remove every
truncation except one sum with a proved remainder:

* ``Σ_k w_k = 1`` — the Koornwinder–Swarttouw q-Hankel orthogonality
  (Trans. AMS 333 (1992) 445–461), ``Σ_k p^{2k} J_ν(p^{k+n}) J_ν(p^{k+m}) = p^{-2n} δ_{nm}``
  (ν > −1).  The weights need no normalisation, and the far-left tail of any
  non-negative sum of the w_k is bounded by 1 minus its computed part.
* ``Σ_k w_k r_k² = 1 + p^{2ν}`` exactly.  From the series one gets the
  three-term q-difference equation on the lattice
  ``x_m² J_m = (1 + p^{2ν}) J_m − p^ν (J_{m−1} + J_{m+1})``  (x_m = p^m), and the
  shifted orthogonality kills the two cross terms.  So ``r_rms = √(1 + p^{2ν})``.

``E`` is summed on a finite window with Arb balls; the right tail (small
radii) is bounded with the series majorant ``|J_ν(x)| ≤ x^ν·P/(1 − ρ)``, the
left tail (large radii) by ``1 − Σ_window w_k`` (non-negativity + the first
identity).  Every bound is a proof, so the result is a ball that contains f.

The historical evaluations summed k ∈ [−70, 70) and normalised by the
computed total: that window misses p^{2k(1+ν)} mass at k ≥ 70, a relative
error 1.3e-8 at q₀ (measured 2026-12-04).
"""

from __future__ import annotations

import math
from fractions import Fraction
from functools import lru_cache

from flint import arb, ctx, fmpq

_DEBUG = False


def _qp_inf(a: arb, Q: arb, floor: arb) -> arb:
    """(a; Q)_∞ for 0 < a, Q < 1 as a certified ball.  Multiplies factors until
    the remaining sum S = a Q^N/(1 − Q) ≤ min(1/2, floor), then multiplies by
    the ball [1 − S, 1] (Π(1 − y_k) ≥ 1 − Σ y_k for y_k ∈ [0, 1])."""
    prod, y = arb(1), a
    while True:
        S = y / (1 - Q)
        if bool(S < floor) and bool(S < arb(1) / 2):
            return prod * (arb(1) - S).union(arb(1))
        prod *= 1 - y
        y *= Q


def _hahn_exton_F(x: arb, a: arb, Q: arb, floor: arb) -> arb:
    """F(x) = Σ_j (−1)^j Q^{j(j+1)/2} x^{2j} / ((a;Q)_j (Q;Q)_j), certified.

    The term ratio r_j = −Q^{j+1}x²/((1 − aQ^j)(1 − Q^{j+1})) decreases in |·|
    with j; once |r_j| ≤ 1/2 the tail is at most 2|t_{j+1}|."""
    s, t, j = arb(0), arb(1), 0
    x2 = x * x
    while True:
        s += t
        r = -(Q ** (j + 1)) * x2 / ((1 - a * Q**j) * (1 - Q ** (j + 1)))
        t_next = t * r
        if bool(abs(r) <= arb(1) / 2) and bool(abs(t_next) < floor):
            bound = 2 * abs(t_next)
            return s + arb(0).union(bound).union(-bound)
        t, j = t_next, j + 1


def qhankel_shape_factor_ball(nu: Fraction, step: Fraction, prec: int) -> arb:
    """Certified f for the Hahn–Exton density with index ν and lattice p = 1/step."""
    return mixed_shape_factor_ball(((Fraction(1), nu),), step, prec)


def mixed_shape_factor_ball(components, step: Fraction, prec: int) -> arb:
    """Certified f for the mixed density w_k = Σ_i c_i·p^{2k} J_{ν_i}(p^k; p²)²
    (``components`` = ((c_i, ν_i), ...), c_i ≥ 0 rationals summing to 1).
    Each component has total mass 1 and second moment 1 + p^{2ν_i} exactly, so
    the mixture has mass 1 and r_rms² = Σ c_i (1 + p^{2ν_i})."""
    if not step > 1:
        raise ValueError("need step > 1")
    comps = [(Fraction(c), Fraction(n)) for c, n in components if c]
    if sum(c for c, _ in comps) != 1 or any(c < 0 or n <= -1 for c, n in comps):
        raise ValueError("components: c_i ≥ 0 summing to 1, ν_i > −1")
    ln_step = math.log(float(step))
    nu_min = min(float(n) for _, n in comps)
    with ctx.workprec(prec + 64):
        p = 1 / arb(fmpq(step.numerator, step.denominator))
        Q = p * p
        consts: dict = {}

        def J(k: int, nu: Fraction) -> arb:
            # cancellation in F at large x = p^k (k < 0) costs ~k²·log2(step) bits
            # plus the depth of the target itself (w_k is tiny out there); the
            # inputs p, Q, a, P are rebuilt from the exact step at that precision.
            extra = int(k * k * ln_step / math.log(2)) + prec + 128 if k < 0 else 64
            wp = prec + extra
            wp = -(-wp // 512) * 512   # bucket, so the constants are rebuilt rarely
            nu_q = fmpq(nu.numerator, nu.denominator)
            with ctx.workprec(wp):
                key = (wp, nu)
                if key not in consts:
                    pp = 1 / arb(fmpq(step.numerator, step.denominator))
                    QQ = pp * pp
                    aa = QQ ** (arb(nu_q) + 1)
                    fl = arb(2) ** (-(wp - 24))
                    consts[key] = (pp, QQ, aa, _qp_inf(aa, QQ, fl) / _qp_inf(QQ, QQ, fl), fl)
                pp, QQ, aa, PP, fl = consts[key]
                x = pp**k
                return x ** arb(nu_q) * PP * _hahn_exton_F(x, aa, QQ, fl)

        def w(k: int) -> arb:
            acc = arb(0)
            for c, nu in comps:
                jk = J(k, nu)
                acc += arb(fmpq(c.numerator, c.denominator)) * p ** (2 * k) * jk * jk
            return acc

        # Right tail (k > k_hi, x = p^k ≤ 1): per component w ≤ B·g^k with
        # g = p^{2(1+ν)}, B = (P/(1 − ρ0))², ρ0 = Q·p^{2k0}/((1 − a)(1 − Q)) ≥ every
        # series ratio |r_j| for k ≥ k0 (ratios decrease in j and in x).
        k_hi = int((prec + 40) * math.log(2) / (2 * (1 + nu_min) * ln_step)) + 2
        RT = arb(0)
        ER_rate = arb(0)
        for c, nu in comps:
            nu_q = fmpq(nu.numerator, nu.denominator)
            a = Q ** (arb(nu_q) + 1)
            fl = arb(2) ** (-(prec + 40))
            P = _qp_inf(a, Q, fl) / _qp_inf(Q, Q, fl)
            k0 = 0
            while not bool(Q * p ** (2 * k0) / ((1 - a) * (1 - Q)) < arb(1) / 2):
                k0 += 1
            k_hi = max(k_hi, k0)
            rho0 = Q * p ** (2 * k0) / ((1 - a) * (1 - Q))
            B = (P / (1 - rho0)) ** 2
            g = p ** (2 * (1 + arb(nu_q)))
            gE = p ** (1 + 2 * arb(nu_q))
            cq = arb(fmpq(c.numerator, c.denominator))
            RT += cq * B * g ** (k_hi + 1) / (1 - g)              # Σ_{k>k_hi} w_k
            ER_rate += cq * B * gE ** (k_hi + 1) / (1 - gE)       # Σ_{k>k_hi} w_k/r_k
        ER = RT * ER_rate                                         # (w/2 + inner) ≤ RT there

        # Sum from small radii (large k) outwards.
        inner = arb(0).union(RT)
        E = arb(0).union(ER)
        tot = arb(0)
        k = k_hi
        tiny = arb(2) ** (-(prec + 60))
        small_run = 0
        while True:
            wk = w(k)
            if _DEBUG:
                print(k, wk.mid().str(5), wk.rad().str(3), flush=True)
            rk = p**k
            E += (wk / rk) * (wk / 2 + inner)
            inner += wk
            tot += wk
            small_run = small_run + 1 if (k < 0 and bool(wk < tiny)) else 0
            if small_run >= 3:
                break
            if k < -4000:
                raise ArithmeticError("left tail did not become negligible")
            k -= 1
        # Left tail (k below the window, so r_k = p^k > 1): its mass is at most
        # 1 − Σ_window w (total mass 1, w ≥ 0), and each of its terms has
        # (w/r)(w/2 + inner) ≤ w·1, so it adds a number in [0, 1 − Σ_window w].
        L = arb(1) - tot
        L_up = L.upper() if bool(L.upper() > 0) else arb(0)
        E += arb(0).union(arb(L_up))
        rms2 = arb(0)
        for c, nu in comps:
            rms2 += arb(fmpq(c.numerator, c.denominator)) * (1 + p ** (2 * arb(fmpq(nu.numerator, nu.denominator))))
        return E * rms2.sqrt()


@lru_cache(maxsize=None)
def mixed_shape_factor_cached(components: tuple, step: Fraction, dps: int):
    """mpf of the certified mixed-density f at ``dps`` digits (cached)."""
    from qou_substrate.exact import _certified, ball_to_mpf

    return ball_to_mpf(_certified(lambda: mixed_shape_factor_ball(components, step, ctx.prec), dps), dps)


@lru_cache(maxsize=None)
def qhankel_shape_factor_cached(nu: Fraction, step: Fraction, dps: int):
    """mpf of the certified f at ``dps`` digits (cached)."""
    from qou_substrate.exact import _certified, ball_to_mpf

    return ball_to_mpf(_certified(lambda: qhankel_shape_factor_ball(nu, step, ctx.prec), dps), dps)
