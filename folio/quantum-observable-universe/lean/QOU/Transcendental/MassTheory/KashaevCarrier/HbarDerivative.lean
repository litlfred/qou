/-
# The ħ-derivative reading carries `Vol/ħ²`

Archimedean step: T3 `KashaevAsymptotic.tendsto_hbar_derivative`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md`. No measured value enters.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.MassTheory.KashaevCarrier.Defs
import QOU.Transcendental.MassTheory.KashaevCarrier.LogDiff

namespace QOU.Transcendental.MassTheory.KashaevCarrier

open Filter Topology Finset

variable {K : ℕ → ℝ} {b : ℝ}

/-- **The ħ-derivative reading does carry `Vol/ħ²`.** With `ħ_N = 2π/N`,
`ħ_{N+1} - ħ_N = -2π/(N(N+1))`, so the difference quotient `-Δ log K / Δħ` is
`Δ log K · N(N+1)/(2π)`. Dividing by `N² = (2π/ħ)²` it tends to `b/(2π)`, which is the
coefficient of `1/ħ²` in `Vol/ħ² = (2πb)·N²/(2π)²`. -/
theorem KashaevAsymptotic.tendsto_hbar_derivative (h : KashaevAsymptotic K b) :
    Tendsto (fun N : ℕ =>
      (Real.log (K (N + 1)) - Real.log (K N)) * ((N : ℝ) * (N + 1) / (2 * Real.pi))
        / (N : ℝ) ^ 2) atTop (𝓝 (b / (2 * Real.pi))) := by
  have h1 : Tendsto (fun N : ℕ => ((N : ℝ) + 1) / N) atTop (𝓝 1) := by
    have := (tendsto_const_nhds (x := (1 : ℝ))).add
      (tendsto_const_nhds (x := (1 : ℝ)) |>.div_atTop (tendsto_natCast_atTop_atTop (R := ℝ)))
    simp only [add_zero] at this
    refine this.congr' ?_
    filter_upwards [eventually_ge_atTop 1] with N hN
    have : (N : ℝ) ≠ 0 := by positivity
    field_simp
  have h2 := (h.tendsto_log_diff.mul h1).div_const (2 * Real.pi)
  simp only [mul_one] at h2
  refine h2.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with N hN
  have : (N : ℝ) ≠ 0 := by positivity
  field_simp

end QOU.Transcendental.MassTheory.KashaevCarrier
