/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothHalfPlanes.SLow

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `contB_one`

The continued cocycle of every matrix, on both half planes.

Archimedean step: T3 `contB_one`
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

/-- a continuation of the cocycle of `γ` and of its inverse, from both half planes -/
structure ContBoth (γ : SL(2, ℤ)) (F F' : ℂ → Param n → ℂ → Module.End ℂ (Fin (n + 1) → ℂ)) : Prop extends CocycleCont γ F F' where
  lo : ∀ z p τ, τ.im < 0 → RegularPoint z p τ → PrefactorRegular z p τ → F z p τ = lowerCocycle γ z p τ
  lo' : ∀ z p τ, τ.im < 0 → RegularPoint z p τ → PrefactorRegular z p τ → F' z p τ = Ring.inverse (lowerCocycle γ z p τ)

theorem contB_one (γ : SL(2, ℤ)) (hc : γ 1 0 = 0) (hd : γ 1 1 = 1) : ContBoth (n := n) γ (fun _ _ _ => 1) (fun _ _ _ => 1) := by
  have key : ∀ z p τ, τ.im < 0 → RegularPoint z p τ → PrefactorRegular z p τ → lowerCocycle (n := n) γ z p τ = 1 := fun z p τ h hr hE => by
    have hj : jfac γ τ = 1 := by simp [jfac, hc, hd]
    have ha : γ 0 0 = 1 := by have := entries_det γ; rw [hc, hd] at this; simpa using this
    have h1 : actT γ τ = τ + (γ 0 1 : ℤ) := by rw [actT, hj, nfac, ha]; simp
    unfold lowerCocycle
    rw [hj, h1, div_one, inv_one, one_smul, lowerWronsk_add_int]
    simp only [one_zpow, scale_one, mul_one]
    exact Ring.mul_inverse_cancel _ (lowerWronsk_unit h hr.rp hE)
  exact ⟨cont_one γ hc hd, fun z p τ h hr hE => (key z p τ h hr hE).symm, fun z p τ h hr hE => by rw [key z p τ h hr hE, Ring.inverse_one]⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
