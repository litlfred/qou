import Mathlib.Tactic

/-!
# Paired states need not satisfy the Gram-row constraint

Bean `qou-g2ph`, owner 22:19Z. Pure algebra over `ℝ`.

In `H₂(q)` the Markov trace is `w₊ χ₊ + w₋ χ₋` with `w± > 0`, where `σ` acts as `q` and `−q⁻¹` on
the two one-dimensional blocks, so an element `a + bσ` acts as `a + bq` and `a − b q⁻¹`, and the
star (reverse, keep `σ`) is the identity on `H₂`. For `x = q − σ`:

* `paired_blocks_nonneg`: every paired state `x x†` has non-negative block values (squares);
* `gram_row_negative`: yet `tr(σ · x x†) = −w₋ q⁻¹ (q + q⁻¹)² < 0`.

So the per-block cone of paired states is not inside the Gram cone `tr(bᵢ · W) ≥ 0`
of `prop:operator-selection-lp`.
-/

namespace QOU.Brings.GramCone

/-- Block values of `a + bσ`. -/
noncomputable def plus (q a b : ℝ) : ℝ := a + b * q
noncomputable def minus (q a b : ℝ) : ℝ := a - b * q⁻¹

/-- Markov trace from the block values. -/
noncomputable def trM (wp wm vp vm : ℝ) : ℝ := wp * vp + wm * vm

theorem paired_blocks_nonneg (q a b : ℝ) :
    0 ≤ plus q a b ^ 2 ∧ 0 ≤ minus q a b ^ 2 := ⟨sq_nonneg _, sq_nonneg _⟩

/-- `x = q − σ`: block values `0` and `q + q⁻¹`; `σ · x²` has block values `q·0` and
`−q⁻¹ (q + q⁻¹)²`. -/
theorem gram_row_negative (q wp wm : ℝ) (hq : 0 < q) (hwm : 0 < wm) :
    plus q q (-1) = 0 ∧ minus q q (-1) = q + q⁻¹ ∧
    trM wp wm (q * plus q q (-1) ^ 2) (-q⁻¹ * minus q q (-1) ^ 2) < 0 := by
  refine ⟨by simp [plus], by simp [minus], ?_⟩
  simp only [trM, plus, minus]
  have hqi : 0 < q⁻¹ := inv_pos.2 hq
  have h1 : 0 < q - -1 * q⁻¹ := by linarith
  have h0 : q + -1 * q = 0 := by ring
  rw [h0]
  have : 0 < q⁻¹ * (q - -1 * q⁻¹) ^ 2 := by positivity
  nlinarith
