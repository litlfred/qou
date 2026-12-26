import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.Calculus.Deriv.Abs
import MathlibExt.MultilinearValues
import MathlibExt.TraceDeterminant
import MathlibExt.UnitModulus
import QOU.Transcendental.MathlibExt.ReductionComparison

/-!
# The normalisation of the cone of Hermitian squares by the determinant, step 1 of 9: `contDiff_det_mulLeft`

The overview is in `QOU.Transcendental.MathlibExt.DeterminantNormalisation`.

Archimedean step: T3 `HermitianSquares.contDiff_det_mulLeft`
-/

namespace MathlibExt.HermitianSquares

open Set SmoothForms UnitModulus HomogeneousFunction SquareIntegrableForms
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]

omit [CompleteSpace A] in
theorem contDiff_det_mulLeft :
    ContDiff ℝ ∞ fun x : A => LinearMap.det (LinearMap.mulLeft ℝ x) := by
  let b := Module.finBasis ℝ A
  have h (x : A) : LinearMap.det (LinearMap.mulLeft ℝ x) = b.det fun i => x * b i := by
    have h₁ := b.det_comp (LinearMap.mulLeft ℝ x) b
    rw [b.det_self, mul_one] at h₁
    exact h₁.symm
  simp only [h]
  have h₁ (v : Fin (Module.finrank ℝ A) → A) : b.det v = ∑ x : Fin (Module.finrank ℝ A) →
      Fin (Module.finrank ℝ A), (∏ i, b.coord (x i) (v i)) * b.det fun i => b (x i) := by
    have h₂ := congrArg (fun T : MultilinearMap ℝ _ ℝ => T v)
      (MultilinearValues.ext_values b b.det.toMultilinearMap).symm
    exact h₂.trans ((MultilinearValues.ext_apply _ _ _).trans rfl)
  rw [show (fun x : A => b.det fun i => x * b i) = _ from funext fun x => h₁ _]
  refine ContDiff.sum fun x _ => (contDiff_prod fun i _ => ?_).mul contDiff_const
  exact (LinearMap.toContinuousLinearMap (b.coord (x i))).contDiff.comp
    (contDiff_id.mul contDiff_const)

end MathlibExt.HermitianSquares
