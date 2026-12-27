/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothHalfPlanes.HalfOff

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `half_cut`

The continued cocycle of every matrix, on both half planes.

Archimedean step: T3 `half_cut`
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

/-- the continuation on the cut plane, for every `γ` -/
theorem half_cut (γ : SL(2, ℤ)) : ∃ F : ℂ → Param n → ℂ → Module.End ℂ (Fin (n + 1) → ℂ),
    (∀ z p, ∀ τ ∈ cutPlane γ, RegularPoint z p τ → ∀ i j, MultiAnalytic (fun x : PointSpace n => entry (F x.1 x.2.1 x.2.2) i j) (z, p, τ)) ∧
    (∀ z p, ∀ τ ∈ cutPlane γ, τ ∉ Resonant p → ∀ i j, MeromorphicAt (fun y => entry (F y p τ) i j) z) ∧
    (∀ z p τ, 0 < τ.im → RegularPoint z p τ → PrefactorRegular z p τ → F z p τ = wronskCocycle γ z p τ) ∧
    ∀ z p τ, τ.im < 0 → RegularPoint z p τ → PrefactorRegular z p τ → F z p τ = lowerCocycle γ z p τ := by
  by_cases h : γ 1 0 = 0
  · obtain ⟨F, h1, h2, h3⟩ := half_off (n := n) γ h
    have hc : ∀ τ ∈ cutPlane γ, τ.im ≠ 0 := fun τ hτ => by simpa [cutPlane, h] using hτ
    exact ⟨F, fun z p τ hτ => h1 z p τ (hc τ hτ), fun z p τ hτ => h2 z p τ (hc τ hτ), h3⟩
  · obtain ⟨F, hF, hL⟩ := half_both (n := n) γ fun h0 => absurd h0 h
    exact ⟨F, fun z p τ hτ => hF.an z p τ (cut_slit (fun h0 => absurd h0 h) hτ), fun z p τ hτ => hF.me z p τ (cut_slit (fun h0 => absurd h0 h) hτ), hF.eq, hL⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
