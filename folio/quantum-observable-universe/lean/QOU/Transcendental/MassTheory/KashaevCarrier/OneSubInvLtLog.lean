/-
# `1 - q⁻¹ < log q`

Archimedean step: T3 `one_sub_inv_lt_log`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md`. No measured value enters.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.MassTheory.KashaevCarrier.Defs

namespace QOU.Transcendental.MassTheory.KashaevCarrier

open Filter Topology Finset

/-- For `q > 1`, `1 - q⁻¹ < log q`: the quantum `ħ_q = 1 - q⁻¹` is strictly smaller than
`ħ = log q`, so the two normalisations never agree. -/
theorem one_sub_inv_lt_log {q : ℝ} (hq : 1 < q) : 1 - q⁻¹ < Real.log q := by
  have hq0 : 0 < q := by linarith
  have hinv : q⁻¹ ≠ 1 := by
    intro h
    have := inv_eq_one.mp h
    linarith
  have := Real.log_lt_sub_one_of_pos (inv_pos.mpr hq0) hinv
  rw [Real.log_inv] at this
  linarith

end QOU.Transcendental.MassTheory.KashaevCarrier
