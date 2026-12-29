import BraidKnotOctonion.SixSphereProjection
import QOU.Transcendental.BraidKnotOctonion.InvariantTensorNearlyKahler
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 1 of 36: `hasFDerivAt_proj`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.hasFDerivAt_proj`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

theorem hasFDerivAt_proj {y : V7 ℝ} (h : y 0 ≠ 0) :
    HasFDerivAt proj (LinearMap.toContinuousLinearMap (dproj y)) y := by
  have h1 : HasFDerivAt (fun y : V7 ℝ => y 0) (ContinuousLinearMap.proj 0) y :=
    (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 7 => ℝ) 0).hasFDerivAt
  have h2 := (hasDerivAt_inv h).comp_hasFDerivAt y h1
  refine (h2.smul (LinearMap.toContinuousLinearMap tl).hasFDerivAt).congr_fderiv ?_
  ext1 w
  change (y 0)⁻¹ • tl w + (-(y 0 ^ 2)⁻¹ • w 0) • tl y = dproj y w
  rw [dproj_apply, pow_two, mul_inv, smul_eq_mul]
  module

end QOU.Eightfold.ButruilleNK.S6
