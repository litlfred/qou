import QOU.Transcendental.MathlibExt.HermitianSquares.ActionOneIff

/-!
# The open set of Hermitian squares of units, step 14 of 18: `contDiffOn_sandwich`

The overview is in `QOU.Transcendental.MathlibExt.HermitianSquares`.

Archimedean step: T3 `HermitianSquares.contDiffOn_sandwich`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

variable {A}

variable [CompleteSpace A]

omit [CompleteSpace A] in
/-- The sandwich map depends smoothly on its two factors. -/
theorem contDiffOn_sandwich {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] {S : Set X}
    {x y : X → A} (hx : ContDiffOn ℝ ∞ x S) (hy : ContDiffOn ℝ ∞ y S) :
    ContDiffOn ℝ ∞ (fun t => sandwich (x t) (y t)) S := by
  have hx' : ContDiffOn ℝ ∞ (fun t => ContinuousLinearMap.mul ℝ A (x t)) S :=
    (ContinuousLinearMap.mul ℝ A).contDiff.comp_contDiffOn hx
  have hy' : ContDiffOn ℝ ∞ (fun t => (ContinuousLinearMap.mul ℝ A).flip (y t)) S :=
    (ContinuousLinearMap.mul ℝ A).flip.contDiff.comp_contDiffOn hy
  have h₁ : ContDiffOn ℝ ∞ (fun t => ContinuousLinearMap.mulLeftRight ℝ A (x t) (y t)) S :=
    (hy'.clm_comp hx').congr fun t _ => ContinuousLinearMap.ext fun a => rfl
  have h₂ : ContDiffOn ℝ ∞ (fun t => (ContinuousLinearMap.mulLeftRight ℝ A (x t) (y t)).comp
      (selfAdjoint.submodule ℝ A).subtypeL) S := h₁.clm_comp contDiffOn_const
  have h₃ : ContDiffOn ℝ ∞ (fun _ : X => proj A) S := contDiffOn_const
  exact h₃.clm_comp h₂

end MathlibExt.HermitianSquares
