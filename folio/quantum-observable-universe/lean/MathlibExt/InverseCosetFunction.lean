import Mathlib.GroupTheory.Coset.Defs

/-!
# Functions on the units as functions on the cosets of a subgroup

A function `T` on a monoid `A` with `T(b g) = T(g)` for `b` in a subgroup `Λ` of the units gives the
function `a Λ ↦ T(a⁻¹)` on the cosets.
-/

namespace MathlibExt.SquareIntegrableForms

variable {A E : Type*} [Monoid A] {Λ : Subgroup Aˣ}

/-- A function on the units as a function of the class of the inverse. -/
noncomputable def ofInverse (Λ : Subgroup Aˣ) (T : A → E) (y : Aˣ ⧸ Λ) : E := T ↑y.out⁻¹

theorem ofInverse_coe {T : A → E} (hT : ∀ b ∈ Λ, ∀ g : Aˣ, T (b * g) = T g) (a : Aˣ) :
    ofInverse Λ T a = T ↑a⁻¹ := by
  have h := hT _ (QuotientGroup.eq.1 (QuotientGroup.out_eq' (a : Aˣ ⧸ Λ))) a⁻¹
  rw [← Units.val_mul, mul_inv_cancel_right] at h
  exact h

end MathlibExt.SquareIntegrableForms
