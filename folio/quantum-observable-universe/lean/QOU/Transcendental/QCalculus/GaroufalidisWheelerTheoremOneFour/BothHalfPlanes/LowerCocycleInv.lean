/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothHalfPlanes.ContBNat

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lowerCocycle_inv`

The continued cocycle of every matrix, on both half planes.

Archimedean step: T3 `lowerCocycle_inv`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle slash cutPlane entries_det jfac_mul actT_mul latticeTranslates)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant kappaU img IsModularOffResonant BothLoci)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta)

open scoped MatrixGroups

variable {n : ℕ}

theorem lowerCocycle_inv (γ : SL(2, ℤ)) {z τ : ℂ} {p : Param n} (h : τ.im < 0) (hr : RegularPoint z p τ) (hE : PrefactorRegular z p τ) :
    lowerCocycle γ z p τ = Ring.inverse (lowerCocycle γ⁻¹ (z / jfac γ τ) ((jfac γ τ)⁻¹ • p) (actT γ τ)) := by
  have hj := jfac_ne_low γ h
  have hi := actT_im_low γ h
  have r1 := hr.act γ hj
  have r2 := hE.act γ hj
  have h2 := lowerCocycle_mul γ⁻¹ γ (z := z) (p := p) hj (lowerWronsk_unit hi r1.rp r2)
  rw [inv_mul_cancel, ← (contB_one (n := n) (1 : SL(2, ℤ)) (by simp) (by simp)).lo z p τ h hr hE] at h2
  exact (inverse_eq_of_mul_eq_one h2.symm).symm

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
