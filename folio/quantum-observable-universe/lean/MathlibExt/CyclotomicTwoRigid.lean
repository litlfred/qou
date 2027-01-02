import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic

/-!
# The second cyclotomic ring has no symmetry

The ring `ℤ[q]/Φ₂(q)` is `ℤ`, because `Φ₂ = q + 1` makes `q = −1`. So its only endomorphism is the
identity (`cyclotomic_two_endo_eq_id`). Hence a Galois character whose component at the prime `2`, at
the first level, is the action on `ℤ[q]/Φ₂(q)` is trivial there, whatever the Euler number of the
space is. This refutes the Euler form of the motivic perpetual obstruction at `p = 2`, `k = 1`.
-/

set_option autoImplicit false

open Polynomial

namespace MathlibExt

/-- In `R[q]/Φ₂(q)` the variable is `−1`. -/
theorem cyclotomic_two_root (R : Type*) [CommRing R] :
    AdjoinRoot.root (cyclotomic 2 R) = -1 := by
  have h := AdjoinRoot.eval₂_root (cyclotomic 2 R)
  have h2 : ∀ f : R[X], f = X + 1 → ∀ x : AdjoinRoot (cyclotomic 2 R),
      f.eval₂ (AdjoinRoot.of (cyclotomic 2 R)) x = x + 1 := by
    rintro f rfl x
    rw [eval₂_add, eval₂_X, eval₂_one]
  rw [h2 _ (cyclotomic_two R)] at h
  exact eq_neg_of_add_eq_zero_left h

/-- **Every endomorphism of `R[q]/Φ₂(q)` is the identity.** -/
theorem cyclotomic_two_endo_eq_id (R : Type*) [CommRing R]
    (f : AdjoinRoot (cyclotomic 2 R) →ₐ[R] AdjoinRoot (cyclotomic 2 R)) :
    f = AlgHom.id R _ := by
  apply AdjoinRoot.algHom_ext
  rw [AlgHom.id_apply, cyclotomic_two_root, map_neg, map_one]

end MathlibExt
