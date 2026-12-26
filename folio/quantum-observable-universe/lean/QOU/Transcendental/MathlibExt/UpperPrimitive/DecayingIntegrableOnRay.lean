import QOU.Core.UpperHalfPlaneRays
import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingBound
import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingContinuousOnRay
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Complex.Liouville
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# Integrability along a vertical ray

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 Decaying.integrableOn_ray
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

variable {h : ℂ → ℂ}

/-- Integrability along a vertical ray. -/
theorem Decaying.integrableOn_ray (H : Decaying h) {z : ℂ} (hz : 0 < z.im) :
    IntegrableOn (fun t : ℝ => h (z + t * I)) (Ioi 0) := by
  obtain ⟨C, hC0, hC⟩ := H.bound |z.re| hz
  refine Integrable.mono' ((exp_neg_integrableOn_Ioi 0 one_pos).const_mul C)
    (((H.continuousOn_ray hz).mono Ioi_subset_Ici_self).aestronglyMeasurable measurableSet_Ioi) ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with t (ht : 0 < t)
  refine (hC (z + t * I) (by rw [re_add]) (by rw [im_add]; linarith)).trans ?_
  gcongr
  rw [im_add]; linarith

end UpperPrimitive
