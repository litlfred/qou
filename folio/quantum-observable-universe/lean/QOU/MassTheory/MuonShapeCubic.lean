/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.FieldTheory.Minpoly.Field
import Mathlib.Algebra.Polynomial.Eval.Irreducible
import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.Polynomial.SpecificDegree
import Mathlib.RingTheory.Polynomial.GaussLemma
import Mathlib.RingTheory.Polynomial.RationalRoot

/-!
# The cubic of the muon shapes

The shapes of the bundle `R⁴L` lie in the field of a root of `s³ − 6s² + 8s − 4`. The cubic has no root modulo 3, so it is irreducible over
the rational numbers and all its roots have the same minimal polynomial.

* `cubic_irreducible`, `minpoly_eq`: the cubic is the minimal polynomial of each of its roots.
-/

namespace QOU.MassTheory.MuonShapeCubic

open Polynomial

noncomputable section

/-- The cubic of the muon bundle. -/
def cubic : ℤ[X] := X ^ 3 - 6 * X ^ 2 + 8 * X - 4

theorem cubic_eq : cubic = C 1 * X ^ 3 + C (-6) * X ^ 2 + C 8 * X + C (-4) := by
  simp only [cubic, map_neg, map_one, map_ofNat]; ring

theorem cubic_monic : cubic.Monic := by
  rw [cubic_eq, Monic, leadingCoeff_cubic one_ne_zero]

/-- The cubic has no root modulo 3. -/
theorem no_root_mod_three : ∀ x : ZMod 3, x ^ 3 - 6 * x ^ 2 + 8 * x - 4 ≠ 0 := by decide

theorem cubic_irreducible : Irreducible (cubic.map (Int.castRingHom ℚ)) := by
  refine (Monic.irreducible_iff_irreducible_map_fraction_map (K := ℚ) cubic_monic).1 ?_
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  refine Monic.irreducible_of_irreducible_map (Int.castRingHom (ZMod 3)) cubic cubic_monic ?_
  have hd : (cubic.map (Int.castRingHom (ZMod 3))).natDegree = 3 := by
    rw [cubic_monic.natDegree_map, cubic_eq, natDegree_cubic one_ne_zero]
  refine (irreducible_iff_roots_eq_zero_of_degree_le_three (by rw [hd]; decide) (by rw [hd])).2 (Multiset.eq_zero_of_forall_notMem fun x hx0 => ?_)
  have hx := (mem_roots'.1 hx0).2
  clear hx0
  rw [IsRoot, eval_map, cubic] at hx
  simp only [eval₂_sub, eval₂_add, eval₂_mul, eval₂_pow, eval₂_X, eval₂_ofNat] at hx
  exact no_root_mod_three x hx

theorem minpoly_eq {L : Type*} [CommRing L] [Nontrivial L] [Algebra ℚ L] {s : L} (hs : s ^ 3 - 6 * s ^ 2 + 8 * s - 4 = 0) :
    minpoly ℚ s = cubic.map (Int.castRingHom ℚ) := by
  refine (minpoly.eq_of_irreducible_of_monic cubic_irreducible ?_ (cubic_monic.map _)).symm
  simpa [cubic, aeval_def] using hs

end

end QOU.MassTheory.MuonShapeCubic
