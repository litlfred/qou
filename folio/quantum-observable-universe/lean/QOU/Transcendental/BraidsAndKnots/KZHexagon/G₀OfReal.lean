import QOU.Transcendental.BraidsAndKnots.KZHexagon.CpowAOfReal

/-!
# `KZHexagon`, step 3 of 14: `G₀_ofReal`

Split from `QOU.Transcendental.BraidsAndKnots.KZHexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 G₀_ofReal
-/

namespace QOU.KZ.KZHexagon
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy
  _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

omit [CompleteSpace R] in
theorem G₀_ofReal (A : R) (H : ℕ → R) {t : ℝ} (ht : 0 < t) :
    KZComplex.G₀ A H t = AssociatorKZ.G₀ A H t := by
  simp only [KZComplex.G₀, AssociatorKZ.G₀, cseries_ofReal, cpowA_ofReal A ht]
end QOU.KZ.KZHexagon
