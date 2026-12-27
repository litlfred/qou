/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.GAlgebraNoetherian
import Mathlib.Data.Finsupp.MonomialOrder.DegLex

/-!
# Helpers for checking the G-algebra relations

* `GAlgebra.smul_mono_mem_Flt`: a multiple of an ordered monomial strictly below `d` lies in the
  span below `d`.
* `GAlgebra.degLex_single_lt`: in the degree-lexicographic order a single generator lies below
  every product of two generators, so any correction term of degree `≤ 1` is lower.
-/

set_option autoImplicit false

namespace GAlgebra

open Finsupp

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] {n : ℕ}

theorem smul_mono_mem_Flt (x : Fin n → A) (ord : MonomialOrder (Fin n)) (r : R)
    {p d : Fin n →₀ ℕ} (h : ord.toSyn p < ord.toSyn d) : r • mono x p ∈ Flt (R := R) x ord d :=
  Submodule.smul_mem _ r (Submodule.subset_span ⟨p, h, rfl⟩)

theorem degLex_single_lt (a i j : Fin n) :
    (MonomialOrder.degLex).toSyn (single a 1) <
      (MonomialOrder.degLex).toSyn (single i 1 + single j 1) := by
  rw [MonomialOrder.degLex_lt_iff, Finsupp.DegLex.lt_iff]
  left
  rw [ofDegLex_toDegLex, ofDegLex_toDegLex, Finsupp.degree_add, Finsupp.degree_single,
    Finsupp.degree_single, Finsupp.degree_single]
  omega

theorem degLex_zero_lt (i j : Fin n) :
    (MonomialOrder.degLex).toSyn (0 : Fin n →₀ ℕ) <
      (MonomialOrder.degLex).toSyn (single i 1 + single j 1) := by
  rw [MonomialOrder.degLex_lt_iff, Finsupp.DegLex.lt_iff]
  left
  rw [ofDegLex_toDegLex, ofDegLex_toDegLex, Finsupp.degree_add, Finsupp.degree_single,
    Finsupp.degree_single, Finsupp.degree_zero]
  omega

end GAlgebra
