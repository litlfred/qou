import QOU.Transcendental.MathlibExt.HermitianSquares.HasFDerivAtSqOne

/-!
# The open set of Hermitian squares of units, step 9 of 18: `exists_sqrt`

The overview is in `QOU.Transcendental.MathlibExt.HermitianSquares`.

Archimedean step: T3 `HermitianSquares.exists_sqrt`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

variable {A}

variable [CompleteSpace A]

instance : CompleteSpace (Herm A) :=
  (isClosed_eq continuous_star continuous_id : IsClosed {a : A | star a = a}).completeSpace_coe

/-- Near `1`, the self-adjoint elements have a smooth invertible square root. -/
theorem exists_sqrt : ∃ (r : Herm A → Herm A) (V : Set (Herm A)), IsOpen V ∧ 1 ∈ V ∧
    ContDiffOn ℝ ∞ r V ∧ ∀ y ∈ V, sq (r y) = y ∧ IsUnit (r y : A) := by
  have hf : ContDiffAt ℝ ω (sq : Herm A → Herm A) 1 :=
    ((selfAdjointPartL ℝ A).contDiff.comp ((selfAdjoint.submodule ℝ A).subtypeL.contDiff.mul
      (selfAdjoint.submodule ℝ A).subtypeL.contDiff)).contDiffAt
  have hω : (ω : WithTop ℕ∞) ≠ 0 := WithTop.top_ne_zero
  have h1 : sq (1 : Herm A) = 1 := Subtype.ext (by rw [coe_sq, coe_one, mul_one])
  let r := hf.localInverse hasFDerivAt_sq_one hω
  have hr : ContDiffAt ℝ ω r 1 := by
    have h := hf.to_localInverse hasFDerivAt_sq_one hω
    rwa [h1] at h
  have hr1 : r 1 = 1 := by
    have h := hf.localInverse_apply_image hasFDerivAt_sq_one hω
    rwa [h1] at h
  have h₁ : ∀ᶠ y in 𝓝 (1 : Herm A), sq (r y) = y := by
    have h := (hf.hasStrictFDerivAt' hasFDerivAt_sq_one hω).eventually_right_inverse
    rwa [h1] at h
  have h₂ : ∀ᶠ y in 𝓝 (1 : Herm A), IsUnit (r y : A) := by
    have hc : ContinuousAt (fun y => (r y : A)) 1 :=
      continuous_subtype_val.continuousAt.comp hr.continuousAt
    refine hc.eventually (Units.isOpen.mem_nhds ?_)
    change IsUnit (r 1 : A)
    rw [hr1]
    exact isUnit_one
  obtain ⟨V, hV, hVo, h1V⟩ := eventually_nhds_iff.1
    ((hr.eventually (by simp)).and (h₁.and h₂))
  exact ⟨r, V, hVo, h1V, fun y hy => ((hV y hy).1.of_le le_top).contDiffWithinAt,
    fun y hy => (hV y hy).2⟩

end MathlibExt.HermitianSquares
