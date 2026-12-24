# Preregistration: the 5₂ offset zero by analytic enclosures (bean qou-sdx1)

Committed before the probe `computations/probes/saddle_offset_enclosure_probe.py` runs.

## Object

o(q) = c⁺(q) − c⁻(q), with c⁺ = S⁺[0][1] and c⁻ = S⁻[0][2] the entries of the 5₂ Stokes
sandwiches S⁺ = ½·L⁺·W₋₁(q⁻¹)·J₂⁻·W₋₁(q)ᵀ·R⁺ and S⁻ = ½·L⁻·W₋₁(q)·J₂⁻·W₋₁(q⁻¹)ᵀ·R⁻
(GGM arXiv 2012.00062 eqs 89–95; corpus `qbeta_g3_5two_stokes_sandwich.py`), with the
towers H^±_{k,m} evaluated as convergent sums at real q (not as truncated q-series):
q-Pochhammer (q;q)ₙ, E_l⁽ⁿ⁾(q) = Σ_{s≥1} s^{l−1} q^{s(n+1)}/(1 − q^s), c-slots
c⁺ = 1/6 − 4Ê₂, c⁻ = 1/12 − 2Ê₂, Ê₂ = E₂⁽⁰⁾.

## Locked expectations

* E1: at cutLo = 893108/10⁷, o > 0; at cutHi = 893109/10⁷, o < 0 (the order-18 polynomial
  signs of `SaddleOffsetZeroCut`), with |o − o₁₈| < 10⁻¹² at both points.
* E2: truncating every sum over n at n ≤ 4 and every sum over s at s ≤ 14 changes o by less
  than 10⁻¹⁰ at both points (so a Lean enclosure needs only these finitely many terms plus
  geometric tail bounds).
* E3: the analytic value agrees with the integer q-series truncated at order 55 to 10⁻²⁰.

Precision: mpmath at 100 digits. No fit, no measured input; q is a rational point of the cut.
A miss on any expectation is reported as such and changes the Lean plan, not the claim.
