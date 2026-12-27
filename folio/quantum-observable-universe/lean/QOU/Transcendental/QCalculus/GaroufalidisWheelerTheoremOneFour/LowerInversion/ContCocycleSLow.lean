/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerInversion.ContCocycleSInvLow

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `contCocycleS_low`

The continued cocycle of `S` on the lower half plane.

Archimedean step: T3 `contCocycleS_low`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

variable {n : ℕ}

theorem contCocycleS_low {z τ : ℂ} (h : τ.im < 0) {p : Param n} (hr : RegularStrip z p τ) (hE : PrefactorRegular z p τ) (hE' : PrefactorRegular (z / τ) (τ⁻¹ • p) (-1 / τ)) :
    contCocycleS z p τ = lowerWronsk (z / τ) (τ⁻¹ • p) (-1 / τ) * scale (fun j => (diagWeight τ⁻¹ j)⁻¹) * Ring.inverse (lowerWronsk z p τ) := by
  have h0 : τ ≠ 0 := by rintro rfl; simp at h
  have hi : 0 < (τ⁻¹).im := by rw [inv_im]; exact div_pos (by linarith) (normSq_pos.2 h0)
  have ho := inv_mul_cancel₀ h0
  have hu : RegularStrip (z / τ) (exchangedParam τ⁻¹ p) τ⁻¹ := by rw [div_eq_inv_mul]; exact hr.st ho
  have hEs : PrefactorRegular (z / τ) (exchangedParam τ⁻¹ p) τ⁻¹ := by rw [div_eq_inv_mul]; exact hE.st ho
  obtain ⟨d1, d2, d3, d4, d5, d6⟩ := up_data (z := z) h0 p
  have hk : nodeWeight (b (-1 / τ) (τ⁻¹ • p)) 0 ≠ 0 := kp0_ne (im_S_neg h) (hr.sw h0)
  rw [contCocycleS]
  refine swap_core (im_S_neg h) h (hr.sw h0) hE' hr hE _ fun i l => ?_
  have h2 := contCocycleS_eq hi hu (hEs.en hi hu)
  rw [cocycleS, d1, d2] at h2
  rw [← h2, contCocycleS, d3, Ring.inverse_mul_cancel_right _ _ (show IsUnit (inverseRat (z / τ) (τ⁻¹ • p) (-1 / τ)) from inverseRat_unit (im_S_neg h) (hr.sw h0)), entry_ofEntries, cocycleScalar_normIntegral, cocycleScalar_normIntegral]
  have h3 := normIntegral_exchangedParam h (z := dualArg τ p (z - (i : ℕ) - (l : ℕ) * τ)) (p := dualParam τ p) (by
    have := (hr.shift (-(i : ℕ)) (-(l : ℕ))).dual; convert this using 1; push_cast; ring)
  rw [h3, dualParam_exchangedParam ho, div_eq_inv_mul (dualArg τ p _), dualArg_exchangedParam ho, ← div_eq_inv_mul, show (z - (i : ℕ) - (l : ℕ) * τ) / τ = z / τ - (l : ℕ) - (i : ℕ) * τ⁻¹ by field_simp; ring,
    show nodeWeight (b τ⁻¹ (exchangedParam τ⁻¹ p)) 0 = nodeWeight (b (-1 / τ) (τ⁻¹ • p)) 0 by rw [d5, ← neg_S]; exact nodeWeight_inverseParam _ _ _]
  exact (show ∀ x y k : ℂ, k ≠ 0 → x * y = x / k * (k * y) from fun x y k hk => by field_simp) _ _ _ hk

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
