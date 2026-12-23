import QOU.Transcendental.MathlibExt.HermitianGrowth.PullEqOfInvariant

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
    ∃ M, ∀ a ∈ bounded A r, ‖iteratedFDeriv ℝ j η.1 a‖ ≤ M := by
  refine ⟨(r ^ 2) ^ n * (r ^ 2) ^ j * ‖iteratedFDeriv ℝ j η.1 1‖, ?_⟩
  rintro a ⟨g, hg, hgr⟩
  have ha : a ∈ cone A := ⟨g, hg⟩
  have h₁ : sandwich ((g⁻¹ : Aˣ) : A) (star ((g⁻¹ : Aˣ) : A)) a = 1 := by
    refine Subtype.ext ?_
    rw [coe_sandwich, hg, ← mul_assoc, Units.inv_mul, one_mul, ← star_mul, Units.inv_mul, star_one,
      coe_one]
  have h := norm_iteratedFDeriv_pull_le _ ((action A).mapsTo g⁻¹)
    ((norm_sandwich_le ((g⁻¹ : Aˣ) : A)).trans (pow_le_pow_left₀ (norm_nonneg _) hgr 2)) η ha j
  rwa [pull_eq_of_invariant hη g⁻¹, h₁] at h

end MathlibExt.HermitianSquares
