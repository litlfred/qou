import QOU.Transcendental.MathlibExt.UpperPrimitive.ContinuousArc
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtIm
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# The coordinates `(x, t)` preserve area

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 measurePreserving_pt
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

/-- The coordinates `(x, t)` preserve area: they are a shear. -/
theorem measurePreserving_pt : MeasurePreserving fun p : ℝ × ℝ => pt p.1 p.2 := by
  have h1 : MeasurePreserving (fun p : ℝ × ℝ => (p.1, arc p.1 + p.2)) :=
    (MeasurePreserving.id volume).skew_product (g := fun x t => arc x + t)
      (by have := continuous_arc; exact Continuous.measurable (by unfold Function.uncurry; fun_prop))
      (Eventually.of_forall fun x => (measurePreserving_add_left volume (arc x)).map_eq)
  have h2 := (volume_preserving_equiv_real_prod.symm).comp h1
  convert h2 using 2 with p
  apply Complex.ext <;> simp [pt]

end UpperPrimitive
