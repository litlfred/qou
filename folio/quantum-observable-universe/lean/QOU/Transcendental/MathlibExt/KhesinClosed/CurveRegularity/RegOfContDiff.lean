import QOU.Transcendental.MathlibExt.KhesinClosed.CurveRegularity.RegAdd

/-!
# Curves with a bounded derivative off a countable set, and their straightening: `Reg.of_contDiff`

One step towards `exists_straight`; see `CurveRegularity.lean`.

Archimedean step: T1 Reg.of_contDiff
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {a : ℝ} {η η' : ℝ → E3}

lemma Reg.of_contDiff (a : ℝ) (h : ContDiff ℝ 1 η) : Reg a η := by
  obtain ⟨B, hB⟩ := (isCompact_Icc (a := 0) (b := a)).exists_bound_of_continuousOn
    (h.continuous_deriv le_rfl).continuousOn
  exact ⟨h.continuous.continuousOn, ∅, countable_empty, B, fun t ht =>
    ⟨(h.differentiable (by simp)) t, hB t (Ioo_subset_Icc_self ht.1)⟩⟩

end MathlibExt.KhesinClosed
