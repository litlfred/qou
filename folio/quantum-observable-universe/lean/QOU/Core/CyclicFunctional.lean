/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Algebra.Defs
import Mathlib.Tactic.Module

set_option autoImplicit false

/-!
# Cyclic functionals: conjugation invariance and the affine square

Basis-free statements behind several matrix trace identities (Matrix-to-End strangler,
`skills/local/matrix-to-end.md`, cases 1 and 2). `τ` is any functional with
`τ (a * b) = τ (b * a)`: a matrix trace, `LinearMap.trace R M` on `Module.End R M`, a
categorical trace. Nothing here uses a basis, a field or a rank.
-/

namespace QOU.Core.CyclicFunctional

/-- A cyclic functional is invariant under conjugation by an invertible pair. -/
theorem conj_eq {A B : Type*} [Monoid A] (τ : A → B) (hτ : ∀ a b, τ (a * b) = τ (b * a))
    {u u' : A} (h : u' * u = 1) (M : A) : τ (u * M * u') = τ M := by
  rw [hτ, ← mul_assoc, h, one_mul]

/-- The square of an affine element: `τ ((a X + c)²) = a² τ(X²) + 2ac τ(X) + n c²`, for an
additive, scalar-homogeneous `τ` with `τ 1 = n`. -/
theorem sq_affine {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (τ : A → R)
    (hadd : ∀ x y, τ (x + y) = τ x + τ y) (hsmul : ∀ (a : R) x, τ (a • x) = a * τ x)
    {n : R} (hone : τ 1 = n) (a c : R) (X : A) :
    τ ((a • X + c • (1 : A)) ^ 2) = a ^ 2 * τ (X ^ 2) + 2 * a * c * τ X + n * c ^ 2 := by
  have h : (a • X + c • (1 : A)) ^ 2 = a ^ 2 • X ^ 2 + (2 * a * c) • X + c ^ 2 • (1 : A) := by
    simp only [sq, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, mul_one, one_mul, smul_smul,
      Algebra.smul_mul_assoc, Algebra.mul_smul_comm, smul_add]
    module
  rw [h, hadd, hadd, hsmul, hsmul, hsmul, hone]; ring

/-- A cyclic, homogeneous `τ` agrees on `A` and `B` when an intertwiner `T` with a two-sided
inverse `S` up to a cancellable scalar `c` carries `A` to `B` (`T A = B T`). -/
theorem eq_of_intertwine {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (τ : A → R)
    (hτ : ∀ a b, τ (a * b) = τ (b * a)) (hsmul : ∀ (a : R) x, τ (a • x) = a * τ x)
    {T S X Y : A} {c : R} (hc : ∀ x y : R, c * x = c * y → x = y) (hTS : T * S = c • 1) (hST : S * T = c • 1)
    (h : T * X = Y * T) : τ X = τ Y := by
  have h1 : τ (S * T * X) = c * τ X := by
    rw [hST, smul_mul_assoc, one_mul, hsmul]
  have h2 : τ (S * T * X) = c * τ Y := by
    rw [mul_assoc, h, ← mul_assoc, hτ, ← mul_assoc, hTS, smul_mul_assoc, one_mul, hsmul]
  exact hc _ _ (h1.symm.trans h2)

end QOU.Core.CyclicFunctional
