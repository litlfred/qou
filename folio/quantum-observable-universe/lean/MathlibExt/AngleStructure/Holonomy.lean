/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.AngleStructure.Triangulation
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring

/-!
# Two angle systems with the same dihedral angles and the same holonomy

Let `D` be the difference of two angle systems with the same dihedral angles and the same face sums, and
let `u` be a function on the sides whose sum over every closed gallery vanishes. Then `D` is orthogonal
to `u`: `2 ∑ D u = 0`. Rivin's uniqueness theorem follows from this with `u` the difference of the
logarithms of the sines.
-/

set_option autoImplicit false

namespace MathlibExt.AngleStructure.Triangulation

variable {F : Type*} (T : Triangulation F) {R : Type*} [CommRing R]

theorem IsDihedral.sub_glue {T : Triangulation F} {a b δ : F × ZMod 3 → R} (ha : T.IsDihedral a δ)
    (hb : T.IsDihedral b δ) (s : F × ZMod 3) : a (T.glue s) - b (T.glue s) = -(a s - b s) := by
  by_cases h : T.IsBoundary s
  · have h1 : a s = b s := (ha.boundary s h).symm.trans (hb.boundary s h)
    rw [show T.glue s = s from h, h1, sub_self, neg_zero]
  · have h1 := (ha.interior s h).symm.trans (hb.interior s h)
    linear_combination h1

theorem two_mul_sum_eq_zero [Fintype F] {D u : F × ZMod 3 → R}
    (hD : ∀ s, D (T.glue s) = -D s) (hface : ∀ f, ∑ i, D (f, i) = 0)
    (hu : ∀ f l, T.IsGallery f l f → T.along u l = 0) : 2 * ∑ s, D s * u s = 0 := by
  obtain ⟨p, hp⟩ := T.exists_potential hu
  have h1 : ∑ s : F × ZMod 3, D s * p s.1 = 0 := by
    rw [Fintype.sum_prod_type]
    exact Finset.sum_eq_zero fun f _ => by
      change ∑ i, D (f, i) * p f = 0
      rw [← Finset.sum_mul, hface, zero_mul]
  have h2 : ∑ s, D s * (u s + p s.1) = ∑ s, D s * u s := by
    simp only [mul_add, Finset.sum_add_distrib, h1, add_zero]
  have h3 : ∑ s, D s * (u s + p s.1) = -∑ s, D s * (u s + p s.1) := by
    calc ∑ s, D s * (u s + p s.1)
        = ∑ s, D (T.glue s) * (u (T.glue s) + p (T.glue s).1) :=
          (Fintype.sum_equiv (Function.Involutive.toPerm T.glue T.glue_glue) _ _ fun s => rfl).symm
      _ = -∑ s, D s * (u s + p s.1) := by
          rw [← Finset.sum_neg_distrib]
          exact Finset.sum_congr rfl fun s _ => by rw [hD, ← hp, neg_mul]
  rw [h2] at h3
  linear_combination h3

end MathlibExt.AngleStructure.Triangulation
