import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.Prod
import Mathlib.LinearAlgebra.Prod
import Mathlib.Tactic

/-!
# Two operators that exchange two pieces

Let `E` and `F` be elements of a ring with `E F E = E`, `F E F = F`, `E² = 0` and `F² = 0` (`Flip`). Put `H = E F - F E`.

* `weight_left`, `weight_right`: `[H, E] = 2 E` and `[H, F] = -2 F`.
* `turn_fill`, `turn_empty`, `turn_sub`: let `p` be a unit, and `K = 1 + (p - 1) E F + (p⁻¹ - 1) F E`. Then `K E = p² E K`,
  `K F = p⁻² F K` and `(p - p⁻¹) H = K - K⁻¹`. **So the same `E` and `F` satisfy the relations of `U_p(sl₂)` for every unit `p`.**
  These relations do not fix `p`.
* `ofEquiv`: if `M = M₀ × X × M₁` and `u : M₀ ≃ M₁`, the maps `E` and `F` that carry `M₀` to `M₁` and back by `u` satisfy `Flip`.
* `up_eq_zero_iff`: `E` does not kill the unit of an exterior algebra, so `E` is not an operator of an action compatible with the product.
* `commute_iff`: a map that keeps the three summands commutes with `E` exactly if `u` intertwines its actions on `M₀` and `M₁`.

So the two pieces may be the lowest and the highest exterior power of a strand at any value of its parameter `q`. If a symmetry acts on
both in the same way, `E`, `F` and `K` commute with it, for every `p`.

Reference: C. Kassel, *Quantum groups*, Springer 1995, Chapter VI.
-/

set_option autoImplicit false

namespace MathlibExt

/-- The relations of two operators that exchange two pieces. -/
structure Flip {A : Type*} [Ring A] (E F : A) : Prop where
  efe : E * F * E = E
  fef : F * E * F = F
  ee : E * E = 0
  ff : F * F = 0

namespace Flip

variable {A : Type*} [Ring A] {E F : A}

section Weight

variable (h : Flip E F)
include h

/-- `[H, E] = 2 E`. -/
theorem weight_left : (E * F - F * E) * E - E * (E * F - F * E) = 2 * E := by
  rw [sub_mul, mul_sub, h.efe, mul_assoc, h.ee, mul_zero, ← mul_assoc, h.ee, zero_mul, ← mul_assoc, h.efe]
  noncomm_ring

/-- `[H, F] = -2 F`. -/
theorem weight_right : (E * F - F * E) * F - F * (E * F - F * E) = -(2 * F) := by
  rw [sub_mul, mul_sub, h.fef, mul_assoc, h.ff, mul_zero, ← mul_assoc, h.fef, ← mul_assoc, h.ff, zero_mul]
  noncomm_ring

end Weight

section Turn

variable {R : Type*} [CommRing R] [Algebra R A] (p : Rˣ)

variable (h : Flip E F)
include h

variable (E F) in
/-- The element `K`: it multiplies the full state by `p`, the empty state by `p⁻¹`, and the others by one. -/
def turn (p : Rˣ) : A := 1 + ((p : R) - 1) • (E * F) + (((p⁻¹ : Rˣ) : R) - 1) • (F * E)

theorem turn_mul (p p' : Rˣ) : turn E F p * turn E F p' = turn E F (p * p') := by
  have e1 : E * F * (E * F) = E * F := by rw [← mul_assoc, h.efe]
  have e2 : F * E * (F * E) = F * E := by rw [← mul_assoc, h.fef]
  have e3 : E * F * (F * E) = 0 := by
    rw [mul_assoc, ← mul_assoc (F), h.ff, zero_mul, mul_zero]
  have e4 : F * E * (E * F) = 0 := by
    rw [mul_assoc, ← mul_assoc (E), h.ee, zero_mul, mul_zero]
  simp only [turn, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, e1, e2, e3, e4, smul_zero, mul_inv,
    Units.val_mul]
  module

omit h in
theorem turn_one : turn E F (1 : Rˣ) = 1 := by simp [turn]

theorem turn_mul_fill : turn E F p * E = (p : R) • E := by
  rw [turn, add_mul, add_mul, one_mul, smul_mul_assoc, smul_mul_assoc, h.efe, mul_assoc, h.ee, mul_zero,
    smul_zero]
  module

theorem fill_mul_turn : E * turn E F p = ((p⁻¹ : Rˣ) : R) • E := by
  rw [turn, mul_add, mul_add, mul_one, mul_smul_comm, mul_smul_comm, ← mul_assoc, h.ee, zero_mul, smul_zero,
    ← mul_assoc, h.efe]
  module

theorem turn_mul_empty : turn E F p * F = ((p⁻¹ : Rˣ) : R) • F := by
  rw [turn, add_mul, add_mul, one_mul, smul_mul_assoc, smul_mul_assoc, h.fef, mul_assoc, h.ff, mul_zero,
    smul_zero]
  module

theorem empty_mul_turn : F * turn E F p = (p : R) • F := by
  rw [turn, mul_add, mul_add, mul_one, mul_smul_comm, mul_smul_comm, ← mul_assoc, h.fef, ← mul_assoc,
    h.ff, zero_mul, smul_zero]
  module

/-- `K E = p² E K`. -/
theorem turn_fill : turn E F p * E = ((p : R) ^ 2) • (E * turn E F p) := by
  rw [h.turn_mul_fill p, h.fill_mul_turn p, smul_smul, sq, mul_assoc, Units.mul_inv, mul_one]

/-- `K F = p⁻² F K`. -/
theorem turn_empty : turn E F p * F = (((p⁻¹ : Rˣ) : R) ^ 2) • (F * turn E F p) := by
  rw [h.turn_mul_empty p, h.empty_mul_turn p, smul_smul, sq, mul_assoc, Units.inv_mul, mul_one]

omit h in
/-- `(p - p⁻¹) (E F - F E) = K - K⁻¹`. -/
theorem turn_sub : ((p : R) - ((p⁻¹ : Rˣ) : R)) • (E * F - F * E) = turn E F p - turn E F p⁻¹ := by
  rw [turn, turn, inv_inv]
  module

end Turn

section Summands

variable {R M₀ X M₁ : Type*} [CommRing R] [AddCommGroup M₀] [Module R M₀] [AddCommGroup X] [Module R X] [AddCommGroup M₁]
  [Module R M₁] (u : M₀ ≃ₗ[R] M₁)

/-- Carry the first summand to the last. -/
def up : Module.End R (M₀ × X × M₁) :=
  LinearMap.inr R M₀ (X × M₁) ∘ₗ LinearMap.inr R X M₁ ∘ₗ u.toLinearMap ∘ₗ LinearMap.fst R M₀ (X × M₁)

/-- Carry the last summand to the first. -/
def down : Module.End R (M₀ × X × M₁) :=
  LinearMap.inl R M₀ (X × M₁) ∘ₗ u.symm.toLinearMap ∘ₗ LinearMap.snd R X M₁ ∘ₗ LinearMap.snd R M₀ (X × M₁)

theorem up_apply (v : M₀ × X × M₁) : up u v = (0, 0, u v.1) := rfl

theorem down_apply (v : M₀ × X × M₁) : down u v = (u.symm v.2.2, 0, 0) := rfl

/-- `E` does not kill a non-zero vector of the first summand. An action on an algebra that is compatible with the product sends the unit to
`ε(E) = 0`. So if the unit lies in `M₀`, as in an exterior algebra, `E` is not part of such an action, for any coproduct. -/
theorem up_eq_zero_iff (m : M₀) : up u (m, (0 : X), (0 : M₁)) = 0 ↔ m = 0 := by
  rw [up_apply, Prod.ext_iff, Prod.ext_iff]; simp

/-- **Two isomorphic summands give a pair.** -/
theorem ofEquiv : Flip (up (X := X) u) (down u) where
  efe := LinearMap.ext fun v => by simp [up_apply, down_apply]
  fef := LinearMap.ext fun v => by simp [up_apply, down_apply]
  ee := LinearMap.ext fun v => by simp [up_apply]
  ff := LinearMap.ext fun v => by simp [down_apply]

/-- **A map that keeps the summands commutes with `E` exactly if `u` intertwines its first and last part.** -/
theorem commute_iff (f₀ : Module.End R M₀) (g : Module.End R X) (f₁ : Module.End R M₁) :
    Commute (f₀.prodMap (g.prodMap f₁)) (up u) ↔ ∀ v, f₁ (u v) = u (f₀ v) := by
  constructor
  · intro h v
    have := congrArg (fun w => w.2.2) (LinearMap.congr_fun h.eq (v, (0 : X), (0 : M₁)))
    simpa [up_apply] using this
  · intro h
    exact LinearMap.ext fun v => by simp [up_apply, h]

end Summands

end Flip

end MathlibExt
