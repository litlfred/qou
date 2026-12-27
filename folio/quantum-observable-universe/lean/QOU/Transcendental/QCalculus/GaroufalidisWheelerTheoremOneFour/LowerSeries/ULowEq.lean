/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerSeries.PrefactorLow

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ULow_eq`

The solutions for `|q| > 1` are the dual series at `q⁻¹`.

Archimedean step: T3 `ULow_eq`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst InLattice Resonant phi)

open MathlibExt.QPochhammerTheta

variable {n : ℕ}

/-- **The solution for `|q| > 1`** has the entries of `lowerWronsk` wherever its series converges. -/
theorem ULow_eq {z τ : ℂ} (h : τ.im < 0) {p : Param n} (hr : RegularStrip z p τ) (hE : PrefactorRegular z p τ) (i j : Fin (n + 1))
    (ht : ‖e (z + (i : ℕ) * τ) * ∏ i, a p i / b τ p i‖ < 1) : ULow z p τ i j = entry (lowerWronsk z p τ) i j := by
  have hr' : RegularStrip (z + (i : ℕ) * τ) p τ := by simpa using hr.shift 0 (i : ℕ)
  have e1 : ((e (-τ)) ^ (i : ℕ))⁻¹ * e z = e (z + (i : ℕ) * τ) := by rw [e_neg, inv_pow, inv_inv, e_add, e_nat_mul, mul_comm]
  have hb := b_ne τ p j
  have h0 := e_ne_zero τ
  show fSolLow j (z + (i : ℕ) * τ) p τ = _
  unfold fSolLow
  simp only
  rw [phi_low p ht, pre_low h hr' (hE.shift i), prefactor_low h, lowerWronsk, entry_mul_scale, entry_transp, dualWronsk, entry_ofEntries, e1, show nodeWeight (b (-τ) (inverseParam τ p)) j = nodeWeight (b τ p) j from nodeWeight_inverseParam τ p j, b_inverseParam, e_neg,
    show (e τ)⁻¹ / ((e τ ^ 2)⁻¹ * b τ p j) = e τ / b τ p j by field_simp]
  simp only [div_eq_mul_inv, mul_inv, inv_inv]
  ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
