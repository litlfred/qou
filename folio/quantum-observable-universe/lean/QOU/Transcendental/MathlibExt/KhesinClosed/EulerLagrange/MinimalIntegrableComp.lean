import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange.MinimalBoundPair

/-!
# Curves of smallest energy satisfy the geodesic equation: `Minimal.integrable_comp`

One step towards `euler_lagrange`; see `EulerLagrange.lean`.

Archimedean step: T3 Minimal.integrable_comp
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {g : E → E →L[ℝ] E →L[ℝ] ℝ}

section momentum

variable {a b : ℝ} {S : Set ℝ} {w w' : ℝ → E}

lemma Minimal.integrable_comp [FiniteDimensional ℝ E] (h : Minimal g a b S w w') (hab : a < b)
    {F : E × E → ℝ} (hF : Continuous F) :
    IntervalIntegrable (fun t => F (w t, w' t)) volume a b := by
  obtain ⟨B, hB⟩ := h.bound_pair
  haveI : IsFiniteMeasure (volume.restrict (Ioc a b)) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact measure_Ioc_lt_top⟩
  rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hab.le]
  obtain ⟨C, hC⟩ := (isCompact_closedBall (0 : E × E) B).exists_bound_of_continuousOn
      hF.continuousOn
  refine Integrable.of_bound (hF.comp_aestronglyMeasurable h.meas_pair) C ?_
  filter_upwards [hB] with t ht using hC _ (mem_closedBall_zero_iff.2 ht)

end momentum

end general

end MathlibExt.KhesinClosed
