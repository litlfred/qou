import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.ContDiffOnOfFiveTermCore
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.RingTheory.Complex
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.Analysis.Calculus.BumpFunction.Normed
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Convolution
import Mathlib.Analysis.Calculus.Deriv.Inv
import QOU.MassTheory.BlochRigidity.Algebra
import QOU.Core.RegularityAlgebra

/-!
# `Regularity`, step 9 of 9: `contDiffOn_of_fiveTerm`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Regularity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 contDiffOn_of_fiveTerm
-/


open MeasureTheory Complex

namespace QOU.Archimedean.BlochRigidity



/-- **Stage R.** A solution of the five-term relation that is continuous on `{0,1}ᶜ` and
inversion-odd is `C^∞` on `{0,1}ᶜ`. -/
theorem contDiffOn_of_fiveTerm {φ : ℂ → ℝ} (hφ : ContinuousOn φ {0, 1}ᶜ)
    (hinv : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ z⁻¹ = -φ z)
    (h5 : ∀ x y : ℂ, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      φ x - φ y + φ (y / x) - φ ((1 - x⁻¹) / (1 - y⁻¹)) + φ ((1 - x) / (1 - y)) = 0) :
    ContDiffOn ℝ (⊤ : ℕ∞) φ {0, 1}ᶜ := by
  intro x₀ hx₀
  obtain ⟨h00, h01⟩ := mem_U.1 hx₀
  set δ : ℝ := min (min ‖x₀‖ ‖x₀ - 1‖) 1 with hδ
  have hδpos : 0 < δ := lt_min (lt_min (norm_pos_iff.2 h00)
    (norm_pos_iff.2 (sub_ne_zero.2 h01))) one_pos
  have hδ0 : δ ≤ ‖x₀‖ := (min_le_left _ _).trans (min_le_left _ _)
  have hδ1 : δ ≤ ‖x₀ - 1‖ := (min_le_left _ _).trans (min_le_right _ _)
  have hδ2 : δ ≤ 1 := min_le_right _ _
  set y₀ : ℂ := ((‖x₀‖ + 3 : ℝ) : ℂ)
  have hy₀ : ‖y₀‖ = ‖x₀‖ + 3 := by
    simp only [y₀, Complex.norm_real, Real.norm_eq_abs]
    exact abs_of_pos (by positivity)
  set X : Set ℂ := Metric.closedBall x₀ (δ / 2)
  set Y : Set ℂ := Metric.closedBall y₀ 1
  have hXn : ∀ x ∈ X, ‖x - x₀‖ ≤ δ / 2 := fun x hx => by
    simpa [X, Metric.mem_closedBall, dist_eq_norm] using hx
  have hYn : ∀ y ∈ Y, ‖y - y₀‖ ≤ 1 := fun y hy => by
    simpa [Y, Metric.mem_closedBall, dist_eq_norm] using hy
  have hYlow : ∀ y ∈ Y, ‖x₀‖ + 2 ≤ ‖y‖ := fun y hy => by
    have := norm_sub_norm_le y₀ y
    rw [← norm_neg (y₀ - y), neg_sub] at this
    linarith [hYn y hy]
  have hYup : ∀ y ∈ Y, ‖y‖ ≤ ‖x₀‖ + 4 := fun y hy => by
    have h2 : ‖y‖ ≤ ‖y₀‖ + ‖y - y₀‖ := by
      calc ‖y‖ = ‖y₀ + (y - y₀)‖ := by ring_nf
        _ ≤ _ := norm_add_le _ _
    linarith [hYn y hy]
  have hXup : ∀ x ∈ X, ‖x‖ ≤ ‖x₀‖ + 1 := fun x hx => by
    have h2 : ‖x‖ ≤ ‖x₀‖ + ‖x - x₀‖ := by
      calc ‖x‖ = ‖x₀ + (x - x₀)‖ := by ring_nf
        _ ≤ _ := norm_add_le _ _
    linarith [hXn x hx]
  have hX0 : ∀ x ∈ X, x ≠ 0 := by
    rintro x hx rfl
    have := hXn 0 hx
    rw [zero_sub, norm_neg] at this
    linarith
  have hX1 : ∀ x ∈ X, x ≠ 1 := by
    rintro x hx rfl
    have := hXn 1 hx
    rw [← norm_neg, neg_sub] at this
    linarith
  have hY0 : ∀ y ∈ Y, y ≠ 0 := by
    rintro y hy rfl
    have := hYlow 0 hy
    rw [norm_zero] at this
    linarith [norm_nonneg x₀]
  have hY1 : ∀ y ∈ Y, y ≠ 1 := by
    rintro y hy rfl
    have := hYlow 1 hy
    rw [norm_one] at this
    linarith [norm_nonneg x₀]
  have hXY : ∀ x ∈ X, ∀ y ∈ Y, x ≠ y := by
    rintro x hx y hy rfl
    linarith [hXup x hx, hYlow x hy]
  let f : ContDiffBump y₀ := ⟨1 / 2, 1, by norm_num, by norm_num⟩
  set ψ : ℂ → ℝ := f.normed volume
  have hψY : ∀ y ∉ Y, ψ y = 0 := by
    intro y hy
    have : y ∉ Function.support ψ := by
      rw [f.support_normed_eq]
      exact fun h => hy (Metric.ball_subset_closedBall h)
    simpa using this
  have core := contDiffOn_of_fiveTerm_core hφ hinv h5 (isCompact_closedBall x₀ (δ / 2))
    (isCompact_closedBall y₀ 1) Metric.isOpen_ball Metric.ball_subset_closedBall
    hX0 hX1 hY0 hY1 hXY f.contDiff_normed f.integral_normed hψY
    (by positivity : (0 : ℝ) < ‖x₀‖ + 4) hYup
  exact (core.contDiffAt (Metric.isOpen_ball.mem_nhds
    (Metric.mem_ball_self (half_pos hδpos)))).contDiffWithinAt


end QOU.Archimedean.BlochRigidity
