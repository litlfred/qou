import QOU.Transcendental.MathlibExt.LocalActionJet.HasFDerivAtOrbit

/-!
# The vector fields of a local group action at one point, step 7 of 11: `hasFDerivAt_comp_orbit`

The overview is in `QOU.Transcendental.MathlibExt.LocalActionJet`.

Archimedean step: T3 `MathlibExt.LocalAction.hasFDerivAt_comp_orbit`
-/

namespace MathlibExt.LocalAction

open Filter Topology

variable {V E F : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {A : V × E → E} {m : V × V → V} {o : E}

/-- The derivative at the unit of a map along the orbit of `o`. -/
theorem hasFDerivAt_comp_orbit (hA : ContDiffAt ℝ 2 A (0, o)) (ho : A (0, o) = o) {f : E → F}
    (hf : DifferentiableAt ℝ f o) :
    HasFDerivAt (fun g : V => f (A (g, o)))
      ((fderiv ℝ f o).comp ((fderiv ℝ A (0, o)).comp (ContinuousLinearMap.inl ℝ V E))) 0 := by
  have hf' : HasFDerivAt f (fderiv ℝ f o) (A (0, o)) := by rw [ho]; exact hf.hasFDerivAt
  exact HasFDerivAt.comp (0 : V) hf' (hasFDerivAt_orbit hA)

end MathlibExt.LocalAction
