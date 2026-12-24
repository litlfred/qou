import QOU.Transcendental.BraidsAndKnots.KZComplex.HasDerivAtCpowA
import QOU.Transcendental.BraidsAndKnots.AssociatorKZ
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# `KZComplex`, step 4 of 11: `isUnit_cpowA`

Split from `QOU.Transcendental.BraidsAndKnots.KZComplex` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isUnit_cpowA
-/


namespace QOU.KZ.KZComplex

open Set Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]


theorem isUnit_cpowA (A : R) (z : ℂ) : IsUnit (cpowA A z) := NormedSpace.isUnit_exp ℂ _


end QOU.KZ.KZComplex
