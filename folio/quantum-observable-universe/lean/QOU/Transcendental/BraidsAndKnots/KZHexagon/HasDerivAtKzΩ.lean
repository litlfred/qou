import QOU.Transcendental.BraidsAndKnots.KZHexagon.NormRhoLtOne

/-!
# `KZHexagon`, step 11 of 14: `hasDerivAt_kzΩ`

Split from `QOU.Transcendental.BraidsAndKnots.KZHexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_kzΩ
-/

namespace QOU.KZ.KZHexagon
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy
  _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Hexagon

omit [CompleteSpace R] in
theorem hasDerivAt_kzΩ (A B : R) {z : ℂ} (hz0 : z ≠ 0) (hz1 : z - 1 ≠ 0) :
    HasDerivAt (kzΩ A B) ((-(z ^ 2)⁻¹) • A + (-1 / (z - 1) ^ 2) • B) z := by
  have h1 := (hasDerivAt_inv hz0).smul_const A
  have h2 := (((hasDerivAt_id' z).sub_const (1 : ℂ)).inv hz1).smul_const B
  exact h1.add h2
end Hexagon
end QOU.KZ.KZHexagon
