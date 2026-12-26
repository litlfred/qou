import Mathlib.Algebra.Group.Pi.Units
import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Nat.Lattice

/-!
# Products of copies of the real and of the complex numbers

Let `α` and `β` be types.  The ring `(α → ℝ) × (β → ℂ)` is the product of the family that is `ℝ` on
`α` and `ℂ` on `β`.  The mixed space of a number field, with its real and its complex places, is an
example.

* `GeneralLinear.PlaceField`: the family.
* `GeneralLinear.component`: the homomorphism to a member of the family.
* `GeneralLinear.ofComponents`: the element with given components.
* `GeneralLinear.stable_range`: a bound for the degree.
-/

namespace MathlibExt.GeneralLinear

variable {α β : Type}

/-- `ℝ` on the first summand and `ℂ` on the second. -/
def PlaceField : α ⊕ β → Type
  | .inl _ => ℝ
  | .inr _ => ℂ

set_option synthInstance.checkSynthOrder false in
noncomputable instance instRCLikePlaceField (w : α ⊕ β) : RCLike (PlaceField w) :=
  match w with
  | .inl _ => inferInstanceAs (RCLike ℝ)
  | .inr _ => inferInstanceAs (RCLike ℂ)

/-- The component at an index. -/
def component : ∀ w : α ⊕ β, (α → ℝ) × (β → ℂ) →+* PlaceField w
  | .inl w => (Pi.evalRingHom _ w).comp (RingHom.fst _ _)
  | .inr w => (Pi.evalRingHom _ w).comp (RingHom.snd _ _)

theorem component_ext {x y : (α → ℝ) × (β → ℂ)} (h : ∀ w, component w x = component w y) :
    x = y :=
  Prod.ext (funext fun w => h (.inl w)) (funext fun w => h (.inr w))

theorem component_star (w : α ⊕ β) (x : (α → ℝ) × (β → ℂ)) :
    component w (star x) = star (component w x) := by
  match w with
  | .inl w => rfl
  | .inr w => rfl

theorem isUnit_of_component {x : (α → ℝ) × (β → ℂ)} (h : ∀ w, component w x ≠ 0) : IsUnit x :=
  Prod.isUnit_iff.2 ⟨Pi.isUnit_iff.2 fun w => isUnit_iff_ne_zero.2 (h (.inl w)),
    Pi.isUnit_iff.2 fun w => isUnit_iff_ne_zero.2 (h (.inr w))⟩

/-- The element with given components. -/
def ofComponents (x : ∀ w : α ⊕ β, PlaceField w) : (α → ℝ) × (β → ℂ) :=
  (fun w => x (.inl w), fun w => x (.inr w))

theorem component_ofComponents (x : ∀ w : α ⊕ β, PlaceField w) (w : α ⊕ β) :
    component w (ofComponents x) = x w := by
  match w with
  | .inl w => rfl
  | .inr w => rfl

/-- The bound for the degree in the form in which the comparison theorem uses it. -/
theorem stable_range {ι : Type*} (d : ι → ℕ) {m N q : ℕ} (hm : 0 < m)
    (hN : 16 * (q + 1) + 2 ≤ N + 1) : 16 * (q + 1) < N * m ∧ ∀ w, 4 * (q + 1) <
      if d w = 1 then N + 3 else 2 * (N + 1) := by
  refine ⟨(show 16 * (q + 1) < N by omega).trans_le (Nat.le_mul_of_pos_right N hm), fun w => ?_⟩
  split_ifs <;> omega

end MathlibExt.GeneralLinear
