import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Tactic

/-!
# The `q = 1` value of the flavour cell is the pole of its energy unit, not a count

Thread "Close the n–p splitting and beta-decay gaps" (2026-12-04). Probe and preregistration:
`computations/probes/np_strong_unit/`. Behind the transcendental boundary because it uses
`Real.log` and a limit.

The one-body flavour cell is `δ = 2·U(q)·log q` (`NucleusFlavourTerm`: the exponent 2 is forced
and one β step costs exactly one `δ`, so the flip count is 1). Write any energy unit with a simple
pole at `q = 1` as `U(q) = m / ((q − 1)·g(q))`, with `g` continuous at 1 and `g 1 ≠ 0`.

* `log_div_sub_one_tendsto`: `log q / (q − 1) → 1` as `q → 1`.
* `cell_tendsto_two_div`: `2·U(q)·log q → 2m / g(1)`. So the "`q = 1` count" of the cell is
  `2 / g(1)`, a property of the unit.
* `cell_tendsto_E0`: the U-1 unit `E₀ = m/(q(q − 1))` (`g = q`) gives `2m`.
* `cell_tendsto_classUnit`: the U-1 class unit adopted 2026-12-04, `m/f` with
  `f = q²(q² − 1)/(q⁴ + 1) = (q − 1)·q²(q + 1)/(q⁴ + 1)` (`g(1) = 1`), gives `2m`.
* `cell_tendsto_closure`: the electron-closure unit `m/((q − 1)·q⁵(q + 1)/(q² + 1)²)`
  (`g(1) = 1/2`, a post-hoc Reading of the E₀ thread) gives `4m`.
* `cell_tendsto_zero_of_continuous`: a unit without a pole (continuous at 1) gives `0`.

No physical value enters. Which unit is the right one is open (U-1 is a Reading).
-/

namespace QOU.Transcendental.Nuclear.FlavourCellUnitPole

open Filter Topology

/-- `log q / (q − 1) → 1` as `q → 1`, `q ≠ 1`: the slope of `log` at 1. -/
theorem log_div_sub_one_tendsto :
    Tendsto (fun q : ℝ => Real.log q / (q - 1)) (𝓝[≠] 1) (𝓝 1) := by
  have h := hasDerivAt_iff_tendsto_slope.mp (Real.hasDerivAt_log (one_ne_zero (α := ℝ)))
  simp only [inv_one] at h
  refine h.congr' (Eventually.of_forall fun q => ?_)
  simp [slope_def_field, Real.log_one]

/-- Algebraic rewriting of the cell, valid for every `q` (division by zero is zero). -/
theorem cell_rewrite (m q gq : ℝ) :
    2 * (m / ((q - 1) * gq)) * Real.log q = 2 * m * (Real.log q / (q - 1)) * gq⁻¹ := by
  simp only [div_eq_mul_inv, mul_inv]
  ring

/-- **The `q = 1` value of the cell is `2m / g(1)`.** -/
theorem cell_tendsto_two_div (m : ℝ) (g : ℝ → ℝ) (hg : ContinuousAt g 1) (hg1 : g 1 ≠ 0) :
    Tendsto (fun q : ℝ => 2 * (m / ((q - 1) * g q)) * Real.log q) (𝓝[≠] 1)
      (𝓝 (2 * m / g 1)) := by
  have hgt : Tendsto g (𝓝[≠] 1) (𝓝 (g 1)) := hg.tendsto.mono_left nhdsWithin_le_nhds
  have h := ((tendsto_const_nhds (x := 2 * m)).mul log_div_sub_one_tendsto).mul
    (hgt.inv₀ hg1)
  have e : 2 * m * 1 * (g 1)⁻¹ = 2 * m / g 1 := by ring
  rw [e] at h
  exact h.congr (fun q => (cell_rewrite m q (g q)).symm)

/-- The U-1 unit `E₀ = m/(q(q − 1))` gives the cell value `2m` at `q = 1`. -/
theorem cell_tendsto_E0 (m : ℝ) :
    Tendsto (fun q : ℝ => 2 * (m / (q * (q - 1))) * Real.log q) (𝓝[≠] 1) (𝓝 (2 * m)) := by
  have h := cell_tendsto_two_div m (fun q => q) continuousAt_id one_ne_zero
  simp only [div_one] at h
  exact h.congr (fun q => by rw [mul_comm q (q - 1)])

/-- The closure unit `m/((q − 1)·g)`, `g = q⁵(q + 1)/(q² + 1)²`, gives `4m` at `q = 1`. -/
theorem cell_tendsto_closure (m : ℝ) :
    Tendsto (fun q : ℝ => 2 * (m / ((q - 1) * (q ^ 5 * (q + 1) / (q ^ 2 + 1) ^ 2))) * Real.log q)
      (𝓝[≠] 1) (𝓝 (4 * m)) := by
  have hc : ContinuousAt (fun q : ℝ => q ^ 5 * (q + 1) / (q ^ 2 + 1) ^ 2) 1 := by
    apply ContinuousAt.div (by fun_prop) (by fun_prop)
    positivity
  have h := cell_tendsto_two_div m _ hc (by norm_num)
  have e : 2 * m / ((1 : ℝ) ^ 5 * (1 + 1) / (1 ^ 2 + 1) ^ 2) = 4 * m := by ring
  rwa [e] at h

/-- The U-1 class unit `m/f`, `f = (q − 1)·q²(q + 1)/(q⁴ + 1)`, gives `2m` at `q = 1`. -/
theorem cell_tendsto_classUnit (m : ℝ) :
    Tendsto (fun q : ℝ => 2 * (m / ((q - 1) * (q ^ 2 * (q + 1) / (q ^ 4 + 1)))) * Real.log q)
      (𝓝[≠] 1) (𝓝 (2 * m)) := by
  have hc : ContinuousAt (fun q : ℝ => q ^ 2 * (q + 1) / (q ^ 4 + 1)) 1 := by
    apply ContinuousAt.div (by fun_prop) (by fun_prop)
    positivity
  have h := cell_tendsto_two_div m _ hc (by norm_num)
  have e : 2 * m / ((1 : ℝ) ^ 2 * (1 + 1) / (1 ^ 4 + 1)) = 2 * m := by ring
  rwa [e] at h

/-- `f = q²(q² − 1)/(q⁴ + 1)` is `(q − 1)·g` with `g = q²(q + 1)/(q⁴ + 1)`. -/
theorem classUnit_f_eq (q : ℝ) :
    q ^ 2 * (q ^ 2 - 1) / (q ^ 4 + 1) = (q - 1) * (q ^ 2 * (q + 1) / (q ^ 4 + 1)) := by
  ring

/-- A unit without a pole (continuous at 1) gives the cell value `0` at `q = 1`. -/
theorem cell_tendsto_zero_of_continuous (U : ℝ → ℝ) (hU : ContinuousAt U 1) :
    Tendsto (fun q : ℝ => 2 * U q * Real.log q) (𝓝 1) (𝓝 0) := by
  have hl : ContinuousAt Real.log 1 := Real.continuousAt_log one_ne_zero
  have h := ((tendsto_const_nhds (x := (2 : ℝ))).mul hU.tendsto).mul hl.tendsto
  simpa [Real.log_one] using h

end QOU.Transcendental.Nuclear.FlavourCellUnitPole
