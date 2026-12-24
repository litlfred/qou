import QOU.Transcendental.BraidsAndKnots.KZCorner.CommuteCpowA
import QOU.Transcendental.BraidsAndKnots.KZCorner

/-!
# `KZCorner`, step 4 of 9: `hasDerivAt_conj`

Split from `QOU.Transcendental.BraidsAndKnots.KZCorner` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_conj
-/

namespace QOU.KZ.KZCorner

open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy

variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

/-- `z ↦ z^X C z^{−X}` satisfies `z Φ' = [X, Φ]` on the slit plane. -/
theorem hasDerivAt_conj (X C : R) {z : ℂ} (hz : z ∈ Complex.slitPlane) :
    HasDerivAt (fun w => cpowA X w * C * cpowA (-X) w)
      (z⁻¹ • (X * (cpowA X z * C * cpowA (-X) z) - cpowA X z * C * cpowA (-X) z * X)) z := by
  have h := ((hasDerivAt_cpowA X hz).mul_const C).mul (hasDerivAt_cpowA (-X) hz)
  convert h using 1
  have hc : cpowA (-X) z * X = X * cpowA (-X) z := (commute_cpowA (Commute.refl X).neg_left z).eq
  rw [mul_assoc (cpowA X z * C), hc]
  simp only [sub_eq_add_neg, smul_add, smul_mul_assoc, mul_smul_comm, neg_mul, smul_neg,
    mul_neg, mul_assoc]

end QOU.KZ.KZCorner
