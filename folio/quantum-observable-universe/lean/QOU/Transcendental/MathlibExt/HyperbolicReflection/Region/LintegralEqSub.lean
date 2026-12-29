import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.Analysis.SpecialFunctions.Trigonometric.InverseDeriv

/-!
# The area between two geodesics over an interval

Archimedean step: T3 `lintegral_eq_sub`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open MeasureTheory

/-- The fundamental theorem of calculus for the Lebesgue integral of a non-negative function. -/
theorem lintegral_eq_sub {a b : ℝ} (hab : a ≤ b) {f F : ℝ → ℝ}
    (hF : ∀ x ∈ Set.Icc a b, HasDerivAt F (f x) x) (hf : ContinuousOn f (Set.Icc a b))
    (h0 : ∀ x ∈ Set.Icc a b, 0 ≤ f x) :
    ∫⁻ x in Set.Icc a b, ENNReal.ofReal (f x) = ENNReal.ofReal (F b - F a) := by
  have h1 : IntervalIntegrable f volume a b := by
    apply ContinuousOn.intervalIntegrable; rwa [Set.uIcc_of_le hab]
  have h2 := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (by rwa [Set.uIcc_of_le hab]) h1
  have h3 : IntegrableOn f (Set.Icc a b) := hf.integrableOn_Icc
  rw [← h2, intervalIntegral.integral_of_le hab, ← integral_Icc_eq_integral_Ioc,
    ofReal_integral_eq_lintegral_ofReal h3]
  exact (ae_restrict_iff' measurableSet_Icc).2 (Filter.Eventually.of_forall h0)

end MathlibExt.UpperHalfPlaneWall
