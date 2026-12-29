import QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicCurve.Defs

/-!
# The characteristic map along three closed curves: `closedCurve_of_smooth`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicCurve`.

Archimedean step: T2 `closedCurve_of_smooth`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma closedCurve_of_smooth {X : ℝ → S3} (h : ContDiff ℝ 1 fun s => (X s).v) (p : ∀ s, X (s + 1) = X s) : S3.ClosedCurve 1 X := by
  obtain ⟨B, hB⟩ := isCompact_Icc.exists_bound_of_continuousOn (s := Icc (0 : ℝ) 1) (h.continuous_deriv le_rfl).continuousOn
  exact ⟨zero_le_one, h.continuous.continuousOn, by simpa using p 0, ∅, countable_empty, B, fun t ht =>
    ⟨h.differentiable one_ne_zero t, hB t (Ioo_subset_Icc_self ht.1)⟩⟩

end QOU.TripleLinking
