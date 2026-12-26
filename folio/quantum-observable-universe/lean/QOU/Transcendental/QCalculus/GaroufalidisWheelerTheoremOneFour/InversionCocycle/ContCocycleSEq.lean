/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.InversionCocycle.PrefactorShiftPrime

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `contCocycleS_eq`

The cocycle of `S` and its inverse as matrices of shifts of the scalar functions.

Archimedean step: T3 `contCocycleS_eq`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem contCocycleS_eq {z τ : ℂ} {p : Param n} (h : 0 < τ.im) (hr : RegularStrip z p τ) (hE : PrefactorNonzero z p τ) : contCocycleS z p τ = cocycleS z p τ := by
  have h0 := im_swapPeriods h
  have h' := dual_im h
  rw [cocycleS, inverse_eq_of_mul_eq_one (wronskCont_inv h hr hE), ← mul_assoc, contCocycleS]
  congr 1
  rw [wronskCont, mul_assoc (normWronsk _ _ _ _), scale_mul, mul_assoc (normWronsk _ _ _ _), ← mul_assoc (scale _), scale_mul]
  refine ext_entry fun i l => ?_
  have e1 : z - (i : ℕ) - (l : ℕ) * τ = z + ((-(i : ℕ) : ℤ) : ℂ) - (l : ℕ) * τ := by push_cast; ring
  have hr' : RegularStrip (z - (i : ℕ) - (l : ℕ) * τ) p τ := by
    have := hr.shift (-(i : ℕ)) (-(l : ℕ)); convert this using 1; push_cast; ring
  have hE' : PrefactorNonzero (z - (i : ℕ) - (l : ℕ) * τ) p τ := fun j => by
    rw [e1, prefactor_shift' h]
    exact mul_ne_zero (inv_ne_zero (pow_ne_zero _ (div_ne_zero (e_ne_zero _) (b_ne τ p j)))) (hE j)
  rw [entry_ofEntries, cocycleScalar_eq h hr' hE', entry_mul]
  refine Finset.sum_congr rfl fun j _ => ?_
  have e2 : (z - (i : ℕ) - (l : ℕ) * τ) / τ = z / τ + ((-(l : ℕ) : ℤ) : ℂ) + (i : ℕ) * (-1 / τ) := by push_cast; field_simp; ring
  have e3 : e ((z - (i : ℕ) - (l : ℕ) * τ) / τ) = e (-1 / τ) ^ (i : ℕ) * e (z / τ) := by
    rw [e2, e_add, e_add, e_int, e_nat_mul]; ring
  have e4 : e (z - (i : ℕ) - (l : ℕ) * τ) = (e τ ^ (l : ℕ))⁻¹ * e z := by
    rw [e_sub, e_nat_mul, show z - (i : ℕ) = z - ((i : ℕ) : ℤ) by push_cast; rfl, e_sub, e_int, div_one, div_eq_inv_mul]
  rw [e3, e4, e2, prefactor_shift h', e1, prefactor_shift' h, entry_scale_mul, normWronsk, dualWronsk, entry_ofEntries, entry_ofEntries]
  simp only [div_eq_mul_inv, mul_inv, inv_inv]
  ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
