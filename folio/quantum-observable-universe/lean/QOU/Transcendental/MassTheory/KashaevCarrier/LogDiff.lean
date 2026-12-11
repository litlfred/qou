/-
# Difference reading tends to `b`

Archimedean step: T3 `KashaevAsymptotic.tendsto_log_diff`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md`. No measured value enters.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.MassTheory.KashaevCarrier.Defs

namespace QOU.Transcendental.MassTheory.KashaevCarrier

open Filter Topology Finset

variable {K : ℕ → ℝ} {b : ℝ}

/-- **Difference reading tends to `b`**: `log K (N+1) - log K N → b`. This is the one
`ħ`-derivative of the log, the "energy reading" of PR #9692. -/
theorem KashaevAsymptotic.tendsto_log_diff (h : KashaevAsymptotic K b) :
    Tendsto (fun N : ℕ => Real.log (K (N + 1)) - Real.log (K N)) atTop (𝓝 b) := by
  obtain ⟨c, r, hr, hlog⟩ := h.shape
  have hr1 : Tendsto (fun N : ℕ => r (N + 1)) atTop (𝓝 0) :=
    hr.comp (tendsto_add_atTop_nat 1)
  have hl := Real.tendsto_log_nat_add_one_sub_log.const_mul (3 / 2 : ℝ)
  have hsum := (((tendsto_const_nhds (x := b)).add hl).add (hr1.sub hr))
  simp only [mul_zero, add_zero, sub_self] at hsum
  refine hsum.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with N hN
  rw [hlog (N + 1) (by omega), hlog N hN]
  push_cast
  ring

end QOU.Transcendental.MassTheory.KashaevCarrier
