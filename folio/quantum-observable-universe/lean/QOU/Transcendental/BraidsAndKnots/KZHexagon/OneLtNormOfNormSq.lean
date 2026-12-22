import QOU.Transcendental.BraidsAndKnots.KZHexagon.NormLtOneOfNormSq

/-!
# `KZHexagon`, step 9 of 14: `one_lt_norm_of_normSq`

Split from `QOU.Transcendental.BraidsAndKnots.KZHexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 one_lt_norm_of_normSq
-/

namespace QOU.KZ.KZHexagon
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy
  _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Geometry

theorem one_lt_norm_of_normSq {a : ℂ} (h : 1 < Complex.normSq a) : 1 < ‖a‖ := by
  simpa using norm_lt_norm_of_normSq (a := 1) (by simpa using h)
end Geometry
end QOU.KZ.KZHexagon
