/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Assembly.WronskCocycleInv

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `half_neg`

The modularity clause, for every matrix in `SL(2, ℤ)`.

Archimedean step: T3 `half_neg`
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

theorem half_neg {γ : SL(2, ℤ)} {F F' : ℂ → Param n → ℂ → Module.End ℂ (Fin (n + 1) → ℂ)} (h : CocycleCont γ⁻¹ F F') :
    HalfCont γ fun z p τ => F' (z / jfac γ τ) ((jfac γ τ)⁻¹ • p) (actT γ τ) := by
  have hs : ∀ τ, jfac γ τ ∈ slitPlane → jfac γ⁻¹ (actT γ τ) ∈ slitPlane := fun τ hτ => by
    have h1 := jfac_mul γ⁻¹ γ (slitPlane_ne_zero hτ)
    rw [inv_mul_cancel, show jfac (1 : SL(2, ℤ)) τ = 1 by simp [jfac]] at h1
    rw [eq_inv_of_mul_eq_one_left h1.symm]
    have h2 := normSq_pos.2 (slitPlane_ne_zero hτ)
    rcases hτ with h3 | h3
    · left; rw [inv_re]; exact div_pos h3 h2
    · right; rw [inv_im]; exact div_ne_zero (neg_ne_zero.2 h3) h2.ne'
  refine ⟨fun z p τ hj hr i j => ?_, fun z p τ hj hr i j => ?_, fun z p τ hτ hr hE => ?_⟩
  · have h0 := slitPlane_ne_zero hj
    have aj : AnalyticAt ℂ (fun x : PointSpace n => jfac γ x.2.2) (z, p, τ) := by
      unfold jfac; exact (analyticAt_const.mul (an_t _)).add analyticAt_const
    have an : AnalyticAt ℂ (fun x : PointSpace n => nfac γ x.2.2) (z, p, τ) := by
      unfold nfac; exact (analyticAt_const.mul (an_t _)).add analyticAt_const
    exact (h.an' _ _ _ (hs τ hj) (hr.act γ h0) i j).comp (φ := fun x : PointSpace n => (x.1 / jfac γ x.2.2, (jfac γ x.2.2)⁻¹ • x.2.1, actT γ x.2.2))
      (((an_z _).div aj h0).prod (((aj.inv h0).smul (analyticAt_fst.comp analyticAt_snd)).prod (an.div aj h0))) rfl
  · have h0 := slitPlane_ne_zero hj
    have := mero_shift (x := z) (c := 0) h0 (h.me' ((z + 0) / jfac γ τ) _ _ (hs τ hj) (res_act γ h0 hr) i j)
    simpa only [add_zero] using this
  · have hj := jfac_ne γ hτ
    rw [wronskCocycle_inv γ hτ hr hE]
    exact h.eq' _ _ _ (actT_im γ hτ) (hr.act γ hj) (hE.act γ hj)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
