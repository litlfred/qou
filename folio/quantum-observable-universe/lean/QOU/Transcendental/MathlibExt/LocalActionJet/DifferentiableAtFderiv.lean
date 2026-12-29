import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.FDeriv.Mul

/-!
# The vector fields of a local group action at one point, step 1 of 11: `differentiableAt_fderiv`

The overview is in `QOU.Transcendental.MathlibExt.LocalActionJet`.

Archimedean step: T3 `MathlibExt.LocalAction.differentiableAt_fderiv`
-/

namespace MathlibExt.LocalAction

open Filter Topology

variable {V E F : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {A : V × E → E} {m : V × V → V} {o : E}

/-- The vector field of `a`. -/
noncomputable def field (A : V × E → E) (a : V) (u : E) : E := fderiv ℝ A (0, u) (a, 0)

/-- The derivative at `o` of the vector field of `a`. -/
noncomputable def fieldDeriv (A : V × E → E) (o : E) (a : V) (v : E) : E :=
  fderiv ℝ (fderiv ℝ A) (0, o) (0, v) (a, 0)

/-- The mixed second derivative of the product. -/
noncomputable def mixed (m : V × V → V) (a b : V) : V :=
  fderiv ℝ (fderiv ℝ m) (0, 0) (0, b) (a, 0)

theorem differentiableAt_fderiv {f : V × E → F} {p : V × E} (hf : ContDiffAt ℝ 2 f p) :
    DifferentiableAt ℝ (fderiv ℝ f) p :=
  (hf.fderiv_right (m := 1) le_rfl).differentiableAt one_ne_zero

end MathlibExt.LocalAction
