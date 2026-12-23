import QOU.Transcendental.MathlibExt.SmoothingAdjoint.IsCompactInverse

/-!
# The adjoint of a smoothing operator, and vectors that the Lie algebra annihilates, step 2 of 6: `contDiff_comp_inverse`

The overview is in `QOU.Transcendental.MathlibExt.SmoothingAdjoint`.

Archimedean step: T3 `SmoothVectors.contDiff_comp_inverse`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory UnitsMeasurable RingInverseSupport
open scoped ContDiff Topology InnerProductSpace

section

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} {f : A → ℝ} {K : Set A}

/-- The weight of the adjoint is smooth. -/
theorem contDiff_comp_inverse (hf : ContDiff ℝ ∞ f) (hK : IsCompact K)
    (hKu : K ⊆ {x | IsUnit x}) (hfK : ∀ x, x ∉ K → f x = 0) :
    ContDiff ℝ ∞ fun x => f (Ring.inverse x) := by
  refine contDiff_iff_contDiffAt.2 fun x => ?_
  by_cases hx : x ∈ Ring.inverse '' K
  · obtain ⟨g, rfl⟩ := inverse_subset hKu hx
    exact hf.contDiffAt.comp (g : A) (contDiffAt_ringInverse ℝ g)
  · refine (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq ?_
    filter_upwards [(isCompact_inverse hK hKu).isClosed.isOpen_compl.mem_nhds hx] with y hy
    exact comp_inverse_eq_zero hfK hKu hy

end

end MathlibExt.SmoothVectors
