import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Data.Set.Operations

/-!
# The support of a function composed with the inverse of a monoid with zero

`Ring.inverse` is the inverse on the units and zero elsewhere.  If a function vanishes outside a set
of units, then its composition with `Ring.inverse` vanishes outside the image of that set.
-/

namespace MathlibExt.RingInverseSupport

open Set

variable {A M : Type*} [MonoidWithZero A] [Zero M] {f : A → M} {K : Set A}

theorem inverse_subset (hKu : K ⊆ {x | IsUnit x}) : Ring.inverse '' K ⊆ {x : A | IsUnit x} := by
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨g, hg⟩ := hKu hx
  rw [← hg, Ring.inverse_unit]
  exact g⁻¹.isUnit

theorem comp_inverse_eq_zero (hfK : ∀ x, x ∉ K → f x = 0) (hK₀ : K ⊆ {x | IsUnit x}) {x : A}
    (hx : x ∉ Ring.inverse '' K) : f (Ring.inverse x) = 0 := by
  refine hfK _ fun h => hx ⟨_, h, ?_⟩
  obtain ⟨g, hg⟩ := hK₀ h
  by_cases hu : IsUnit x
  · obtain ⟨k, rfl⟩ := hu
    rw [Ring.inverse_unit, Ring.inverse_unit, inv_inv]
  · rw [Ring.inverse_non_unit x hu] at hg ⊢
    rw [← hg, Ring.inverse_unit]
    have h₀ : (1 : A) = 0 := by rw [← g.mul_inv, hg, zero_mul]
    rw [← one_mul x, ← one_mul (↑g⁻¹ : A), h₀, zero_mul, zero_mul]

end MathlibExt.RingInverseSupport
