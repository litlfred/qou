/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Assembly.AnAct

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
  · exact an_act γ (slitPlane_ne_zero hj) (h.an' _ _ _ (hs τ hj) (hr.act γ (slitPlane_ne_zero hj)) i j)
  · have h0 := slitPlane_ne_zero hj
    have := mero_shift (x := z) (c := 0) h0 (h.me' ((z + 0) / jfac γ τ) _ _ (hs τ hj) (res_act γ h0 hr) i j)
    simpa only [add_zero] using this
  · have hj := jfac_ne γ hτ
    rw [wronskCocycle_inv γ hτ hr hE]
    exact h.eq' _ _ _ (actT_im γ hτ) (hr.act γ hj) (hE.act γ hj)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
