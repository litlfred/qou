import QOU.Transcendental.MathlibExt.HermitianSquares.ContDiffOnSandwich

/-!
# The open set of Hermitian squares of units, step 15 of 18: `nonempty_localSection`

The overview is in `QOU.Transcendental.MathlibExt.HermitianSquares`.

Archimedean step: T3 `HermitianSquares.nonempty_localSection`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

variable {A}

variable [CompleteSpace A]

variable {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The map `g ↦ g g*` has a smooth section near `1`.  The coefficients are a representation of
the unit group that extends to a smooth function on the open set of units. -/
theorem nonempty_localSection {σ : Aˣ →* (F →L[ℝ] F)} {σ' : A → F →L[ℝ] F}
    (hσ' : ContDiffOn ℝ ∞ σ' {x | IsUnit x}) (hσ : ∀ g : Aˣ, σ g = σ' g) :
    Nonempty ((action A).LocalSection σ 1) := by
  obtain ⟨r, V, hV, h1, hrs, hr⟩ := exists_sqrt (A := A)
  let s (y : Herm A) : Aˣ := Function.invFun (fun u : Aˣ => (u : A)) (r y)
  have hs (y : Herm A) (hy : y ∈ V) : (s y : A) = r y :=
    Function.invFun_eq (hr y hy).2
  have hsi (y : Herm A) (hy : y ∈ V) : ((s y)⁻¹ : Aˣ) = Ring.inverse (r y : A) := by
    rw [← hs y hy, Ring.inverse_unit]
  have hr' : ContDiffOn ℝ ∞ (fun y => (r y : A)) V :=
    (selfAdjoint.submodule ℝ A).subtypeL.contDiff.comp_contDiffOn hrs
  have hi : ContDiffOn ℝ ∞ (fun y => Ring.inverse (r y : A)) V := fun y hy => by
    have h : ContDiffAt ℝ ∞ Ring.inverse (r y : A) := by
      rw [← hs y hy]
      exact contDiffAt_ringInverse ℝ (s y)
    exact h.comp_contDiffWithinAt y (hr' y hy)
  refine ⟨⟨s, V, hV, h1, fun y hy => mem_squares_of_sq (hr y hy).1 (hr y hy).2,
    fun y hy => ?_, ?_, ?_⟩⟩
  · refine Subtype.ext ((sandwich_one (s y : A)).trans ?_)
    rw [hs y hy, show star (r y : A) = r y from (r y).2, ← coe_sq, (hr y hy).1]
  · refine (contDiffOn_sandwich hi ((starL' ℝ : A ≃L[ℝ] A).contDiff.comp_contDiffOn hi)).congr
      fun y hy => ?_
    refine (ContinuousLinearMap.fderiv _).trans ?_
    rw [hsi y hy]
    rfl
  · refine (hσ'.comp hr' fun y hy => (hr y hy).2).congr fun y hy => ?_
    rw [hσ, hs y hy]
    rfl

end MathlibExt.HermitianSquares
