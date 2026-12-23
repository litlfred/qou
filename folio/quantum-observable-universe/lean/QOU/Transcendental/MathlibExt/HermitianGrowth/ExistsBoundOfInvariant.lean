import QOU.Transcendental.MathlibExt.HermitianGrowth.NormIteratedFDerivLeOfInvariant

/-!
# The growth of the invariant primitive on the cone of Hermitian squares, step 8 of 11: `exists_bound_of_invariant`

The overview is in `QOU.Transcendental.MathlibExt.HermitianGrowth`.

Archimedean step: T3 `HermitianSquares.exists_bound_of_invariant`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology InnerProductSpace

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [NormedStarGroup A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- An invariant form has bounded derivatives on the set of the `g g*` with `‖g⁻¹‖ ≤ r`. -/
theorem exists_bound_of_invariant {n : ℕ} {η : smoothForms F (cone A) n}
    (hη : η ∈ ((action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) n).invariants) (r : ℝ) (j : ℕ) :
    ∃ M, ∀ a ∈ bounded A r, ‖iteratedFDeriv ℝ j η.1 a‖ ≤ M :=
  ⟨_, fun _ ha => norm_iteratedFDeriv_le_of_invariant hη ha j⟩

end MathlibExt.HermitianSquares
