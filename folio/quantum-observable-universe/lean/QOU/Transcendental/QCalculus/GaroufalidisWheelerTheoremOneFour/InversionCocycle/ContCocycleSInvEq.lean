/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.InversionCocycle.ContCocycleSEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `contCocycleSInv_eq`

The cocycle of `S` and its inverse as matrices of shifts of the scalar functions.

Archimedean step: T3 `contCocycleSInv_eq`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem contCocycleSInv_eq {z τ : ℂ} {p : Param n} (h : 0 < τ.im) (hr : RegularStrip z p τ) (hE : PrefactorNonzero z p τ) : contCocycleSInv z p τ = cocycleSInv z p τ := by
  have h0 := im_swapPeriods h
  have h' := dual_im h
  rw [cocycleSInv, inverse_eq_of_mul_eq_one (wronskCont_inv h' (hr.sw h0) (hE.sw h hr)), ← mul_assoc, contCocycleSInv]
  congr 1
  rw [wronskCont, mul_assoc (normWronsk _ _ _ _), scale_mul, mul_assoc (normWronsk _ _ _ _), ← mul_assoc (scale _), scale_mul]
  refine ext_entry fun i l => ?_
  have e1 : z + (l : ℕ) + (i : ℕ) * τ = z + (((l : ℕ) : ℤ) : ℂ) + (i : ℕ) * τ := by push_cast; ring
  have hr' : RegularStrip (z + (l : ℕ) + (i : ℕ) * τ) p τ := by
    have := hr.shift (l : ℕ) (i : ℕ); convert this using 1
  have hE' : PrefactorNonzero (z + (l : ℕ) + (i : ℕ) * τ) p τ := fun j => by
    rw [e1, prefactor_shift h]
    exact mul_ne_zero (pow_ne_zero _ (div_ne_zero (e_ne_zero _) (b_ne τ p j))) (hE j)
  rw [entry_ofEntries, invScalar_eq h hr' hE', entry_mul]
  refine Finset.sum_congr rfl fun j _ => ?_
  have e2 : (z + (l : ℕ) + (i : ℕ) * τ) / τ = z / τ + ((i : ℕ) : ℤ) - (l : ℕ) * (-1 / τ) := by push_cast; field_simp; ring
  have e3 : e ((z + (l : ℕ) + (i : ℕ) * τ) / τ) = (e (-1 / τ) ^ (l : ℕ))⁻¹ * e (z / τ) := by
    rw [e2, e_sub, e_add, e_int, e_nat_mul]; field_simp
  have e4 : e (z + (l : ℕ) + (i : ℕ) * τ) = e τ ^ (i : ℕ) * e z := by
    rw [e1, e_add, e_add, e_int, e_nat_mul]; ring
  rw [e3, e4, e2, prefactor_shift' h', e1, prefactor_shift h, entry_scale_mul, normWronsk, dualWronsk, entry_ofEntries, entry_ofEntries]
  simp only [div_eq_mul_inv, mul_inv, inv_inv]
  ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
