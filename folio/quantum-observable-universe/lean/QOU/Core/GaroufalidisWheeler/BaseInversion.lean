/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.QPochhammerThetaTerm
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# Inversion of the base of a finite q-Pochhammer symbol

`(x; q)_k = (Π_{l<k} (-q^l)) x^k (x⁻¹; q⁻¹)_k` for units of a commutative ring, and one factor taken out of
a product in a commutative monoid.

-- Ref: [garoufalidis-wheeler-modular] §3.2.
-/

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

open QOU.Core.QPochhammerThetaTerm (qPochFinRing)

/-- **Inversion of the base**: `(x; q)_k = (Π_{l<k} (-q^l)) x^k (x⁻¹; q⁻¹)_k` for units `x`, `q`. -/
theorem qPochFinRing_inv {R : Type*} [CommRing R] (x q : Rˣ) (k : ℕ) :
    qPochFinRing (x : R) q k = (∏ l ∈ Finset.range k, (-(q : R) ^ l)) * (x : R) ^ k * qPochFinRing ((x⁻¹ : Rˣ) : R) ((q⁻¹ : Rˣ) : R) k := by
  unfold qPochFinRing
  rw [← Finset.card_range k, ← Finset.prod_const, Finset.card_range, ← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun l _ => ?_
  have h1 : (x : R) * ((x⁻¹ : Rˣ) : R) = 1 := x.mul_inv
  have h2 : (q : R) ^ l * ((q⁻¹ : Rˣ) : R) ^ l = 1 := by rw [← mul_pow, q.mul_inv, one_pow]
  linear_combination -h1 - (x : R) * ((x⁻¹ : Rˣ) : R) * h2

/-- one factor of a product, taken out -/
theorem prod_ite_one {M κ : Type*} [CommMonoid M] [Fintype κ] [DecidableEq κ] (j : κ) (c : M) (f : κ → M) :
    ∏ k, (if k = j then c else f k) = c * ∏ k, if k = j then 1 else f k := by
  rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ j), ← Finset.mul_prod_erase Finset.univ (fun k => if k = j then 1 else f k) (Finset.mem_univ j), if_pos rfl, if_pos rfl, one_mul]
  congr 1
  exact Finset.prod_congr rfl fun k hk => by rw [if_neg (Finset.ne_of_mem_erase hk), if_neg (Finset.ne_of_mem_erase hk)]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
