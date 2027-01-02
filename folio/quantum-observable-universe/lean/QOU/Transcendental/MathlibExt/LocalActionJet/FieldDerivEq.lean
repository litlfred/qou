import QOU.Transcendental.MathlibExt.LocalActionJet.FderivField

/-!
# The vector fields of a local group action at one point, step 4 of 11: `fieldDeriv_eq`

The overview is in `QOU.Transcendental.MathlibExt.LocalActionJet`.

Archimedean step: T3 `MathlibExt.LocalAction.fieldDeriv_eq`
-/

namespace MathlibExt.LocalAction

open Filter Topology

variable {V E F : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {A : V × E → E} {m : V × V → V} {o : E}

/-- The derivatives in the group direction and in the space direction commute. -/
theorem fieldDeriv_eq (hA : ContDiffAt ℝ 2 A (0, o)) (a : V) (v : E) :
    fieldDeriv A o a v = fderiv ℝ (fderiv ℝ A) (0, o) (a, 0) (0, v) :=
  (hA.isSymmSndFDerivAt (by simp)).eq _ _

end MathlibExt.LocalAction
