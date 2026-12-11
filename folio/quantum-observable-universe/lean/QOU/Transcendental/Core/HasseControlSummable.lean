import QOU.Core.NewtonDifference
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Analysis.Complex.Basic
import QOU.Transcendental.Core.HasseControlDef
import QOU.Transcendental.Core.HasseControlMajorant

/-!
# Polynomial growth makes the series absolutely summable
-/

set_option autoImplicit false

namespace QOU.Transcendental.Core.HasseControl

open QOU.Core.NewtonDifference Finset

/-- Polynomial growth makes the Hasse series absolutely summable. -/
theorem PolyGrowth.summable {f : ℕ → ℂ} {C : ℝ} {i : ℕ} (h : PolyGrowth f C i) :
    Summable fun n : ℕ => ‖(1 / 2 : ℂ) ^ (n + 1) * fwdDiff n f‖ := by
  refine (summable_majorant C i).of_nonneg_of_le (fun _ => norm_nonneg _) fun n => ?_
  rw [norm_mul, norm_pow, show ‖(1 / 2 : ℂ)‖ = 1 / 2 by norm_num]
  exact mul_le_mul_of_nonneg_left (h n) (by positivity)


end QOU.Transcendental.Core.HasseControl
