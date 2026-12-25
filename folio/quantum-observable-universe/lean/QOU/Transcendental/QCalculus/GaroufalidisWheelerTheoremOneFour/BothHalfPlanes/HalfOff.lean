/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothHalfPlanes.HalfBoth

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `half_off`

The continued cocycle of every matrix, on both half planes.

Archimedean step: T3 `half_off`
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

/-- **OffPoles the real axis no condition on `γ` is needed**: `γ` is a product of two matrices with nonzero lower left entry, and the
two continuations multiply. -/
theorem half_off (γ : SL(2, ℤ)) (h : γ 1 0 = 0) : ∃ F : ℂ → Param n → ℂ → Module.End ℂ (Fin (n + 1) → ℂ),
    (∀ z p τ, τ.im ≠ 0 → RegularPoint z p τ → ∀ i j, MultiAnalytic (fun x : PointSpace n => entry (F x.1 x.2.1 x.2.2) i j) (z, p, τ)) ∧
    (∀ z p τ, τ.im ≠ 0 → τ ∉ Resonant p → ∀ i j, MeromorphicAt (fun y => entry (F y p τ) i j) z) ∧
    (∀ z p τ, 0 < τ.im → RegularPoint z p τ → PrefactorRegular z p τ → F z p τ = wronskCocycle γ z p τ) ∧
    ∀ z p τ, τ.im < 0 → RegularPoint z p τ → PrefactorRegular z p τ → F z p τ = lowerCocycle γ z p τ := by
  obtain ⟨k1, k2, k3, k4⟩ := invShift_entries 0
  set γ' : SL(2, ℤ) := γ * (invShift 0)⁻¹
  have hg : γ' * invShift 0 = γ := inv_mul_cancel_right _ _
  have c0 : (invShift 0 : SL(2, ℤ)) 1 0 ≠ 0 := by rw [k3]; exact one_ne_zero
  have c1 : γ' 1 0 ≠ 0 := fun h0 => by
    have q1 := mul_entries γ' (invShift 0) 1 0
    have q2 := entries_det γ'
    rw [hg, h, h0, k3, zero_mul, zero_add, mul_one] at q1
    rw [h0, ← q1] at q2; simp at q2
  obtain ⟨F, hF, hL⟩ := half_both (n := n) γ' fun h0 => absurd h0 c1
  obtain ⟨G, hG, hM⟩ := half_both (n := n) (invShift 0) fun h0 => absurd h0 c0
  have sl : ∀ σ : SL(2, ℤ), σ 1 0 ≠ 0 → ∀ τ : ℂ, τ.im ≠ 0 → jfac σ τ ∈ slitPlane := fun σ hσ τ hτ => by
    right; rw [show (jfac σ τ).im = σ 1 0 * τ.im by simp [jfac]]
    exact mul_ne_zero (Int.cast_ne_zero.2 hσ) hτ
  have im : ∀ τ : ℂ, τ.im ≠ 0 → (actT (invShift 0) τ).im ≠ 0 := fun τ hτ => by
    rcases lt_or_gt_of_ne hτ with h1 | h1
    · exact (actT_im_low _ h1).ne
    · exact (actT_im _ h1).ne'
  refine ⟨fun z p τ => F (z / jfac (invShift 0) τ) ((jfac (invShift 0) τ)⁻¹ • p) (actT (invShift 0) τ) * G z p τ, fun z p τ hτ hr i j => ?_,
    fun z p τ hτ hr i j => ?_, fun z p τ hτ hr hE => ?_, fun z p τ hτ hr hE => ?_⟩
  · have formShift := sl _ c0 τ hτ
    have hj := slitPlane_ne_zero formShift
    simp only [entry_mul]
    exact MultiAnalytic.sum _ fun l _ => (an_act (f := fun x => entry (F x.1 x.2.1 x.2.2) i l) (invShift 0) hj (hF.an _ _ _ (sl _ c1 _ (im τ hτ)) (hr.act _ hj) i l)).mul
      (hG.an z p τ formShift hr l j)
  · have formShift := sl _ c0 τ hτ
    have hj := slitPlane_ne_zero formShift
    refine mero_mul (fun i j => ?_) (hG.me z p τ formShift hr) i j
    have := mero_shift (x := z) (c := 0) hj (hF.me ((z + 0) / jfac (invShift 0) τ) _ _ (sl _ c1 _ (im τ hτ)) (res_act _ hj hr) i j)
    simpa only [add_zero] using this
  · have hj := jfac_ne (invShift 0) hτ
    have hi := actT_im (invShift 0) hτ
    have r1 := hr.act (invShift 0) hj
    have r2 := hE.act (invShift 0) hj
    show F _ _ _ * G z p τ = _; rw [hF.eq _ _ _ hi r1 r2, hG.eq z p τ hτ hr hE, ← wronskCocycle_mul γ' (invShift 0) hj (wronskCont_det hi r1.rp (r2.en hi r1.rp)), hg]
  · have hj := jfac_ne_low (invShift 0) hτ
    have hi := actT_im_low (invShift 0) hτ
    have r1 := hr.act (invShift 0) hj
    have r2 := hE.act (invShift 0) hj
    show F _ _ _ * G z p τ = _; rw [hL _ _ _ hi r1 r2, hM z p τ hτ hr hE, ← lowerCocycle_mul γ' (invShift 0) hj (lowerWronsk_unit hi r1.rp r2), hg]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
