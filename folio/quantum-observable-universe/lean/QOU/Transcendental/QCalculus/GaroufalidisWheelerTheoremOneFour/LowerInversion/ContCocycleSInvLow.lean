/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerInversion.CocycleScalarNormIntegral

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `contCocycleSInv_low`

The continued cocycle of `S` on the lower half plane.

Archimedean step: T3 `contCocycleSInv_low`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant)

variable {n : ℕ}

/-- the weight of the cocycle of `S` for `|q| > 1` -/
theorem contCocycleSInv_low {z τ : ℂ} (h : τ.im < 0) {p : Param n} (hr : RegularStrip z p τ) (hE : PrefactorRegular z p τ) (hE' : PrefactorRegular (z / τ) (τ⁻¹ • p) (-1 / τ)) :
    contCocycleSInv z p τ = lowerWronsk z p τ * scale (fun j => diagWeight τ⁻¹ j) * Ring.inverse (lowerWronsk (z / τ) (τ⁻¹ • p) (-1 / τ)) := by
  have h0 : τ ≠ 0 := by rintro rfl; simp at h
  have hi : 0 < (τ⁻¹).im := by rw [inv_im]; exact div_pos (by linarith) (normSq_pos.2 h0)
  have ho := inv_mul_cancel₀ h0
  have hu : RegularStrip (z / τ) (exchangedParam τ⁻¹ p) τ⁻¹ := by rw [div_eq_inv_mul]; exact hr.st ho
  have hEs : PrefactorRegular (z / τ) (exchangedParam τ⁻¹ p) τ⁻¹ := by rw [div_eq_inv_mul]; exact hE.st ho
  obtain ⟨d1, d2, d3, d4, d5, d6⟩ := up_data (z := z) h0 p
  have hk : nodeWeight (b τ p) 0 ≠ 0 := kp0_ne h hr
  rw [contCocycleSInv]
  refine swap_core h (im_S_neg h) hr hE (hr.sw h0) hE' _ fun i l => ?_
  have h2 := contCocycleSInv_eq hi hu (hEs.en hi hu)
  rw [cocycleSInv, d1, d2] at h2
  rw [← h2, contCocycleSInv, d4, Ring.inverse_mul_cancel_right _ _ (show IsUnit (inverseRat z p τ) from inverseRat_unit h hr), entry_ofEntries, invScalar_normIntegral, invScalar_normIntegral]
  have h3 := normIntegral_exchangedParam h (z := z + (l : ℕ) + (i : ℕ) * τ) (p := p) (by have := hr.shift (l : ℕ) (i : ℕ); simpa using this)
  rw [h3, show (z + (l : ℕ) + (i : ℕ) * τ) / τ = z / τ + (i : ℕ) + (l : ℕ) * τ⁻¹ by field_simp; ring,
    d6, show nodeWeight (b (-τ) (inverseParam τ p)) 0 = nodeWeight (b τ p) 0 from nodeWeight_inverseParam τ p 0]
  field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
