/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SecondPrefactorIdentity.PoleResidueNe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `pre_two`

The second identity between the prefactors and the residues, and the Wronskian continued in `z`.

Archimedean step: T3 `pre_two`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant U ULocus fSol phi qPochFin wronskian)

open MathlibExt.QPochhammerTheta

variable {n : ℕ}

/-- **Second prefactor identity.** -/
theorem pre_two {τ z : ℂ} (h : 0 < τ.im) {p : Param n} (hp : OffResonant p τ) (hz : OffLattice z τ) (j : Fin (n + 1)) :
    prefactor j (z / τ) (τ⁻¹ • p) (-1 / τ) * nodeWeight (b τ p) j * poleResidue (dualArg τ p z) (shiftA (dualParam τ p)) (shiftB τ (dualParam τ p)) τ 0 =
      diagWeight τ j * poleResidue (dualArg τ p z) (shiftA (dualParam τ p)) (shiftB τ (dualParam τ p)) τ j * nodeWeight (b τ p) 0 * prefactor j z p τ := by
  have g2 := GenericParam_of (dual_im h) (hp.sw (im_swapPeriods h))
  have h1 := pre_one h hp hz j
  have h2 := poleResidue_pair (z := z) h hp j
  have h3 := poleResidue_pair (z := z) h hp 0
  refine mul_left_cancel₀ (mul_ne_zero (poleResidue_ne (z := z) h hp 0) (nodeWeight_ne g2 j)) ?_
  linear_combination (prefactor j (z / τ) (τ⁻¹ • p) (-1 / τ) * nodeWeight (b τ p) j * nodeWeight (b (-1 / τ) (τ⁻¹ • p)) j) * h3 -
    (poleResidue (dualArg τ p z) (shiftA (dualParam τ p)) (shiftB τ (dualParam τ p)) τ j * nodeWeight (b τ p) 0) * h1 -
      (nodeWeight (b (-1 / τ) (τ⁻¹ • p)) 0 * prefactor j (z / τ) (τ⁻¹ • p) (-1 / τ) * nodeWeight (b τ p) 0) * h2

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
