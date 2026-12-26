import QOU.Transcendental.Observations.QCltEsseenSmoothing.AbsFdSubPhiLe
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 28 of 28: `abs_Fd_sub_Phi_le_of_charFun`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_Fd_sub_Phi_le_of_charFun
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Atomic
variable (Λ : Finset ℝ) (w : ℝ → ℝ) (σ : ℝ)
export QOU.Core.QCltEsseenSmoothingAlgebra (Fd Fd_mono Fd_nonneg Fd_le_one Fd_neg_le one_sub_Fd_le)
variable {Λ w}

/-- **Kolmogorov bound from a characteristic-function bound, explicit constants.** Let
`w ≥ 0`, `Σ w = 1`, `Σ w (λ/σ)² = 1` and `0 < u`, `u³ ≤ 1/2`. If
`|ψ(t) − e^{−t²/2}| ≤ u⁶ |t|³ e^{−t²/4}` for `|t| ≤ 1/(4u⁶)`, then
`sup_a |F(a) − Φ(a)| ≤ 59 u²`. (Smoothing variance `u⁶`, shift `u²`, window `1/u`.) -/
theorem abs_Fd_sub_Phi_le_of_charFun (hw : ∀ l ∈ Λ, 0 ≤ w l) (h1 : ∑ l ∈ Λ, w l = 1)
    (h2 : ∑ l ∈ Λ, w l * (l / σ) ^ 2 = 1) {u : ℝ} (hu0 : 0 < u) (hu : u ^ 3 ≤ 1 / 2)
    (hψ : ∀ t : ℝ, |t| ≤ 1 / (4 * u ^ 6) →
      ‖psi Λ w σ t - (Real.exp (-t ^ 2 / 2) : ℂ)‖ ≤ u ^ 6 * |t| ^ 3 * Real.exp (-t ^ 2 / 4))
    (a : ℝ) : |Fd Λ w σ a - Phi a| ≤ 59 * u ^ 2 := by
  have hu1 : u ≤ 1 := by
    by_contra h; push_neg at h
    have : 1 < u ^ 3 := one_lt_pow₀ h (by norm_num)
    linarith
  set v : ℝ≥0 := (u ^ 6).toNNReal with hvdef
  have hvc : (v : ℝ) = u ^ 6 := Real.coe_toNNReal _ (by positivity)
  have hv : v ≠ 0 := by
    intro h; have := congrArg (fun x : ℝ≥0 => (x : ℝ)) h
    simp only [hvc, NNReal.coe_zero] at this
    exact absurd this (by positivity)
  set r := √(2 * π) with hr
  have hr0 : 0 < r := Real.sqrt_pos.2 (by positivity)
  have hr2 : r ^ 2 = 2 * π := Real.sq_sqrt (by positivity)
  have hr2' : 2 ≤ r := by nlinarith [Real.two_le_pi]
  have hT : (0 : ℝ) < 1 / (4 * u ^ 6) := by positivity
  set Δ := (2 * π)⁻¹ * (2 * u ^ 6 * (4 * √(2 * π * 4))
    + 2 / (1 / (4 * u ^ 6)) ^ 2 * ((v : ℝ)⁻¹ * √(2 * π * (v : ℝ)⁻¹))
    + v / 2 * (1 * √(2 * π * 1))) with hΔdef
  have hP1 : ∀ t, ‖psi Λ w σ t‖ ≤ 1 := fun t => by
    have := norm_psi_le Λ w σ t
    rwa [Finset.sum_congr rfl fun l hl => abs_of_nonneg (hw l hl), h1] at this
  have hΔ : ∀ x, |fs Λ w σ v x - gaussianPDFReal 0 1 x| ≤ Δ := fun x =>
    (abs_fs_sub_le Λ w σ hv x).trans (mul_le_mul_of_nonneg_left
      (integral_smooth_sub_le (continuous_psi Λ w σ) hP1 hv (by positivity) hT hψ)
      (by positivity))
  have hδL : u ^ 2 < 1 / u := by
    rw [lt_div_iff₀ hu0]; nlinarith
  have hmain := abs_Fd_sub_Phi_le σ hw h1 h2 hv (by positivity : 0 < u ^ 2) hδL hΔ a
  refine hmain.trans ?_
  -- arithmetic
  have hs4 : √(2 * π * 4) = 2 * r := by
    rw [show 2 * π * 4 = (2 * r) ^ 2 by rw [mul_pow, hr2]; ring]
    exact Real.sqrt_sq (by positivity)
  have hsv : √(2 * π * (v : ℝ)⁻¹) = r / u ^ 3 := by
    rw [hvc, show 2 * π * (u ^ 6)⁻¹ = (r / u ^ 3) ^ 2 by rw [div_pow, hr2]; field_simp]
    exact Real.sqrt_sq (by positivity)
  have hs1 : √(2 * π * 1) = r := by rw [mul_one]
  have hΔe : Δ = (16 * u ^ 6 + 32 * u ^ 3 + u ^ 6 / 2) / r := by
    rw [hΔdef, hs4, hsv, hs1, hvc, ← hr2]
    field_simp
    ring
  have hLd : 1 / (2 * u) ≤ 1 / u - u ^ 2 := by
    rw [div_sub' (by positivity), div_le_div_iff₀ (by positivity) hu0]; nlinarith
  have hsq : 2 / (1 / u - u ^ 2) ^ 2 ≤ 8 * u ^ 2 := by
    have h0 : 0 < 1 / (2 * u) := by positivity
    have : (1 / (2 * u)) ^ 2 ≤ (1 / u - u ^ 2) ^ 2 := pow_le_pow_left₀ h0.le hLd 2
    calc 2 / (1 / u - u ^ 2) ^ 2 ≤ 2 / (1 / (2 * u)) ^ 2 :=
          div_le_div_of_nonneg_left (by norm_num) (by positivity) this
      _ = 8 * u ^ 2 := by field_simp; ring
  have hq : 2 * ((v : ℝ) / (u ^ 2) ^ 2) = 2 * u ^ 2 := by rw [hvc]; field_simp
  have hLΔ : 2 * (1 / u) * Δ ≤ 16 * u ^ 5 + 32 * u ^ 2 + u ^ 5 / 2 := by
    rw [hΔe]
    have hnum : 0 ≤ 16 * u ^ 6 + 32 * u ^ 3 + u ^ 6 / 2 := by positivity
    calc 2 * (1 / u) * ((16 * u ^ 6 + 32 * u ^ 3 + u ^ 6 / 2) / r)
        = (2 / r) * ((16 * u ^ 6 + 32 * u ^ 3 + u ^ 6 / 2) / u) := by field_simp
      _ ≤ 1 * ((16 * u ^ 6 + 32 * u ^ 3 + u ^ 6 / 2) / u) := by
          gcongr; rw [div_le_one hr0]; exact hr2'
      _ = 16 * u ^ 5 + 32 * u ^ 2 + u ^ 5 / 2 := by field_simp
  have hu5 : u ^ 5 ≤ u ^ 2 := pow_le_pow_of_le_one hu0.le hu1 (by norm_num)
  rw [hq]
  nlinarith

end Atomic



end QOU.Observations.QCltEsseenSmoothing
