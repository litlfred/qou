import QOU.Transcendental.MathlibExt.CompactSurface.CauchyTransform.IntegralDzbarMulInv

/-!
# The Cauchy transform on the plane: `locallyIntegrable_inv`

One step towards `dzbar_cauchy`; see `CauchyTransform.lean`.

Archimedean step: T3 locallyIntegrable_inv
-/

set_option autoImplicit false
open Complex MeasureTheory Set Filter Topology
open scoped Real

namespace Dolbeault

theorem locallyIntegrable_inv : MeasureTheory.LocallyIntegrable (fun w : ℂ => w⁻¹) := by
  rw [locallyIntegrable_iff]
  intro K hK
  obtain ⟨R, hR⟩ := hK.isBounded.subset_closedBall 0
  have h1 : Integrable (fun w : ℂ => (Ioc 0 R).indicator (fun r : ℝ => r⁻¹) ‖w‖) := by
    rw [integrable_fun_norm_addHaar volume]
    have h2 : IntegrableOn (fun _ : ℝ => (1 : ℝ)) (Ioc 0 R) := integrableOn_const (by simp)
    refine ((integrable_indicator_iff measurableSet_Ioc).2 h2).integrableOn.congr ?_
    refine Eventually.of_forall fun r => ?_
    by_cases hr : r ∈ Ioc 0 R
    · simp [hr, Complex.finrank_real_complex, hr.1.ne']
    · simp [hr]
  have h3 : IntegrableOn (fun w : ℂ => w⁻¹) (Metric.closedBall 0 R) := by
    rw [← integrable_indicator_iff measurableSet_closedBall]
    refine h1.mono' ((measurable_inv).indicator measurableSet_closedBall).aestronglyMeasurable ?_
    refine Eventually.of_forall fun w => ?_
    by_cases hw : w ∈ Metric.closedBall (0 : ℂ) R
    · rw [indicator_of_mem hw]
      rcases eq_or_ne w 0 with rfl | h0
      · simp
      · rw [indicator_of_mem (show ‖w‖ ∈ Ioc 0 R from
          ⟨norm_pos_iff.2 h0, mem_closedBall_zero_iff.1 hw⟩), norm_inv]
    · rw [indicator_of_notMem hw, norm_zero]
      exact indicator_nonneg (fun r hr => inv_nonneg.2 hr.1.le) _
  exact h3.mono_set hR

end Dolbeault
