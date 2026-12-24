/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Assembly.WronskCocycleInv

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_act`

The modularity clause, for every matrix in `SL(2, ℤ)`.

Archimedean step: T3 `an_act`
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

/-- what the theorem needs of a continuation -/
structure HalfCont (γ : SL(2, ℤ)) (F : ℂ → Param n → ℂ → Module.End ℂ (Fin (n + 1) → ℂ)) : Prop where
  an : ∀ z p τ, jfac γ τ ∈ slitPlane → RegularPoint z p τ → ∀ i j, MultiAnalytic (fun x : PointSpace n => entry (F x.1 x.2.1 x.2.2) i j) (z, p, τ)
  me : ∀ z p τ, jfac γ τ ∈ slitPlane → τ ∉ Resonant p → ∀ i j, MeromorphicAt (fun y => entry (F y p τ) i j) z
  eq : ∀ z p τ, 0 < τ.im → RegularPoint z p τ → PrefactorRegular z p τ → F z p τ = wronskCocycle γ z p τ

/-- analyticity passes through the action of `γ` on `(z, p, τ)` -/
theorem an_act (γ : SL(2, ℤ)) {f : PointSpace n → ℂ} {z τ : ℂ} {p : Param n} (h0 : jfac γ τ ≠ 0)
    (h : MultiAnalytic f (z / jfac γ τ, (jfac γ τ)⁻¹ • p, actT γ τ)) :
    MultiAnalytic (fun x : PointSpace n => f (x.1 / jfac γ x.2.2, (jfac γ x.2.2)⁻¹ • x.2.1, actT γ x.2.2)) (z, p, τ) := by
  have aj : AnalyticAt ℂ (fun x : PointSpace n => jfac γ x.2.2) (z, p, τ) := by
    unfold jfac; exact (analyticAt_const.mul (an_t _)).add analyticAt_const
  have an : AnalyticAt ℂ (fun x : PointSpace n => nfac γ x.2.2) (z, p, τ) := by
    unfold nfac; exact (analyticAt_const.mul (an_t _)).add analyticAt_const
  exact h.comp (φ := fun x : PointSpace n => (x.1 / jfac γ x.2.2, (jfac γ x.2.2)⁻¹ • x.2.1, actT γ x.2.2))
    (((an_z _).div aj h0).prod (((aj.inv h0).smul (analyticAt_fst.comp analyticAt_snd)).prod (an.div aj h0))) rfl

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
