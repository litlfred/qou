import QOU.Transcendental.MathlibExt.HermitianGrowth.NormSandwichLe

/-!
# The growth of the invariant primitive on the cone of Hermitian squares, step 7 of 11: `pull_eq_of_invariant`

The overview is in `QOU.Transcendental.MathlibExt.HermitianGrowth`.

Archimedean step: T3 `HermitianSquares.pull_eq_of_invariant`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology InnerProductSpace

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [NormedStarGroup A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]

theorem pull_eq_of_invariant {n : ℕ} {η : smoothForms F (cone A) n}
    (hη : η ∈ ((action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) n).invariants) (g : Aˣ) :
    pull (sandwich (g : A) (star (g : A))) (ContinuousLinearMap.contDiff _).contDiffOn
      ((action A).mapsTo g) η = η := by
  refine ext fun a ha => ?_
  have h := (action A).formsρ_apply (1 : Aˣ →* (F →L[ℝ] F)) g⁻¹ η ha
  rw [hη g⁻¹] at h
  refine (pull_apply _ _ _ ha).trans (Eq.trans ?_ h.symm)
  simp only [inv_inv]
  rfl

end MathlibExt.HermitianSquares
