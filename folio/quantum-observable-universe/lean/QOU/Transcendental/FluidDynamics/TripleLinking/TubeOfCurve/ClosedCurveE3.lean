import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.Defs

/-!
# The circle around a regular curve has the linking number one: `closedCurveE3`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve`.

Archimedean step: T2 `closedCurveE3`

-- Ref: C. F. Gauss, linking integral; [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

/-- A smooth closed curve. -/
lemma closedCurveE3 {f : ℝ → E3} (h : ContDiff ℝ 1 f) (h1 : f 1 = f 0) : ClosedCurve 1 f := by
  obtain ⟨B, hB⟩ := isCompact_Icc.exists_bound_of_continuousOn (s := Icc (0 : ℝ) 1) (h.continuous_deriv le_rfl).continuousOn
  exact ⟨zero_le_one, h.continuous.continuousOn, h1, ∅, countable_empty, B, fun t ht => ⟨h.differentiable one_ne_zero t, hB t (Ioo_subset_Icc_self ht.1)⟩⟩

end QOU.TripleLinking
