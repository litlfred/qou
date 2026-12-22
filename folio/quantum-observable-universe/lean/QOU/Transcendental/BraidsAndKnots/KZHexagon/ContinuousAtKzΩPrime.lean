import QOU.Transcendental.BraidsAndKnots.KZHexagon.HasDerivAtKzΩ

/-!
# `KZHexagon`, step 12 of 14: `continuousAt_kzΩ'`

Split from `QOU.Transcendental.BraidsAndKnots.KZHexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 continuousAt_kzΩ'
-/

namespace QOU.KZ.KZHexagon
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy
  _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Hexagon

omit [CompleteSpace R] in
theorem continuousAt_kzΩ' (A B : R) {z : ℂ} (hz0 : z ≠ 0) (hz1 : z - 1 ≠ 0) :
    ContinuousAt (fun w : ℂ => (-(w ^ 2)⁻¹) • A + (-1 / (w - 1) ^ 2) • B) z :=
  (((continuousAt_id.pow 2).inv₀ (pow_ne_zero 2 hz0)).neg.smul continuousAt_const).add
    ((continuousAt_const.div ((continuousAt_id.sub continuousAt_const).pow 2)
      (pow_ne_zero 2 hz1)).smul continuousAt_const)
end Hexagon
end QOU.KZ.KZHexagon
