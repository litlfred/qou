/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerPeriodSwap.PoleResidueExchangedParam

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `normIntegral_exchangedParam`

The state integral for `Im τ < 0`, by exchange of the periods.

Archimedean step: T3 `normIntegral_exchangedParam`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

/-- **The state integral on the lower half plane** is the one on the upper half plane at the exchanged periods. -/
theorem normIntegral_exchangedParam {z τ : ℂ} (h : τ.im < 0) {p : Param n} (hr : RegularStrip z p τ) : normIntegral z p τ = normIntegral (z / τ) (exchangedParam τ⁻¹ p) τ⁻¹ := by
  have h0 : τ ≠ 0 := by rintro rfl; simp at h
  have hi : 0 < (τ⁻¹).im := by rw [inv_im]; exact div_pos (by linarith) (normSq_pos.2 h0)
  have hr' : RegularStrip (z / τ) (exchangedParam τ⁻¹ p) τ⁻¹ := by rw [div_eq_inv_mul]; exact hr.st (inv_mul_cancel₀ h0)
  have hx := integralPoint_exchangedParam h0 z p
  have g1 := stateIntegral_eq_residueSum hi hr'
  have g2 : stateIntegral (swapPeriods (integralPoint z p τ)) = residueSum (swapPeriods (integralPoint z p τ)) := by
    have hi' : 0 < (swapPeriods (integralPoint z p τ)).2.im := hi
    rw [stateIntegral_of_im hi'.ne', splitIntegral, if_pos hi']
    refine upperIntegral_eq (p := swapPeriods (integralPoint z p τ)) hi fun hb => hr'.not_bad ?_
    rw [hx]; exact bad_shiftBoth _ hb
  rw [normIntegral, normIntegral, g1, stateIntegral_swap (show (integralPoint z p τ).2.im ≠ 0 from h.ne), g2, poleResidue_exchangedParam h.ne hr.nr, hx, residueSum_shiftBoth,
    show shiftA (exchangedParam τ⁻¹ p) = fun i => shiftA p i / τ + 2 * (τ⁻¹ - 1) from funext fun i => by rw [shiftA_exchangedParam, div_eq_inv_mul],
    show shiftB τ⁻¹ (exchangedParam τ⁻¹ p) = fun i => shiftB τ p i / τ + 2 * (τ⁻¹ - 1) from funext fun i => by rw [shiftB_exchangedParam (inv_mul_cancel₀ h0), div_eq_inv_mul], poleResidue_shiftBoth]
  rw [show (swapPeriods (integralPoint z p τ)).1.1 = z / τ from rfl, show (swapPeriods (integralPoint z p τ)).2 = τ⁻¹ from rfl, mul_div_mul_left _ _ (e_ne_zero _),
    show (integralPoint z p τ).2 = τ from rfl, mul_div_mul_left _ _ h0]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
