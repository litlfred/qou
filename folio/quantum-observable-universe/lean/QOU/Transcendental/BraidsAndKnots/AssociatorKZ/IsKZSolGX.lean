import QOU.Transcendental.BraidsAndKnots.AssociatorKZ.IsKZSolG

/-!
# `AssociatorKZ`, step 2 of 13: `isKZSol_G₁`

Split from `QOU.Transcendental.BraidsAndKnots.AssociatorKZ` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.AssociatorKZ`. Names and namespaces are unchanged.

Archimedean step: `isKZSol_G₁`
-/

set_option autoImplicit false

namespace QOU.KZ.AssociatorKZ
open Set QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

theorem isKZSol_G₁ (A B : R) (H₁ : ℕ → R) (h0 : H₁ 0 = 1)
    (hH : IsFormalGauge (kzM0 B A) H₁) : IsKZSol A B (G₁ B H₁) := by
  intro t ht
  have hw := kz_hasDerivAt B A H₁ h0 hH (t := 1 - t) (by linarith [ht.2]) (by linarith [ht.1])
  have hc : HasDerivAt (fun u : ℝ => 1 - u) (-1) t := by
    simpa using (hasDerivAt_id t).const_sub (1 : ℝ)
  have h := hw.scomp t hc
  unfold G₁
  convert h using 1
  case e'_8 => rfl
  rw [neg_one_smul, ← neg_mul]
  congr 1
  unfold kzΩ
  have h1 : (1 - t - 1) = -t := by ring
  have h2 : (1 - t) = -(t - 1) := by ring
  rw [h1, h2, inv_neg, inv_neg, neg_smul, neg_smul, neg_add, neg_neg, neg_neg, add_comm]

end QOU.KZ.AssociatorKZ
