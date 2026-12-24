/-
# `(log q / ħ_q)² > 1`

Archimedean step: T3 `one_lt_sq_log_div_hbar`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md`. No measured value enters.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.MassTheory.KashaevCarrier.Defs
import QOU.Transcendental.MassTheory.KashaevCarrier.OneSubInvLtLog

namespace QOU.Transcendental.MassTheory.KashaevCarrier

open Filter Topology Finset

/-- Hence `log q / ħ_q > 1`, and `(log q / ħ_q)² > 1`: even an exact energy reading
`Vol/(log q)²` differs from `Vol/ħ_q²` by a factor strictly above `1`. -/
theorem one_lt_sq_log_div_hbar {q : ℝ} (hq : 1 < q) :
    1 < (Real.log q / (1 - q⁻¹)) ^ 2 := by
  have hq0 : 0 < q := by linarith
  have hpos : 0 < 1 - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have h := one_sub_inv_lt_log hq
  have : 1 < Real.log q / (1 - q⁻¹) := (one_lt_div hpos).mpr h
  nlinarith

end QOU.Transcendental.MassTheory.KashaevCarrier
