/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul

/-!
# The derivative along a line

Archimedean step: T3 `hasDerivAt_line`
-/

set_option autoImplicit false

namespace MathlibExt.ChernSimonsForm

/-- The derivative of `f` along the line through `p` in the direction `w`. -/
theorem hasDerivAt_line {X E : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup E] [NormedSpace ℝ E] {f : X → E} {p : X} (h : DifferentiableAt ℝ f p)
    (w : X) : HasDerivAt (fun s : ℝ => f (p + s • w)) (fderiv ℝ f p w) 0 := by
  have h2 : HasDerivAt (fun s : ℝ => p + s • w) w 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const w).const_add p
  exact HasFDerivAt.comp_hasDerivAt (0 : ℝ) (by simpa using h.hasFDerivAt) h2

end MathlibExt.ChernSimonsForm
