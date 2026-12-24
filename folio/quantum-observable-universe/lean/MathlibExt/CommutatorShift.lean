/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic

/-!
# A linear functional under conjugation

* `LinearMap.second_commutator_apply`: if `X + X⁻¹` acts as a scalar under a linear functional `f`
  from both sides, then `f [X, [X, M]]` is the sum of the changes of `f M` under conjugation by `X`
  and by `X⁻¹`.
* `LinearMap.map_smul_shift`, `LinearMap.map_fixes_smul_iff`: a linear map changes the values of a
  functional at two proportional vectors in the same proportion, so if the factor is a unit it
  fixes one value exactly when it fixes the other.

Any commutative ring.
-/

namespace LinearMap

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **The second commutator is the sum of the two one-crossing shifts.** -/
theorem second_commutator_apply (f : A →ₗ[R] R) (c : R) (X Xi M : A)
    (h1 : X * Xi = 1) (h2 : Xi * X = 1)
    (hl : ∀ a, f ((X + Xi) * a) = c * f a) (hr : ∀ a, f (a * (X + Xi)) = c * f a) :
    f (X * (X * M - M * X) - (X * M - M * X) * X) =
      (f (X * M * Xi) - f M) + (f (Xi * M * X) - f M) := by
  have e1 : f (X * (X * M)) = c * f (X * M) - f M := by
    have := hl (X * M)
    rw [add_mul, ← mul_assoc Xi X M, h2, one_mul, map_add] at this
    linear_combination this
  have e2 : f (M * X * X) = c * f (M * X) - f M := by
    have := hr (M * X)
    rw [mul_add, mul_assoc M X Xi, h1, mul_one, map_add] at this
    linear_combination this
  have e3 : f (X * M * X) = c * f (X * M) - f (X * M * Xi) := by
    have := hr (X * M)
    rw [mul_add, map_add] at this
    linear_combination this
  have e4 : f (X * M * X) = c * f (M * X) - f (Xi * M * X) := by
    have := hl (M * X)
    rw [add_mul, map_add, ← mul_assoc, ← mul_assoc] at this
    linear_combination this
  have e : X * (X * M - M * X) - (X * M - M * X) * X =
      X * (X * M) - X * M * X - X * M * X + M * X * X := by noncomm_ring
  rw [e]
  simp only [map_add, map_sub]
  linear_combination e1 + e2 - e3 - e4

variable {V : Type*} [AddCommGroup V] [Module R V]

/-- Proportional operators are moved in proportion by every linear dressing `D`. -/
theorem map_smul_shift (D : V →ₗ[R] V) (f : V →ₗ[R] R) (r : R) {M M' : V} (h : M' = r • M) :
    f (D M') - f M' = r * (f (D M) - f M) := by
  subst h; simp only [map_smul, smul_eq_mul]; ring

/-- **No linear dressing is selective.** If the two operators are proportional by a unit, a dressing
that leaves the expectation of one in place leaves that of the other in place. -/
theorem map_fixes_smul_iff (D : V →ₗ[R] V) (f : V →ₗ[R] R) {r : R} (hr : IsUnit r) {M M' : V}
    (h : M' = r • M) : f (D M') = f M' ↔ f (D M) = f M := by
  rw [← sub_eq_zero, map_smul_shift D f r h, hr.mul_right_eq_zero, sub_eq_zero]

end LinearMap
