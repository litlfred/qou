import QOU.Transcendental.MathlibExt.LocalActionJet.HasFDerivAtPartial

/-!
# The vector fields of a local group action at one point, step 6 of 11: `hasFDerivAt_orbit`

The overview is in `QOU.Transcendental.MathlibExt.LocalActionJet`.

Archimedean step: T3 `MathlibExt.LocalAction.hasFDerivAt_orbit`
-/

namespace MathlibExt.LocalAction

open Filter Topology

variable {V E F : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {A : V × E → E} {m : V × V → V} {o : E}

/-- The derivative of the orbit map at the unit. -/
theorem hasFDerivAt_orbit (hA : ContDiffAt ℝ 2 A (0, o)) :
    HasFDerivAt (fun g : V => A (g, o)) ((fderiv ℝ A (0, o)).comp (ContinuousLinearMap.inl ℝ V E))
      0 :=
  HasFDerivAt.comp (0 : V) (hA.differentiableAt two_ne_zero).hasFDerivAt
    ((hasFDerivAt_id 0).prodMk (hasFDerivAt_const o 0))

end MathlibExt.LocalAction
