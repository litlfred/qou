import QOU.Core.QPochhammerResonanceSplit
import QOU.Transcendental.MassTheory.ArchimedeanLimitAboveOne.OffResonanceFirstFactor
import QOU.Transcendental.MassTheory.ArchimedeanLimitBand
import QOU.Transcendental.MassTheory.ArchimedeanLimitUniform.LogPartialProductMono

/-!
# An upper bound that holds right up to the cusp `x = 1`

Bean `qou-03lh`. For `x ≤ 1 - η (1 - q)` the rescaled `log Φ_n(x; q)` is at most
`Li₂(1) + ε`. By monotonicity it is enough to look at the largest such `x`. There the first
factor contributes `(1 - q) log(1/(η (1 - q))) → 0`, and the rest has argument `q x` in the
band `[q², q]`, where the limit is `Li₂(1)`.
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.QPochhammer
open QOU.QPochhammer.ResonanceSplit
open Finset

/-- The rescaled logarithm stays below `Li₂(1) + ε` up to distance `η (1 - q)` from the
cusp. -/
-- Ref: [leitner2026] thm:dilogarithm-archimedean-limit
theorem cusp_upper_bound {η : ℝ} (hη : 0 < η) :
    ∀ ε > (0 : ℝ), ∃ δ > (0 : ℝ), ∀ (q x : ℝ) (n : ℕ),
      1 - δ < q → q < 1 → δ⁻¹ < n * (1 - q) → 0 ≤ x → η * (1 - q) ≤ 1 - x →
        (1 - q) * Real.log (partialProductLocal q x n) < LiTwo 1 + ε := by
  intro ε hε
  set f := min η 1 with hf
  have hf0 : 0 < f := lt_min hη one_pos
  obtain ⟨δ₁, hδ₁, band⟩ := archimedeanLimit_band (ε / 2) (by positivity)
  obtain ⟨δ₂, hδ₂, small⟩ := rescaled_log_factor_small hf0 (ε / 2) (by positivity)
  set δ := min (min δ₁ δ₂) (min (δ₁⁻¹ + 1)⁻¹ 1) with hδ
  have hδ0 : 0 < δ := lt_min (lt_min hδ₁ hδ₂) (lt_min (by positivity) one_pos)
  have le1 : δ ≤ δ₁ := (min_le_left _ _).trans (min_le_left _ _)
  have le2 : δ ≤ δ₂ := (min_le_left _ _).trans (min_le_right _ _)
  have le3 : δ ≤ (δ₁⁻¹ + 1)⁻¹ := (min_le_right _ _).trans (min_le_left _ _)
  have le4 : δ ≤ 1 := (min_le_right _ _).trans (min_le_right _ _)
  refine ⟨δ, hδ0, fun q x n hq hq1 hn hx0 hx => ?_⟩
  have hq0 : 0 < q := by linarith
  have hs0 : 0 < 1 - q := by linarith
  have hn' : δ₁⁻¹ + 1 < n * (1 - q) := by
    refine lt_of_le_of_lt ?_ hn
    rw [← inv_inv (δ₁⁻¹ + 1)]; exact inv_anti₀ hδ0 le3
  have hi1 : 0 < δ₁⁻¹ := inv_pos.2 hδ₁
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := by
    refine Nat.exists_eq_succ_of_ne_zero fun h => ?_
    rw [h, Nat.cast_zero, zero_mul] at hn'
    linarith
  -- the largest admissible argument
  set y := 1 - f * (1 - q) with hy
  have hfs : 0 < f * (1 - q) := mul_pos hf0 hs0
  have hy1 : y < 1 := by linarith
  have hqy : q ≤ y := by
    have := mul_le_mul_of_nonneg_right (min_le_right η 1) hs0.le
    linarith
  have hxy : x ≤ y := by
    have := mul_le_mul_of_nonneg_right (min_le_left η 1) hs0.le
    linarith
  have hy0 : 0 < y := hq0.trans_le hqy
  have hmono := mul_le_mul_of_nonneg_left
    (log_partialProductLocal_mono hq0.le hq1.le hx0 hxy hy1 (m + 1)) hs0.le
  have ppos : 0 < ∏ j ∈ range m, (1 - q * y * q ^ j) := prod_pos fun j _ => by
    have h1 := mul_le_of_le_one_right (mul_pos hq0 hy0).le (pow_le_one₀ (n := j) hq0.le hq1.le)
    have h2 : q * y < 1 := mul_lt_one_of_nonneg_of_lt_one_left hq0.le hq1 hy1.le
    linarith
  have hsplit : Real.log (partialProductLocal q y (m + 1))
      = -Real.log (1 - y) + Real.log (partialProductLocal q (q * y) m) := by
    simp only [partialProductLocal, Real.log_inv, denomPolyLocal_eq_prod]
    rw [first_factor, Real.log_mul (by linarith) ppos.ne']
    ring
  have b1 := band q (q * y) m ⟨by linarith, hq1, by push_cast at hn'; linarith,
    by rw [sq]; exact mul_le_mul_of_nonneg_left hqy hq0.le,
    mul_le_of_le_one_right hq0.le hy1.le⟩
  have b2 := small q (1 - y) (by linarith) hq1 (by linarith) (by linarith)
  rw [Real.norm_eq_abs, abs_lt] at b1
  rw [abs_lt] at b2
  have e : (1 - q) * Real.log (partialProductLocal q y (m + 1))
      = -((1 - q) * Real.log (1 - y))
        + (1 - q) * Real.log (partialProductLocal q (q * y) m) := by rw [hsplit]; ring
  linarith [b1.2, b2.1]

end QOU.Archimedean
