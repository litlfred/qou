/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SecondPrefactorIdentity.ResPhNe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `poleResidue_ne`

The second identity between the prefactors and the residues, and the Wronskian continued in `z`.

Archimedean step: T3 `poleResidue_ne`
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

theorem poleResidue_ne {τ z : ℂ} (h : 0 < τ.im) {p : Param n} (hp : OffResonant p τ) (j : Fin (n + 1)) : poleResidue z (shiftA p) (shiftB τ p) τ j ≠ 0 := by
  have hs : τ ∈ slitPlane := Or.inr h.ne'
  have g1 := GenericParam_of h hp
  have g2 := GenericParam_of (dual_im h) (hp.sw (im_swapPeriods h))
  have hG := pow_ne_zero 2 (faddeevPhi_strip_ne_zero hs (half_in hs).1 (half_in hs).2)
  have h1 := poleResidue_pair (z := z) h hp j
  intro h0
  rw [h0, zero_mul] at h1
  exact mul_ne_zero (mul_ne_zero (nodeWeight_ne g1 j) (nodeWeight_ne g2 j)) (mul_ne_zero (mul_ne_zero (pow_ne_zero 2 (resPh_ne hs)) hG) (e_ne_zero _)) h1.symm

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
