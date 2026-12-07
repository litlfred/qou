/-
# Log reading has order `N`

Archimedean step: T3 `KashaevAsymptotic.tendsto_log_div`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md`. No measured value enters.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.MassTheory.KashaevCarrier.Defs

namespace QOU.Transcendental.MassTheory.KashaevCarrier

open Filter Topology Finset

variable {K : ℕ → ℝ} {b : ℝ}

/-- **Log reading has order `N = 2π/ħ`**: `log K N / N → b`. Equivalently
`ħ · log K N → 2π b` for `ħ = 2π/N`; with `b = Vol/2π` this is `Vol/ħ` per unit `ħ`, not `Vol/ħ²`. -/
theorem KashaevAsymptotic.tendsto_log_div (h : KashaevAsymptotic K b) :
    Tendsto (fun N : ℕ => Real.log (K N) / N) atTop (𝓝 b) := by
  have tendsto_log_nat_div_nat :
      Tendsto (fun N : ℕ => Real.log N / N) atTop (𝓝 0) := by
    have h := (Real.tendsto_pow_log_div_mul_add_atTop 1 0 1 one_ne_zero).comp
      tendsto_natCast_atTop_atTop
    refine h.congr fun N => ?_
    simp
  obtain ⟨c, r, hr0, hlog⟩ := h.shape
  have hc : Tendsto (fun N : ℕ => c / (N : ℝ)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  have hr : Tendsto (fun N : ℕ => r N / (N : ℝ)) atTop (𝓝 0) :=
    hr0.div_atTop tendsto_natCast_atTop_atTop
  have hl := tendsto_log_nat_div_nat.const_mul (3 / 2 : ℝ)
  have hsum := (((tendsto_const_nhds (x := b)).add hl).add hc).add hr
  simp only [mul_zero, add_zero] at hsum
  refine hsum.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with N hN
  have hN' : (N : ℝ) ≠ 0 := by positivity
  rw [hlog N hN]
  field_simp

end QOU.Transcendental.MassTheory.KashaevCarrier
