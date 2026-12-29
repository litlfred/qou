import QOU.Transcendental.MathlibExt.LocalActionJet.FieldDerivEq

/-!
# The vector fields of a local group action at one point, step 5 of 11: `hasFDerivAt_partial`

The overview is in `QOU.Transcendental.MathlibExt.LocalActionJet`.

Archimedean step: T3 `MathlibExt.LocalAction.hasFDerivAt_partial`
-/

namespace MathlibExt.LocalAction

open Filter Topology

variable {V E F : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {A : V × E → E} {m : V × V → V} {o : E}

/-- The derivative of the partial derivative in the space direction along the group. -/
theorem hasFDerivAt_partial (hA : ContDiffAt ℝ 2 A (0, o)) (v : E) :
    HasFDerivAt (fun g : V => fderiv ℝ A (g, o) (0, v))
      (((ContinuousLinearMap.apply ℝ E ((0, v) : V × E)).comp
        (fderiv ℝ (fderiv ℝ A) (0, o))).comp (ContinuousLinearMap.inl ℝ V E)) 0 := by
  have h1 : HasFDerivAt (fun g : V => ((g, o) : V × E)) (ContinuousLinearMap.inl ℝ V E) 0 :=
    (hasFDerivAt_id 0).prodMk (hasFDerivAt_const o 0)
  have h2 := HasFDerivAt.comp (0 : V) (differentiableAt_fderiv hA).hasFDerivAt h1
  exact (ContinuousLinearMap.apply ℝ E ((0, v) : V × E)).hasFDerivAt.comp 0 h2

end MathlibExt.LocalAction
