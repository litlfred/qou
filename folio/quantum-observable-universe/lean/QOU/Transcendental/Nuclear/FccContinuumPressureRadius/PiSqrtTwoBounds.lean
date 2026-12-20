import QOU.Transcendental.Nuclear.FccContinuumPressureRadius.BallRadiusEq
import QOU.Transcendental.Nuclear.FccContinuumPressureRadius

/-!
# `FccContinuumPressureRadius`, step 10 of 10: `pi_sqrt_two_bounds`

Split from `QOU.Transcendental.Nuclear.FccContinuumPressureRadius` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pi_sqrt_two_bounds
-/

namespace QOU.Nuclear.FccContinuumPressureRadius

variable {R : Type*} [CommRing R]

open QOU.Nuclear.PressureRadiusGrowth in

/-- `4.44 < π √2 < 4.45`. -/
theorem pi_sqrt_two_bounds : 4.44 < Real.pi * Real.sqrt 2 ∧ Real.pi * Real.sqrt 2 < 4.45 := by
  have hlo : (1.4142 : ℝ) < Real.sqrt 2 := by
    rw [Real.lt_sqrt (by norm_num)]; norm_num
  have hhi : Real.sqrt 2 < 1.4143 := by
    rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have p1 := Real.pi_gt_d4
  have p2 := Real.pi_lt_d4
  constructor <;> nlinarith

end QOU.Nuclear.FccContinuumPressureRadius
