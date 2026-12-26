/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Assembly.WronskCocycleEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `wronskCocycle_inv`

The modularity clause, for every matrix in `SL(2, ℤ)`.

Archimedean step: T3 `wronskCocycle_inv`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle slash entries_det jfac_mul actT_mul cutPlane latticeTranslates)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric

open scoped MatrixGroups

open MathlibExt.QPochhammerTheta

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

variable {n : ℕ}

/-- the inverse matrix carries the inverse continuation -/
theorem wronskCocycle_inv (γ : SL(2, ℤ)) {z τ : ℂ} {p : Param n} (h : 0 < τ.im) (hr : RegularPoint z p τ) (hE : PrefactorRegular z p τ) :
    wronskCocycle γ z p τ = Ring.inverse (wronskCocycle γ⁻¹ (z / jfac γ τ) ((jfac γ τ)⁻¹ • p) (actT γ τ)) := by
  have hj := jfac_ne γ h
  have hi := actT_im γ h
  have r1 := hr.act γ hj
  have r2 := hE.act γ hj
  have h2 := wronskCocycle_mul γ⁻¹ γ (z := z) (p := p) hj (wronskCont_det hi r1.rp (r2.en hi r1.rp))
  rw [inv_mul_cancel, ← (cont_one (n := n) (1 : SL(2, ℤ)) (by simp) (by simp)).eq z p τ h hr hE] at h2
  exact (inverse_eq_of_mul_eq_one h2.symm).symm

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
