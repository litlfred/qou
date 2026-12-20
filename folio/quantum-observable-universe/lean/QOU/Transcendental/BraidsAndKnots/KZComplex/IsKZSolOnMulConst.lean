import QOU.Transcendental.BraidsAndKnots.KZComplex.IsKZSolOnG₁
import QOU.Transcendental.BraidsAndKnots.AssociatorKZ
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# `KZComplex`, step 9 of 11: `IsKZSolOn.mul_const`

Split from `QOU.Transcendental.BraidsAndKnots.KZComplex` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 IsKZSolOn.mul_const
-/


namespace QOU.KZ.KZComplex

open Set Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

section KZ


omit [CompleteSpace R] in
theorem IsKZSolOn.mul_const {A B : R} {G : ℂ → R} {U : Set ℂ} (hG : IsKZSolOn A B G U) (c : R) :
    IsKZSolOn A B (fun z => G z * c) U :=
  fun z hz => by simpa [mul_assoc] using (hG z hz).mul_const c

end KZ


end QOU.KZ.KZComplex
