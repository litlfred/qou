import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoSLevelSum
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# The Coulomb dipole resolvent: `integral_gTwo`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 integral_gTwo
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- The series of the levels integrates term by term on `(0, 1)`. -/
theorem integral_gTwo :
    HasSum (fun n => ∫ z in (0:ℝ)..1, gTwo n z) (∫ z in (0:ℝ)..1, ∑' n, gTwo n z) := by
  have hae : ∀ᵐ z ∂(volume.restrict (Ioc (0:ℝ) 1)), 0 < z ∧ z < 1 := by
    rw [← restrict_Ioo_eq_restrict_Ioc, ae_restrict_iff' measurableSet_Ioo]
    exact Eventually.of_forall fun z hz => hz
  have hm : ∀ n, AEStronglyMeasurable (gTwo n) (volume.restrict (Ioc (0:ℝ) 1)) := by
    intro n
    apply Measurable.aestronglyMeasurable
    unfold gTwo qq
    fun_prop
  have hc : IntegrableOn (fun _ : ℝ => (24:ℝ)) (Ioc 0 1) :=
    integrableOn_const (by simp) (by simp)
  simp only [intervalIntegral.integral_of_le (zero_le_one' ℝ)]
  refine MeasureTheory.hasSum_integral_of_dominated_convergence (F := gTwo)
    (f := fun z => ∑' n, gTwo n z) (fun n z => 24 * ((1 - qq z) * qq z ^ n)) hm
    (fun n => ?_) ?_ ?_ ?_
  · filter_upwards [hae] with z hz using (gTwo_hasSum hz.1 hz.2).1 n
  · filter_upwards [hae] with z hz using (gTwo_hasSum hz.1 hz.2).2.1.summable
  · refine Integrable.congr hc ?_
    filter_upwards [hae] with z hz using (gTwo_hasSum hz.1 hz.2).2.1.tsum_eq.symm
  · filter_upwards [hae] with z hz using (gTwo_hasSum hz.1 hz.2).2.2

end QOU.Observations.CoulombDipoleResolvent
