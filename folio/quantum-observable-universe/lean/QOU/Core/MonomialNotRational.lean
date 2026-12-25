/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Group.Pi.Basic
import Mathlib.Algebra.Group.Prod

/-!
# No monomial in algebraically independent elements is a scalar

`QOU.Core.monomial_ne_algebraMap`: if no polynomial relation with coefficients in a commutative ring
`R` holds between `x, y, z` in an `R`-algebra, then no monomial `xᵃ yᵇ zᶜ` other than `1` lies in the
image of `R`.
-/

set_option autoImplicit false

namespace QOU.Core

theorem monomial_ne_algebraMap {R K : Type*} [CommRing R] [Nontrivial R] [CommRing K] [Algebra R K]
    {x y z : K}
    (H : ∀ (S : Finset (ℕ × ℕ × ℕ)) (f : ℕ × ℕ × ℕ → R), (∀ e, e ∉ S → f e = 0) →
      (S.sum fun e => algebraMap R K (f e) * x ^ e.1 * y ^ e.2.1 * z ^ e.2.2) = 0 → ∀ e, f e = 0)
    {e : ℕ × ℕ × ℕ} (he : e ≠ 0) (r : R) :
    algebraMap R K r ≠ x ^ e.1 * y ^ e.2.1 * z ^ e.2.2 := by
  intro hr
  have h := H {e, 0} (Pi.single e 1 - Pi.single 0 r)
    (fun d hd => by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hd
      simp [hd.1, hd.2])
    (by rw [Finset.sum_pair he]; simp [he, he.symm, hr, mul_assoc]) e
  simp [he] at h

end QOU.Core
