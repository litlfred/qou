/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleRelation.InvCocycleS

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `cont_one`

The cocycle relation, and the cocycles of the translations.

Archimedean step: T3 `cont_one`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle slash entries_det jfac_mul actT_mul)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b InLattice Resonant kappaU Bconst)

open scoped MatrixGroups

variable {n : ℕ}

/-- a continuation of the cocycle of `γ`, and of its inverse -/
structure CocycleCont (γ : SL(2, ℤ)) (F F' : ℂ → Param n → ℂ → Module.End ℂ (Fin (n + 1) → ℂ)) : Prop where
  an : ∀ z p τ, jfac γ τ ∈ slitPlane → RegularPoint z p τ → ∀ i j, MultiAnalytic (fun x : PointSpace n => entry (F x.1 x.2.1 x.2.2) i j) (z, p, τ)
  an' : ∀ z p τ, jfac γ τ ∈ slitPlane → RegularPoint z p τ → ∀ i j, MultiAnalytic (fun x : PointSpace n => entry (F' x.1 x.2.1 x.2.2) i j) (z, p, τ)
  me : ∀ z p τ, jfac γ τ ∈ slitPlane → τ ∉ Resonant p → ∀ i j, MeromorphicAt (fun y => entry (F y p τ) i j) z
  me' : ∀ z p τ, jfac γ τ ∈ slitPlane → τ ∉ Resonant p → ∀ i j, MeromorphicAt (fun y => entry (F' y p τ) i j) z
  eq : ∀ z p τ, 0 < τ.im → RegularPoint z p τ → PrefactorRegular z p τ → F z p τ = wronskCocycle γ z p τ
  eq' : ∀ z p τ, 0 < τ.im → RegularPoint z p τ → PrefactorRegular z p τ → F' z p τ = Ring.inverse (wronskCocycle γ z p τ)

/-- translations: the cocycle is trivial -/
theorem cont_one (γ : SL(2, ℤ)) (hc : γ 1 0 = 0) (hd : γ 1 1 = 1) : CocycleCont (n := n) γ (fun _ _ _ => 1) (fun _ _ _ => 1) := by
  have key : ∀ z p τ, 0 < τ.im → RegularPoint z p τ → PrefactorRegular z p τ → wronskCocycle (n := n) γ z p τ = 1 := fun z p τ h hr hE => by
    have hj : jfac γ τ = 1 := by simp [jfac, hc, hd]
    have ha : γ 0 0 = 1 := by have := entries_det γ; rw [hc, hd] at this; simpa using this
    have h1 : actT γ τ = τ + (γ 0 1 : ℤ) := by rw [actT, hj, nfac, ha]; simp
    unfold wronskCocycle
    rw [hj, h1, div_one, inv_one, one_smul, wronskCont_add_int]
    simp only [one_zpow, scale_one, mul_one]
    exact Ring.mul_inverse_cancel _ (wronskCont_det h hr.rp (hE.en h hr.rp))
  exact ⟨fun _ _ _ _ _ _ _ => MultiAnalytic.const _, fun _ _ _ _ _ _ _ => MultiAnalytic.const _, fun _ _ _ _ _ _ _ => MeromorphicAt.const _ _, fun _ _ _ _ _ _ _ => MeromorphicAt.const _ _,
    fun z p τ h hr hE => (key z p τ h hr hE).symm, fun z p τ h hr hE => by rw [key z p τ h hr hE, Ring.inverse_one]⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
