import QOU.Transcendental.BraidsAndKnots.KZHexagon.ReLtOneOfMemBallZero

/-!
# `KZHexagon`, step 7 of 14: `norm_lt_norm_of_normSq`

Split from `QOU.Transcendental.BraidsAndKnots.KZHexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 norm_lt_norm_of_normSq
-/

namespace QOU.KZ.KZHexagon
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy
  _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

/-! ### Geometry of the Möbius rotation near `e^{iπ/3}` -/

section Geometry

theorem norm_lt_norm_of_normSq {a b : ℂ} (h : Complex.normSq a < Complex.normSq b) : ‖a‖ < ‖b‖ := by
  rw [← sq_lt_sq₀ (norm_nonneg _) (norm_nonneg _), Complex.sq_norm, Complex.sq_norm]; exact h
end Geometry
end QOU.KZ.KZHexagon
