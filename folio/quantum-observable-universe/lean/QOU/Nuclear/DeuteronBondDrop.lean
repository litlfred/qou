import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The deuteron log-drop on the ruled bond `V³` is fourth order in `h`

Write `h = q − q⁻¹` and `x = h²`. Let `t₁ = tr₃(V³)` with `V³ = (σ₀σ₁⁻¹)³` the
Borromean core, and `t₄ = tr₄((σ₁σ₂⁻¹)³(σ₀σ₁⁻¹)³)` the two-bond word, both
normalised Markov traces in convention D. The deuteron ratio is
`r₂ = t₄ / t₁`, the denominator coming from the one-strand disjoint-product law
(`markovTrace_disjointProduct`, extended to `σ⁻¹ = σ − h` by linearity).

## What is proved here (pure algebra, no empirical input)

* `one_sub_ratio`: given the two closed-form trace values,
  `1 − r₂ = x²(1+x)(3+x) / (4 + x − 3x² − x³)`, over any field.
* `one_sub_ratio_q`: the same at `h = q − q⁻¹`.
* `log_drop_bounds`: for `0 < x ≤ 1/4`,
  `(3/4)·x² ≤ −log(1 − x²(1+x)(3+x)/(4+x−3x²−x³)) ≤ (11/10)·x²`.
* `deuteron_log_drop_bounds`: the two combined, for real trace values.

## What stays a hypothesis

The trace values enter as the explicit hypotheses `ht1`, `ht4`:

* `t₁ = 1 − x²(3+x)/(4+x)` — the normalised Jones value of the Borromean rings
  at `t = q²` in convention D;
* `t₄ = 1 − x²(3+x)(2+x)/(4+x)` — an exact computation over `ℚ(q)`.

Neither is a library theorem in this package yet: the Markov-trace machinery
(`markovTrace_disjointProduct`) lives in
`mass-endomorphism/markov-trace-hecke-functional.lean`, outside the `qou` Lake
package, so they are stated, not derived, here.
-/

namespace QOU.Nuclear.DeuteronBondDrop

/-- Algebraic core: with the trace values `t₁`, `t₄` in closed form, the deficit
`1 − t₄/t₁` is exactly `x²(1+x)(3+x)/(4+x−3x²−x³)`, i.e. fourth order in `h`. -/
theorem one_sub_ratio {F : Type*} [Field F] (x t1 t4 : F)
    (hd : 4 + x ≠ 0) (hd1 : 4 + x - 3 * x ^ 2 - x ^ 3 ≠ 0)
    (ht1 : t1 = 1 - x ^ 2 * (3 + x) / (4 + x))
    (ht4 : t4 = 1 - x ^ 2 * (3 + x) * (2 + x) / (4 + x)) :
    1 - t4 / t1 = x ^ 2 * (1 + x) * (3 + x) / (4 + x - 3 * x ^ 2 - x ^ 3) := by
  have ht1' : t1 = (4 + x - 3 * x ^ 2 - x ^ 3) / (4 + x) := by
    rw [ht1, eq_div_iff hd, sub_mul, div_mul_cancel₀ _ hd]; ring
  have ht4' : t4 = (4 + x - x ^ 2 * (3 + x) * (2 + x)) / (4 + x) := by
    rw [ht4, eq_div_iff hd, sub_mul, div_mul_cancel₀ _ hd]; ring
  rw [ht1', ht4', div_div_div_cancel_right₀ hd, eq_div_iff hd1, sub_mul,
    div_mul_cancel₀ _ hd1]
  ring

/-- `one_sub_ratio` at `x = h²`, `h = q − q⁻¹`. -/
theorem one_sub_ratio_q {F : Type*} [Field F] (q t1 t4 : F)
    (hd : 4 + (q - q⁻¹) ^ 2 ≠ 0)
    (hd1 : 4 + (q - q⁻¹) ^ 2 - 3 * ((q - q⁻¹) ^ 2) ^ 2 - ((q - q⁻¹) ^ 2) ^ 3 ≠ 0)
    (ht1 : t1 = 1 - ((q - q⁻¹) ^ 2) ^ 2 * (3 + (q - q⁻¹) ^ 2) / (4 + (q - q⁻¹) ^ 2))
    (ht4 : t4 = 1 - ((q - q⁻¹) ^ 2) ^ 2 * (3 + (q - q⁻¹) ^ 2) * (2 + (q - q⁻¹) ^ 2)
      / (4 + (q - q⁻¹) ^ 2)) :
    1 - t4 / t1 = ((q - q⁻¹) ^ 2) ^ 2 * (1 + (q - q⁻¹) ^ 2) * (3 + (q - q⁻¹) ^ 2)
      / (4 + (q - q⁻¹) ^ 2 - 3 * ((q - q⁻¹) ^ 2) ^ 2 - ((q - q⁻¹) ^ 2) ^ 3) :=
  one_sub_ratio _ t1 t4 hd hd1 ht1 ht4

/-- Two-sided bound on the log drop for `0 < x ≤ 1/4`:
`(3/4)·x² ≤ −log(1 − y) ≤ (11/10)·x²`, `y = x²(1+x)(3+x)/(4+x−3x²−x³)`.
Uses `log z ≤ z − 1` at `z = 1 − y` and at `z = (1 − y)⁻¹`. -/
theorem log_drop_bounds (x : ℝ) (hx0 : 0 < x) (hx1 : x ≤ 1 / 4) :
    (3 / 4) * x ^ 2 ≤
        -Real.log (1 - x ^ 2 * (1 + x) * (3 + x) / (4 + x - 3 * x ^ 2 - x ^ 3)) ∧
      -Real.log (1 - x ^ 2 * (1 + x) * (3 + x) / (4 + x - 3 * x ^ 2 - x ^ 3)) ≤
        (11 / 10) * x ^ 2 := by
  have hx2 : x ^ 2 ≤ x / 4 := by nlinarith
  have hx3 : x ^ 3 ≤ x / 16 := by nlinarith
  have hD : 0 < 4 + x - 3 * x ^ 2 - x ^ 3 := by nlinarith
  have hDN : 0 < (4 + x - 3 * x ^ 2 - x ^ 3) - x ^ 2 * (1 + x) * (3 + x) := by
    nlinarith [pow_pos hx0 4]
  have hquart : 11 * x ^ 4 + 55 * x ^ 3 + 76 * x ^ 2 + 29 * x - 14 ≤ 0 := by
    have hx4 : x ^ 4 ≤ x / 64 := by nlinarith
    nlinarith
  have h1y : 1 - x ^ 2 * (1 + x) * (3 + x) / (4 + x - 3 * x ^ 2 - x ^ 3) =
      ((4 + x - 3 * x ^ 2 - x ^ 3) - x ^ 2 * (1 + x) * (3 + x)) /
        (4 + x - 3 * x ^ 2 - x ^ 3) := by
    rw [sub_div, div_self hD.ne']
  rw [h1y]
  have hpos : 0 < ((4 + x - 3 * x ^ 2 - x ^ 3) - x ^ 2 * (1 + x) * (3 + x)) /
      (4 + x - 3 * x ^ 2 - x ^ 3) := div_pos hDN hD
  constructor
  · -- lower: −log z ≥ 1 − z
    have hl := Real.log_le_sub_one_of_pos hpos
    have hy : (3 / 4) * x ^ 2 ≤ x ^ 2 * (1 + x) * (3 + x) / (4 + x - 3 * x ^ 2 - x ^ 3) := by
      rw [le_div_iff₀ hD]; nlinarith [pow_pos hx0 2, pow_pos hx0 3, pow_pos hx0 5]
    have hz : ((4 + x - 3 * x ^ 2 - x ^ 3) - x ^ 2 * (1 + x) * (3 + x)) /
        (4 + x - 3 * x ^ 2 - x ^ 3) - 1 =
        -(x ^ 2 * (1 + x) * (3 + x) / (4 + x - 3 * x ^ 2 - x ^ 3)) := by
      rw [sub_div, div_self hD.ne']; ring
    linarith
  · -- upper: −log z = log z⁻¹ ≤ z⁻¹ − 1
    have hu := Real.log_le_sub_one_of_pos (inv_pos.mpr hpos)
    rw [Real.log_inv, inv_div] at hu
    have hz : (4 + x - 3 * x ^ 2 - x ^ 3) /
        ((4 + x - 3 * x ^ 2 - x ^ 3) - x ^ 2 * (1 + x) * (3 + x)) - 1 =
        x ^ 2 * (1 + x) * (3 + x) /
          ((4 + x - 3 * x ^ 2 - x ^ 3) - x ^ 2 * (1 + x) * (3 + x)) := by
      rw [div_sub_one hDN.ne']; congr 1; ring
    have hb : x ^ 2 * (1 + x) * (3 + x) /
        ((4 + x - 3 * x ^ 2 - x ^ 3) - x ^ 2 * (1 + x) * (3 + x)) ≤ (11 / 10) * x ^ 2 := by
      rw [div_le_iff₀ hDN]
      nlinarith [mul_nonneg (sq_nonneg x) (neg_nonneg.mpr hquart)]
    linarith

/-- The deuteron log drop `−log r₂`, `r₂ = t₄/t₁`, lies in `[(3/4)x², (11/10)x²]`
for `0 < x ≤ 1/4`, given the closed-form trace values `ht1`, `ht4`. -/
theorem deuteron_log_drop_bounds (x t1 t4 : ℝ) (hx0 : 0 < x) (hx1 : x ≤ 1 / 4)
    (ht1 : t1 = 1 - x ^ 2 * (3 + x) / (4 + x))
    (ht4 : t4 = 1 - x ^ 2 * (3 + x) * (2 + x) / (4 + x)) :
    (3 / 4) * x ^ 2 ≤ -Real.log (t4 / t1) ∧ -Real.log (t4 / t1) ≤ (11 / 10) * x ^ 2 := by
  have hD : 4 + x - 3 * x ^ 2 - x ^ 3 ≠ 0 := by nlinarith
  have h := one_sub_ratio x t1 t4 (by linarith) hD ht1 ht4
  have hr : t4 / t1 = 1 - x ^ 2 * (1 + x) * (3 + x) / (4 + x - 3 * x ^ 2 - x ^ 3) := by
    rw [← h]; ring
  rw [hr]
  exact log_drop_bounds x hx0 hx1

end QOU.Nuclear.DeuteronBondDrop
