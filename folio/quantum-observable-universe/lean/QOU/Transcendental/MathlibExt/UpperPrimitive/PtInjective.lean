import QOU.Transcendental.MathlibExt.UpperPrimitive.PtIm
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtRe
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# The coordinates `(x, t)` are injective

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 pt_injective
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

/-- The coordinates `(x, t)` are injective. -/
theorem pt_injective : Function.Injective fun p : ℝ × ℝ => pt p.1 p.2 := fun p q h => by
  have h1 := congrArg re h
  have h2 := congrArg im h
  simp only [pt_re, pt_im] at h1 h2
  rw [h1] at h2
  exact Prod.ext h1 (add_left_cancel h2)

end UpperPrimitive
