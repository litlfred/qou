import QOU.Transcendental.BraidsAndKnots.KZComplex.IsKZSolOnG₀
import QOU.Transcendental.BraidsAndKnots.AssociatorKZ
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# `KZComplex`, step 8 of 11: `isKZSolOn_G₁`

Split from `QOU.Transcendental.BraidsAndKnots.KZComplex` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isKZSolOn_G₁
-/


namespace QOU.KZ.KZComplex

open Set Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

section KZ


theorem isKZSolOn_G₁ (A B : R) (H : ℕ → R) (h0 : H 0 = 1) (hH : IsFormalGauge (kzM0 B A) H) :
    IsKZSolOn A B (G₁ B H) D₁ := by
  rintro z ⟨hz1, hz0⟩
  have hw := isKZSolOn_G₀ B A H h0 hH (1 - z) ⟨hz1, hz0⟩
  have hc : HasDerivAt (fun u : ℂ => 1 - u) (-1) z := by
    simpa using (hasDerivAt_id z).const_sub (1 : ℂ)
  have h := hw.scomp z hc
  unfold G₁
  convert h using 1
  all_goals try (funext z; rfl)
  rw [neg_one_smul, ← neg_mul]
  congr 1
  unfold kzΩ
  have h1 : (1 - z - 1) = -z := by ring
  have h2 : (1 - z) = -(z - 1) := by ring
  rw [h1, h2, inv_neg, inv_neg, neg_smul, neg_smul, neg_add, neg_neg, neg_neg, add_comm]


end KZ
end QOU.KZ.KZComplex
