import QOU.Transcendental.MathlibExt.LocalActionJet.HasFDerivAtCompOrbit

/-!
# The vector fields of a local group action at one point, step 8 of 11: `fderiv_unit`

The overview is in `QOU.Transcendental.MathlibExt.LocalActionJet`.

Archimedean step: T3 `MathlibExt.LocalAction.fderiv_unit`
-/

namespace MathlibExt.LocalAction

open Filter Topology

variable {V E F : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {A : V × E → E} {m : V × V → V} {o : E}

theorem fderiv_unit (hA : ContDiffAt ℝ 2 A (0, o)) (h0 : ∀ᶠ u in 𝓝 o, A (0, u) = u) (v : E) :
    fderiv ℝ A (0, o) (0, v) = v := by
  have h1 : HasFDerivAt (fun u : E => A (0, u))
      ((fderiv ℝ A (0, o)).comp (ContinuousLinearMap.inr ℝ V E)) o :=
    (hA.differentiableAt two_ne_zero).hasFDerivAt.comp o
      ((hasFDerivAt_const 0 o).prodMk (hasFDerivAt_id o))
  exact DFunLike.congr_fun (h1.unique ((hasFDerivAt_id o).congr_of_eventuallyEq h0)) v

end MathlibExt.LocalAction
