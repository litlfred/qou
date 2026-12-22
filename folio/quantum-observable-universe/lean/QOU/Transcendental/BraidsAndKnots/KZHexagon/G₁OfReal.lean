import QOU.Transcendental.BraidsAndKnots.KZHexagon.G₀OfReal

/-!
# `KZHexagon`, step 4 of 14: `G₁_ofReal`

Split from `QOU.Transcendental.BraidsAndKnots.KZHexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 G₁_ofReal
-/

namespace QOU.KZ.KZHexagon
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy
  _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

omit [CompleteSpace R] in
theorem G₁_ofReal (B : R) (H : ℕ → R) {t : ℝ} (ht : t < 1) :
    KZComplex.G₁ B H t = AssociatorKZ.G₁ B H t := by
  have h : (1 : ℂ) - t = ((1 - t : ℝ) : ℂ) := by push_cast; ring
  simp only [KZComplex.G₁, AssociatorKZ.G₁, h, cseries_ofReal, cpowA_ofReal B (sub_pos.mpr ht)]
end QOU.KZ.KZHexagon
