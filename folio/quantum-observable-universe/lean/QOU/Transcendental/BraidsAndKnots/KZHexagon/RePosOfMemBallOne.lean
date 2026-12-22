import QOU.Transcendental.BraidsAndKnots.KZHexagon.G₁OfReal

/-!
# `KZHexagon`, step 5 of 14: `re_pos_of_mem_ball_one`

Split from `QOU.Transcendental.BraidsAndKnots.KZHexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 re_pos_of_mem_ball_one
-/

namespace QOU.KZ.KZHexagon
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy
  _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

theorem re_pos_of_mem_ball_one {z : ℂ} (hz : z ∈ Metric.ball (1 : ℂ) 1) : 0 < z.re := by
  have h := (Complex.abs_re_le_norm (z - 1)).trans_lt (by simpa [dist_eq_norm] using hz)
  simp at h; linarith [(abs_lt.mp h).1]
end QOU.KZ.KZHexagon
