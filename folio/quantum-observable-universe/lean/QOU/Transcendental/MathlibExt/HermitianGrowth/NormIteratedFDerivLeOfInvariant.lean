import QOU.Transcendental.MathlibExt.HermitianGrowth.PullEqOfInvariant

/-!
# The growth of the invariant primitive on the cone of Hermitian squares: the bound at one point

The overview is in `QOU.Transcendental.MathlibExt.HermitianGrowth`.

Archimedean step: T3 `HermitianSquares.norm_iteratedFDeriv_le_of_invariant`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology InnerProductSpace

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [NormedStarGroup A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A bound for the derivatives of an invariant form at the `g g*` with `‖g⁻¹‖ ≤ r`. -/
theorem norm_iteratedFDeriv_le_of_invariant {n : ℕ} {η : smoothForms F (cone A) n}
    (hη : η ∈ ((action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) n).invariants) {r : ℝ} {a : Herm A}
    (ha : a ∈ bounded A r) (j : ℕ) :
    ‖iteratedFDeriv ℝ j η.1 a‖ ≤ (r ^ 2) ^ n * (r ^ 2) ^ j * ‖iteratedFDeriv ℝ j η.1 1‖ := by
  obtain ⟨g, hg, hgr⟩ := ha
  have ha : a ∈ cone A := ⟨g, hg⟩
  have h₁ : sandwich ((g⁻¹ : Aˣ) : A) (star ((g⁻¹ : Aˣ) : A)) a = 1 := by
    refine Subtype.ext ?_
    rw [coe_sandwich, hg, ← mul_assoc, Units.inv_mul, one_mul, ← star_mul, Units.inv_mul, star_one,
      coe_one]
  have h := norm_iteratedFDeriv_pull_le _ ((action A).mapsTo g⁻¹)
    ((norm_sandwich_le ((g⁻¹ : Aˣ) : A)).trans (pow_le_pow_left₀ (norm_nonneg _) hgr 2)) η ha j
  rwa [pull_eq_of_invariant hη g⁻¹, h₁] at h

end MathlibExt.HermitianSquares
