import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs

/-!
# `LiWangRegulatorPeriods`, step 40 of 51: `zpow_log_deriv`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 zpow_log_deriv
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric Set
open scoped Manifold ContDiff

variable {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- The derivative of an integer power, in logarithmic form. -/
theorem zpow_log_deriv {f : ℂ → ℂ} {w f' : ℂ} (hf : HasDerivAt f f' w) (h0 : f w ≠ 0) (n : ℤ) :
    HasDerivAt (fun x => f x ^ n) (f w ^ n * (n * (f' / f w))) w := by
  refine ((hasDerivAt_zpow n (f w) (Or.inl h0)).comp w hf).congr_deriv ?_
  rw [zpow_sub_one₀ h0]; field_simp

end QOU.MassTheory.LiWangRegulatorPeriods
