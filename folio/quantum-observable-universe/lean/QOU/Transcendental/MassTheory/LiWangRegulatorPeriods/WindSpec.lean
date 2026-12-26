import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.WindEq

/-!
# `LiWangRegulatorPeriods`, step 6 of 51: `wind_spec`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 wind_spec
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open QOU.MathlibExt

/-- A logarithm of `1 - z` is the principal one plus `2πi` times its winding. -/
theorem wind_spec {z b : ℂ} (hb : exp b = 1 - z) : b = log (1 - z) + wind z b * (2 * Real.pi * I) := by
  have h0 : 1 - z ≠ 0 := by rw [← hb]; exact exp_ne_zero _
  have : exp (b - log (1 - z)) = 1 := by rw [exp_sub, hb, exp_log h0, div_self h0]
  obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.1 this
  have h1 : b = log (1 - z) + n * (2 * Real.pi * I) := by rw [← hn]; ring
  rw [wind_eq h1]; exact h1

end QOU.MassTheory.LiWangRegulatorPeriods
