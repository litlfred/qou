/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWave.WrWave

set_option autoImplicit false

/-!
# The oscillating solution to the right of a turning point: `sin_phase`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C ρ c t e : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

/-- the Wronskian of the oscillating solution -/
theorem sin_phase (hΨ : Phase e t ρ a Ψ) (e0 : 0 < e) {s : ℝ} (h1 : t < s) (h2 : s + e < ρ) :
    ∃ x ∈ Ioo s (s + e), Real.sin (Ψ (s + e) - Ψ s) = gap a x ^ (1 / 2 : ℝ) := by
  have d : ∀ x ∈ Icc s (s + e), HasDerivAt Ψ (angl a x / e) x := fun x hx => hΨ x (by linarith [hx.1]) (by linarith [hx.2])
  obtain ⟨x, hx, h⟩ := exists_hasDerivAt_eq_slope Ψ _ (by linarith : s < s + e) (fun x hx => (d x hx).continuousAt.continuousWithinAt)
    (fun x hx => d x ⟨hx.1.le, hx.2.le⟩)
  refine ⟨x, hx, ?_⟩
  have : Ψ (s + e) - Ψ s = angl a x := by
    rw [add_sub_cancel_left] at h
    field_simp at h
    exact h.symm
  rw [this, angl, Real.sin_arccos, Real.sqrt_eq_rpow]; rfl

end

end QOU.TaylorWoodward.TurningPoint
