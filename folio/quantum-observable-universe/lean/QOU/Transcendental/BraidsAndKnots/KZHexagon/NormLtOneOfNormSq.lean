import QOU.Transcendental.BraidsAndKnots.KZHexagon.NormLtNormOfNormSq

/-!
# `KZHexagon`, step 8 of 14: `norm_lt_one_of_normSq`

Split from `QOU.Transcendental.BraidsAndKnots.KZHexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 norm_lt_one_of_normSq
-/

namespace QOU.KZ.KZHexagon
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy
  _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Geometry

theorem norm_lt_one_of_normSq {a : ℂ} (h : Complex.normSq a < 1) : ‖a‖ < 1 := by
  simpa using norm_lt_norm_of_normSq (b := 1) (by simpa using h)
end Geometry
end QOU.KZ.KZHexagon
