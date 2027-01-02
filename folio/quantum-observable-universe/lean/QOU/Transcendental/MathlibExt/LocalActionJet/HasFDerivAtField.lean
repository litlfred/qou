import QOU.Transcendental.MathlibExt.LocalActionJet.DifferentiableAtFderiv

/-!
# The vector fields of a local group action at one point, step 2 of 11: `hasFDerivAt_field`

The overview is in `QOU.Transcendental.MathlibExt.LocalActionJet`.

Archimedean step: T3 `MathlibExt.LocalAction.hasFDerivAt_field`
-/

namespace MathlibExt.LocalAction

open Filter Topology

variable {V E F : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {A : V × E → E} {m : V × V → V} {o : E}

/-- `fieldDeriv` is the derivative of `field`. -/
theorem hasFDerivAt_field (hA : ContDiffAt ℝ 2 A (0, o)) (a : V) :
    HasFDerivAt (field A a) (((ContinuousLinearMap.apply ℝ E ((a, 0) : V × E)).comp
      (fderiv ℝ (fderiv ℝ A) (0, o))).comp (ContinuousLinearMap.inr ℝ V E)) o := by
  have h1 : HasFDerivAt (fun u : E => ((0, u) : V × E)) (ContinuousLinearMap.inr ℝ V E) o :=
    (hasFDerivAt_const 0 o).prodMk (hasFDerivAt_id o)
  have h2 := (differentiableAt_fderiv hA).hasFDerivAt.comp o h1
  exact (ContinuousLinearMap.apply ℝ E ((a, 0) : V × E)).hasFDerivAt.comp o h2

end MathlibExt.LocalAction
