/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothHalfPlanes.LowerCocycleInv

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `half_both`

The continued cocycle of every matrix, on both half planes.

Archimedean step: T3 `half_both`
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

/-- **The continuation from both half planes**, for every `γ` with `d = 1` when `c = 0`. -/
theorem half_both (γ : SL(2, ℤ)) (h : γ 1 0 = 0 → γ 1 1 = 1) : ∃ F, HalfCont (n := n) γ F ∧
    ∀ z p τ, τ.im < 0 → RegularPoint z p τ → PrefactorRegular z p τ → F z p τ = lowerCocycle γ z p τ := by
  rcases le_or_gt 0 (γ 1 0) with h0 | h0
  · obtain ⟨F, F', hF⟩ := contB_nat (n := n) (γ 1 0).toNat γ (by omega) fun h1 => h (by omega)
    exact ⟨F, ⟨hF.an, hF.me, hF.eq⟩, hF.lo⟩
  · have e1 : γ⁻¹ 1 0 = -γ 1 0 := inv_entry γ
    obtain ⟨F, F', hF⟩ := contB_nat (n := n) (γ⁻¹ 1 0).toNat γ⁻¹ (by omega) fun h1 => by omega
    refine ⟨_, half_neg hF.1, fun z p τ hτ hr hE => ?_⟩
    have hj := jfac_ne_low γ hτ
    rw [lowerCocycle_inv γ hτ hr hE]
    exact hF.lo' _ _ _ (actT_im_low γ hτ) (hr.act γ hj) (hE.act γ hj)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
