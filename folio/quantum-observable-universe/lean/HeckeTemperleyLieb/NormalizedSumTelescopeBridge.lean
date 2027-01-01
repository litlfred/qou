import HeckeTemperleyLieb.QPartitionCombinatorics

/-!
# QOU.MathlibExt.NormalizedSumTelescopeBridge — bricks for closing `normalizedSum n q = 1`

The general-`n` fake-degree residual `normalizedSum n q = 1` closes via the corpus general-X
telescope `MacdonaldTelescopeGeneralX.telescope_generalX` at `X = 0`, through the per-λ **convention
bridge** `q^{−κ_λ}/hookProd_q(λ) = jonesMarkovCoeff(q², 0, λ)` (route verified exact `n≤5` in
`computations/qbeta/fake_degree_via_telescope_probe.py`; audit
`docs/audits/2026-08-29-normalizedsum-closes-via-telescope.md`).

This file lands the **per-cell algebraic brick** the convention bridge turns on: the Macdonald
denominator factor `1 − q^{2h}` (i.e. `1 − Q^{h}` at `Q = q²`, the per-cell denominator of
`schurElement`) in terms of the balanced hook bracket `[h]_q = qBracket q h` (the per-cell factor of
`hookProd_q`). This is the exact term-by-term relation that, multiplied over the cells of `λ` and
combined with the `Q^{n(λ)}`, `wenzlNormalisation` and the n-statistic identity
`κ_λ = Σ_x h_x − |λ| − 2 n(λ)`, yields the convention bridge.

Base ring: generic `[Field R]` with `q ≠ 0`, `q − q⁻¹ ≠ 0` (§7c — purely algebraic).

-- Ref: computations/qbeta/fake_degree_via_telescope_probe.py (closure route, exact n≤5)
-- Ref: content/.../QOU/MathlibExt/MacdonaldTelescopeGeneralX.lean (telescope_generalX, all X)
-/

namespace QOU.MathlibExt.NormalizedSumTelescopeBridge

open QOU.MathlibExt.QPartitionCombinatorics

variable {R : Type*} [CommRing R]

/-- **Per-cell denominator bridge** over any commutative ring `R`.
The Macdonald per-cell denominator factor `1 − q^{2h}` equals `−q^{h}·(q − q⁻¹)·[h]_q`
whenever `q` and `q − q⁻¹` are units. -/
theorem one_sub_qsq_pow_eq (q : R) (hq0 : IsUnit q) (hden : IsUnit (q - Ring.inverse q)) (h : ℕ) :
    (1 : R) - q ^ (2 * h) = -(q ^ h) * (q - Ring.inverse q) * qBracket q h := by
  have ha : q ^ h * Ring.inverse q ^ h = 1 := by
    rw [← mul_pow, Ring.mul_inverse_cancel _ hq0, one_pow]
  have hb : qBracket q h * (q - Ring.inverse q) = q ^ h - Ring.inverse q ^ h := by
    rw [qBracket_eq_inverse, mul_assoc, Ring.inverse_mul_cancel _ hden, mul_one]
  have hcomm : -(q ^ h) * (q - Ring.inverse q) * qBracket q h
      = -(q ^ h) * (qBracket q h * (q - Ring.inverse q)) := by ring
  rw [hcomm, hb, mul_comm 2 h, pow_mul]
  linear_combination -ha
