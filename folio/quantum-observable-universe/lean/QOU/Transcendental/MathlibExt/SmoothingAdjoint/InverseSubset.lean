import QOU.Transcendental.MathlibExt.SmoothingAdjoint.IsCompactInverse

/-!
# The adjoint of a smoothing operator, and vectors that the Lie algebra annihilates, step 2 of 8: `inverse_subset`

The overview is in `QOU.Transcendental.MathlibExt.SmoothingAdjoint`.

Archimedean step: T3 `SmoothVectors.inverse_subset`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory UnitsMeasurable
open scoped ContDiff Topology InnerProductSpace

section

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} {f : A → ℝ} {K : Set A}

omit [NormedAlgebra ℝ A] [CompleteSpace A] in
theorem inverse_subset (hKu : K ⊆ {x | IsUnit x}) : Ring.inverse '' K ⊆ {x : A | IsUnit x} := by
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨g, hg⟩ := hKu hx
  rw [← hg, Ring.inverse_unit]
  exact g⁻¹.isUnit

end

end MathlibExt.SmoothVectors
