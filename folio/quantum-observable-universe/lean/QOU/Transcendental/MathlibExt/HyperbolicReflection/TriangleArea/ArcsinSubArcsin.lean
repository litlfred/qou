import QOU.Transcendental.MathlibExt.HyperbolicReflection.Area.HypAreaSmul
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Region.LintegralRegionLe
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

/-!
# The area of a hyperbolic triangle

Archimedean step: T3 `arcsin_sub_arcsin`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane MeasureTheory

/-- The angle between two unit vectors in the upper half-plane. -/
theorem arcsin_sub_arcsin {s₁ t₁ s₂ t₂ c : ℝ} (hc : 0 < c) (hc' : c ≤ Real.pi / 2)
    (h1 : s₁ ^ 2 + t₁ ^ 2 = 1) (h2 : s₂ ^ 2 + t₂ ^ 2 = 1) (ht1 : 0 ≤ t₁) (ht2 : 0 ≤ t₂)
    (hcos : t₂ * t₁ + s₂ * s₁ = Real.cos c) (hsin : 0 ≤ s₂ * t₁ - t₂ * s₁) :
    Real.arcsin s₂ - Real.arcsin s₁ = c := by
  have hπ := Real.pi_pos
  have r : ∀ {s t : ℝ}, s ^ 2 + t ^ 2 = 1 → 0 ≤ t →
      Real.sin (Real.arcsin s) = s ∧ Real.cos (Real.arcsin s) = t := by
    intro s t h ht
    have r1 := abs_le_one_iff_mul_self_le_one.2 (show s * s ≤ 1 by
      rw [← sq]; linarith [sq_nonneg t])
    refine ⟨Real.sin_arcsin (abs_le.1 r1).1 (abs_le.1 r1).2, ?_⟩
    rw [Real.cos_arcsin, show 1 - s ^ 2 = t ^ 2 by linarith, Real.sqrt_sq ht]
  obtain ⟨a1, a2⟩ := r h1 ht1
  obtain ⟨b1, b2⟩ := r h2 ht2
  have p1 := Real.neg_pi_div_two_le_arcsin s₁
  have p2 := Real.arcsin_le_pi_div_two s₁
  have q1 := Real.neg_pi_div_two_le_arcsin s₂
  have q2 := Real.arcsin_le_pi_div_two s₂
  have e1 : Real.cos (Real.arcsin s₂ - Real.arcsin s₁) = Real.cos c := by
    rw [Real.cos_sub, a1, a2, b1, b2, hcos]
  have e2 : 0 ≤ Real.sin (Real.arcsin s₂ - Real.arcsin s₁) := by
    rw [Real.sin_sub, a1, a2, b1, b2]; exact hsin
  have h3 : 0 ≤ Real.arcsin s₂ - Real.arcsin s₁ := by
    by_contra! h
    rcases (show -Real.pi ≤ Real.arcsin s₂ - Real.arcsin s₁ by linarith).eq_or_lt with h' | h'
    · rw [← h', Real.cos_neg, Real.cos_pi] at e1
      have := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) hc'
      linarith
    · exact absurd (Real.sin_neg_of_neg_of_neg_pi_lt h h') (not_lt.2 e2)
  exact Real.injOn_cos ⟨h3, by linarith⟩ ⟨hc.le, by linarith⟩ e1

end MathlibExt.UpperHalfPlaneWall
