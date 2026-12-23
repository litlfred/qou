import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoSLevelSum
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic

/-!
# The Coulomb dipole resolvent: `gTwo_tsum_integrable`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 gTwo_tsum_integrable
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- The series of the levels is integrable on `(0, 1)`. -/
theorem gTwo_tsum_integrable : IntegrableOn (fun z => ∑' n, gTwo n z) (Ioc 0 1) := by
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
  refine Integrable.mono' hc ?_ ?_
  · refine aestronglyMeasurable_of_tendsto_ae atTop
      (f := fun (N : ℕ) z => ∑ n ∈ Finset.range N, gTwo n z)
      (fun N => Finset.aestronglyMeasurable_fun_sum _ fun n _ => hm n) ?_
    filter_upwards [hae] with z hz using (gTwo_hasSum hz.1 hz.2).2.tendsto_sum_nat
  · filter_upwards [hae] with z hz
    exact tsum_of_norm_bounded (gTwo_hasSum hz.1 hz.2).1 fun n => gTwo_bound n hz.1 hz.2

end QOU.Observations.CoulombDipoleResolvent
