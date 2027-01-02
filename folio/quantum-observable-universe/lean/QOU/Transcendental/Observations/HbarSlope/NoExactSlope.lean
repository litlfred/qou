import QOU.Transcendental.Observations.HbarSlope.ExactSlope
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The stripped values of the figure-eight sequence have no exact slope

The values `1, 5, 13` at `N = 1, 2, 3`, with the factor `N^(3/2)` stripped, are not taken by any
function of `ħ` whose slope is exactly `-V/ħ²`.

Archimedean step: T3 no_exact_slope

LaTeX label: `prop:hbar-slope-limit`
-/

set_option autoImplicit false

open Filter Topology

namespace QOU.Observations.HbarSlope

/-- The values `1, 5, 13` of the figure-eight sequence at `N = 1, 2, 3`, with the factor
`N^(3/2)` stripped, are not in geometric progression. So no `L` with these values has slope
exactly `-V/ħ²` on `[2π/3, 2π]`, whatever `V`. -/
theorem no_exact_slope (V : ℝ) {L : ℝ → ℝ}
    (h1 : L (2 * Real.pi / 1) = Real.log 1 - 3 / 2 * Real.log 1)
    (h2 : L (2 * Real.pi / 2) = Real.log 5 - 3 / 2 * Real.log 2)
    (h3 : L (2 * Real.pi / 3) = Real.log 13 - 3 / 2 * Real.log 3) :
    ¬ ∀ x ∈ Set.Icc (2 * Real.pi / 3) (2 * Real.pi), HasDerivAt L (-(V / x ^ 2)) x := by
  intro h
  have hp := Real.pi_pos
  have a := eq_of_hasDerivAt (by positivity) h (x := 2 * Real.pi / 1) (y := 2 * Real.pi / 2)
    ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩
  have b := eq_of_hasDerivAt (by positivity) h (x := 2 * Real.pi / 2) (y := 2 * Real.pi / 3)
    ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩
  rw [h1, h2] at a; rw [h2, h3] at b
  have e : ∀ k : ℝ, V / (2 * Real.pi / k) = k * (V / (2 * Real.pi)) := fun k => by
    rw [div_div_eq_mul_div, mul_comm, mul_div_assoc]
  rw [e, e] at a b
  rw [Real.log_one] at a
  have key : 4 * Real.log 5 + 3 * Real.log 3 = 2 * Real.log 13 + 6 * Real.log 2 := by linarith
  have l : Real.log (5 ^ 4 * 3 ^ 3) = Real.log (13 ^ 2 * 2 ^ 6) := by
    rw [Real.log_mul (by norm_num) (by norm_num), Real.log_mul (by norm_num) (by norm_num)]
    simp only [Real.log_pow]; push_cast; linarith
  have := Real.log_injOn_pos (by norm_num) (by norm_num) l
  norm_num at this

end QOU.Observations.HbarSlope
