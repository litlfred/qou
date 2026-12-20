import QOU.Transcendental.BraidsAndKnots.KZHexagon.RePosOfMemBallOne

/-!
# `KZHexagon`, step 6 of 14: `re_lt_one_of_mem_ball_zero`

Split from `QOU.Transcendental.BraidsAndKnots.KZHexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 re_lt_one_of_mem_ball_zero
-/

namespace QOU.KZ.KZHexagon
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy
  _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

theorem re_lt_one_of_mem_ball_zero {z : ℂ} (hz : z ∈ Metric.ball (0 : ℂ) 1) : z.re < 1 := by
  have h := (Complex.abs_re_le_norm z).trans_lt (by simpa using hz)
  linarith [(abs_lt.mp h).2]
end QOU.KZ.KZHexagon
