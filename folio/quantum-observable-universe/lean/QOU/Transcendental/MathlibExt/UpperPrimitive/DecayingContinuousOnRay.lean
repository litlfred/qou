import QOU.Core.UpperHalfPlaneRays
import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingBound
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Complex.Liouville
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# Continuity along a vertical ray

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 Decaying.continuousOn_ray
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

variable {h : ℂ → ℂ}

/-- Continuity along a vertical ray. -/
theorem Decaying.continuousOn_ray (H : Decaying h) {z : ℂ} (hz : 0 < z.im) :
    ContinuousOn (fun t : ℝ => h (z + t * I)) (Ici 0) :=
  H.diff.continuousOn.comp (by fun_prop) fun t ht => by
    simp only [mem_setOf_eq, im_add]; exact add_pos_of_pos_of_nonneg hz ht

end UpperPrimitive
