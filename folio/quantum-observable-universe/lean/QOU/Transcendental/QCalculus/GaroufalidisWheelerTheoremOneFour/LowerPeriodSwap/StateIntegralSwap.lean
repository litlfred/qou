/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ScalarFormulas.CocycleScalarEq
import QOU.Core.GaroufalidisWheeler.ExchangedParameters
import QOU.Core.GaroufalidisWheeler.LowerHalfPlane

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `stateIntegral_swap`

The state integral for `Im τ < 0`, by exchange of the periods.

Archimedean step: T3 `stateIntegral_swap`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

/-- **The state integral is symmetric** under exchange of the two periods. -/
theorem stateIntegral_swap {ι : Type*} [Fintype ι] [LinearOrder ι] {p : StateParam ι} (h : p.2.im ≠ 0) : stateIntegral p = p.2 * stateIntegral (swapPeriods p) := by
  have h0 : p.2 ≠ 0 := by rintro h0; rw [h0] at h; exact h rfl
  have hs : (swapPeriods p).2.im = -p.2.im / normSq p.2 := inv_im _
  have hN := normSq_pos.2 h0
  have h2 : swapPeriods (swapPeriods p) = p := by
    obtain ⟨⟨z, A, B⟩, τ⟩ := p
    simp only [swapPeriods, Prod.mk.injEq] at h0 ⊢
    refine ⟨⟨?_, ?_, ?_⟩, inv_inv _⟩
    · field_simp
    · funext i; field_simp
    · funext i; field_simp
  rcases lt_or_gt_of_ne h with h1 | h1
  · have h3 : 0 < (swapPeriods p).2.im := by rw [hs]; exact div_pos (by linarith) hN
    rw [stateIntegral_of_im h, stateIntegral_of_im h3.ne', splitIntegral, splitIntegral, if_neg (not_lt.2 h1.le), if_pos h3]
  · have h3 : (swapPeriods p).2.im < 0 := by rw [hs]; exact div_neg_of_neg_of_pos (by linarith) hN
    rw [stateIntegral_of_im h, stateIntegral_of_im h3.ne, splitIntegral, splitIntegral, if_pos h1, if_neg (not_lt.2 h3.le), Prod.mk.eta, h2, ← mul_assoc, show p.2 * (swapPeriods p).2 = 1 from mul_inv_cancel₀ h0, one_mul]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
