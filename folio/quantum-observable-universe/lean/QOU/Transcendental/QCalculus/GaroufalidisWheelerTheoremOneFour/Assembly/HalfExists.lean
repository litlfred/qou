/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Assembly.HalfNeg

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `half_exists`

The modularity clause, for every matrix in `SL(2, ℤ)`.

Archimedean step: T3 `half_exists`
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

theorem half_exists (γ : SL(2, ℤ)) (h : γ 1 0 = 0 → γ 1 1 = 1) : ∃ F, HalfCont (n := n) γ F := by
  rcases le_or_gt 0 (γ 1 0) with h0 | h0
  · obtain ⟨F, F', hF⟩ := cont_nat (n := n) (γ 1 0).toNat γ (by omega) fun h1 => h (by omega)
    exact ⟨F, hF.an, hF.me, hF.eq⟩
  · have e1 : γ⁻¹ 1 0 = -γ 1 0 := inv_entry γ
    obtain ⟨F, F', hF⟩ := cont_nat (n := n) (γ⁻¹ 1 0).toNat γ⁻¹ (by omega) fun h1 => by omega
    exact ⟨_, half_neg hF⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
