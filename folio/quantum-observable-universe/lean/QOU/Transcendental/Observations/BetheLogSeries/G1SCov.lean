import QOU.Transcendental.Observations.BetheLogSeries

/-!
# 1S Bethe-log series: `g1S_cov`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T3 g1S_cov
-/

namespace QOU.Observations.BetheLogSeries

open intervalIntegral

theorem g1S_cov (n : ℕ) :
    ∫ y in (0:ℝ)..1, g1S n y = (n + 2) * ∫ w in (0:ℝ)..1,
      w ^ (2 * n + 1) * (1 + w) ^ 3 * (w ^ 2 - (n + 1) / (n + 3)) / (w + (n + 1) / (n + 3)) := by
  set φ : ℝ → ℝ := fun w => (1 - w) / (1 + w)
  set φ' : ℝ → ℝ := fun w => -2 / (1 + w) ^ 2
  have hφ : ∀ x ∈ Set.uIcc (0:ℝ) 1, HasDerivAt φ (φ' x) x := by
    intro x hx
    rw [Set.uIcc_of_le zero_le_one] at hx
    have h1 : (1 + x) ≠ 0 := by linarith [hx.1]
    have := ((hasDerivAt_id x).const_sub 1).div ((hasDerivAt_id x).const_add 1) h1
    convert this using 1; (try (funext y; first | rfl | (simp only [Function.comp_def, Pi.div_apply, Pi.sub_apply, Pi.add_apply, Pi.mul_apply, Pi.neg_apply, id]; done) | (simp [Function.comp_def]; done) | (simp [Function.comp_def]; ring))); simp [φ']; field_simp; ring
  have hφ' : ContinuousOn φ' (Set.uIcc 0 1) := by
    apply ContinuousOn.div continuousOn_const (by fun_prop)
    intro x hx; rw [Set.uIcc_of_le zero_le_one] at hx
    have : 0 < 1 + x := by linarith [hx.1]
    positivity
  have himg : φ '' Set.uIcc 0 1 ⊆ Set.Icc 0 1 := by
    rintro _ ⟨x, hx, rfl⟩
    rw [Set.uIcc_of_le zero_le_one] at hx
    have : 0 < 1 + x := by linarith [hx.1]
    constructor
    · exact div_nonneg (by linarith [hx.2]) this.le
    · rw [div_le_one this]; linarith [hx.1]
  have hG : ContinuousOn (g1S n) (φ '' Set.uIcc 0 1) := by
    refine ContinuousOn.mono ?_ himg
    unfold g1S
    apply ContinuousOn.div (by fun_prop) (by fun_prop)
    intro y hy
    have : 0 < 1 + y := by linarith [hy.1]
    have : 0 < (n : ℝ) + 2 - y := by have := hy.2; have hn : (0:ℝ) ≤ n := Nat.cast_nonneg n; linarith
    positivity
  have hcov := integral_comp_mul_deriv' hφ hφ' hG
  have e0 : φ 0 = 1 := by simp [φ]
  have e1 : φ 1 = 0 := by simp [φ]
  rw [e0, e1] at hcov
  have hflip : ∫ y in (0:ℝ)..1, g1S n y = -∫ x in (0:ℝ)..1, (g1S n ∘ φ) x * φ' x := by
    rw [hcov, integral_symm]
  rw [hflip, ← integral_neg, ← integral_const_mul]
  apply integral_congr
  intro w hw
  rw [Set.uIcc_of_le zero_le_one] at hw
  have hw0 := hw.1
  have h1 : (1 + w) ≠ 0 := by linarith
  have h3 : ((n : ℝ) + 3) ≠ 0 := by positivity
  have hwa : w + (n + 1) / (n + 3) ≠ 0 := by
    have : 0 < ((n : ℝ) + 1) / (n + 3) := by positivity
    linarith
  have hy1 : 1 + (1 - w) / (1 + w) = 2 / (1 + w) := by field_simp; ring
  have hyK : (n : ℝ) + 2 - (1 - w) / (1 + w) = ((n + 1) + (n + 3) * w) / (1 + w) := by
    field_simp; ring
  have hm : 1 - (1 - w) / (1 + w) = 2 * w / (1 + w) := by field_simp; ring
  have hK : ((n : ℝ) + 1) + (n + 3) * w ≠ 0 := by positivity
  simp only [Function.comp, g1S, φ, φ', hy1, hyK, hm, div_pow, mul_pow]
  field_simp
  ring

end QOU.Observations.BetheLogSeries
