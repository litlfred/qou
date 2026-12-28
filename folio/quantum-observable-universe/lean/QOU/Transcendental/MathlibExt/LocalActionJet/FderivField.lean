import QOU.Transcendental.MathlibExt.LocalActionJet.HasFDerivAtField

/-!
# The vector fields of a local group action at one point, step 3 of 11: `fderiv_field`

The overview is in `QOU.Transcendental.MathlibExt.LocalActionJet`.

Archimedean step: T3 `MathlibExt.LocalAction.fderiv_field`
-/

namespace MathlibExt.LocalAction

open Filter Topology

variable {V E F : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {A : V × E → E} {m : V × V → V} {o : E}

theorem fderiv_field (hA : ContDiffAt ℝ 2 A (0, o)) (a : V) (v : E) :
    fderiv ℝ (field A a) o v = fieldDeriv A o a v := by
  rw [(hasFDerivAt_field hA a).fderiv]; rfl

end MathlibExt.LocalAction
