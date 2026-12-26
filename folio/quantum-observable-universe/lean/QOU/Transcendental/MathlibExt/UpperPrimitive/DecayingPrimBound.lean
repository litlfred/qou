import QOU.Core.UpperHalfPlaneRays
import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingBound
import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingHasDerivAtPrim
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Complex.Liouville
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# The primitive decays at the same rate

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 Decaying.prim_bound
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

variable {h : ℂ → ℂ}

/-- The primitive decays at the same rate. -/
theorem Decaying.prim_bound (H : Decaying h) (R : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ z : ℂ, |z.re| ≤ R → ε ≤ z.im → ‖prim h z‖ ≤ C * Real.exp (-z.im) := by
  obtain ⟨C, hC0, hC⟩ := H.bound R hε
  refine ⟨C, hC0, fun z hz hi => ?_⟩
  have h1 : ∫ t in Ioi (0 : ℝ), C * Real.exp (-z.im) * Real.exp (-t) = C * Real.exp (-z.im) := by
    rw [integral_const_mul, integral_exp_neg_Ioi_zero, mul_one]
  rw [prim, ← h1]
  refine norm_integral_le_of_norm_le (by
    simpa using (exp_neg_integrableOn_Ioi 0 one_pos).const_mul (C * Real.exp (-z.im))) ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with t (ht : 0 < t)
  rw [norm_mul, norm_I, mul_one]
  refine (hC (z + t * I) (by rwa [re_add]) (by rw [im_add]; linarith)).trans (le_of_eq ?_)
  rw [im_add, neg_add, Real.exp_add, mul_assoc]

end UpperPrimitive
