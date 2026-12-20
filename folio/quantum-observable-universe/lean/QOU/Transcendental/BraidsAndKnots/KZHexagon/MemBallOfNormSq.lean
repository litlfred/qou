import QOU.Transcendental.BraidsAndKnots.KZHexagon.ContinuousAtKzΩPrime

/-!
# `KZHexagon`, step 13 of 14: `mem_ball_of_normSq`

Split from `QOU.Transcendental.BraidsAndKnots.KZHexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 mem_ball_of_normSq
-/

namespace QOU.KZ.KZHexagon
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy
  _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Hexagon

theorem mem_ball_of_normSq {z c : ℂ} (h : Complex.normSq (z - c) < 1) : z ∈ Metric.ball c 1 := by
  rw [Metric.mem_ball, dist_eq_norm]; exact norm_lt_one_of_normSq h
end Hexagon
end QOU.KZ.KZHexagon
