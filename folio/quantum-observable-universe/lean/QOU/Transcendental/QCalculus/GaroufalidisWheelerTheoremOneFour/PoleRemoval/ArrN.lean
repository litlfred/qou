/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleRemoval.AnPoleKiller

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `arrN`

The product that removes the first poles in `z`.

Archimedean step: T3 `arrN`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- the poles in `z` that `poleKiller N` does not remove, and the poles in the parameters -/
def TruePoleN (N : ℕ) : PlaneIdx ι → Prop
  | .inl (.inl _, _, _) => False
  | .inl (.inr false, m, n) => m ≤ 0 ∧ n ≤ 0 ∧ (m < -N ∨ n < -N)
  | .inl (.inr true, m, n) => 0 ≤ m ∧ 0 ≤ n ∧ ((N : ℤ) < m ∨ (N : ℤ) < n)
  | .inr _ => True

theorem arrN [Nonempty ι] (N : ℕ) : Arrangement (UpperPart ι) planeMap planeConst (TruePoleN (ι := ι) N) := by
  refine ⟨arr.open', arr.fin, arr.loc, fun k _ => planeMap_ne k, fun x hx k k' h1 h2 hk hk' hne a ha => ?_⟩
  obtain ⟨f', hf'⟩ : ∃ f, planeForm k' = .inl f := by
    rcases k' with k | k
    · exact ⟨k.1, rfl⟩
    · exact absurd trivial hk'
  have hff : planeForm k ≠ .inl f' := fun h => hne (same_planeForm (show 0 < x.2.im from hx).ne' h1 h2 (h.trans hf'.symm))
  obtain ⟨v, h3, h4⟩ := indep f' (planeForm k) hff
  have := DFunLike.congr_fun ha (v, 0)
  rw [ContinuousLinearMap.smul_apply, planeMap_apply, planeMap_apply, hf'] at this
  simp only [h3, mul_zero, sub_zero, smul_zero] at this
  exact h4 this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
