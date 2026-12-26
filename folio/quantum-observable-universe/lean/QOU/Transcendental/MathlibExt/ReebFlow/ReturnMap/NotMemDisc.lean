import QOU.Transcendental.MathlibExt.ReebFlow.ReturnMap.LiftMemDisc

/-!
# ReturnMap, step 4 of 7: `not_mem_disc`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.ReturnMap.LiftMemWindow`.

Archimedean step: T3 not_mem_disc
-/

set_option autoImplicit false

open Set Complex Topology MeasureTheory

open scoped ContDiff ComplexConjugate

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.BoxIsotopy MathlibExt.ReebSphere MathlibExt.ReebSphere.Perturbation MathlibExt.LipschitzFlow

/-- Inside one turn the disc is not met. -/
theorem not_mem_disc {θ : ℝ} (h0 : 0 < θ) (h1 : θ < 2 * Real.pi) :
    ¬ (Real.sin θ = 0 ∧ 0 < Real.cos θ) := by
  rintro ⟨h2, h3⟩
  rcases lt_trichotomy θ Real.pi with h | h | h
  · exact (Real.sin_pos_of_pos_of_lt_pi h0 h).ne' h2
  · rw [h, Real.cos_pi] at h3; linarith
  · rw [← Real.sin_sub_two_pi] at h2
    exact (Real.sin_neg_of_neg_of_neg_pi_lt (by linarith) (by linarith)).ne h2

end MathlibExt.SliceFlow

end
