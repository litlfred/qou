import Mathlib.Algebra.Order.Group.Defs
import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Group

/-!
# Two-body interface bonds: group cancellation and additively separable arity classes

Pure algebraic core over `[Group G]` and `[AddCommGroup α]`:
1. `vertex12_cancels` / `vertex21_eq` — adjacent cancellation `(s₁ s₂⁻¹)(s₂ s₃⁻¹) = s₁ s₃⁻¹`
   and conjugate reversal `(s₂ s₃⁻¹)(s₁ s₂⁻¹) = s₂ (s₃⁻¹ s₁) s₂⁻¹`.
2. `AddSeparable` — cross-sum identity `f p n + f n p = f p p + f n n` and strict-extremum
   exclusion under exchange symmetry (`exchangeSymmetric_not_strict_max`,
   `exchangeSymmetric_not_strict_min`), together with the integer witness
   `twoBody_strict_max_witness`.

The logarithmic trace-factorisation corollary (`addSeparable_of_traceFactorisation` over `ℝ`)
lives in `QOU.Transcendental.MassTheory.TwoBodyInterfaceBondReal`.
-/

namespace QOU.Mass.TwoBodyInterfaceBond

/-! ## 1. The split straddler -/

/-- In any group, `(s₁ s₂⁻¹)(s₂ s₃⁻¹) = s₁ s₃⁻¹`. -/
theorem vertex12_cancels {G : Type*} [Group G] (s₁ s₂ s₃ : G) :
    (s₁ * s₂⁻¹) * (s₂ * s₃⁻¹) = s₁ * s₃⁻¹ := by
  group

/-- Reversed product as an interface-letter conjugate:
`(s₂ s₃⁻¹)(s₁ s₂⁻¹) = s₂ (s₃⁻¹ s₁) s₂⁻¹`. -/
theorem vertex21_eq {G : Type*} [Group G] (s₁ s₂ s₃ : G) :
    (s₂ * s₃⁻¹) * (s₁ * s₂⁻¹) = s₂ * (s₃⁻¹ * s₁) * s₂⁻¹ := by
  group

/-! ## 2. Additively separable pair functionals -/

variable {N α : Type*}

/-- A pair functional is **additively separable** if it is a sum of a left and a right
one-body term. -/
def AddSeparable [Add α] (f : N → N → α) : Prop :=
  ∃ g k : N → α, ∀ a b, f a b = g a + k b

/-- **Cross-sum identity.** For an additively separable functional,
`f p n + f n p = f p p + f n n`. -/
theorem cross_sum [AddCommGroup α] (f : N → N → α) (p n : N) (h : AddSeparable f) :
    f p n + f n p = f p p + f n n := by
  obtain ⟨g, k, hf⟩ := h
  rw [hf, hf, hf, hf]
  abel

variable [AddCommGroup α] [LinearOrder α] [IsOrderedAddMonoid α]

/-- **A strict maximum in one orientation is a strict minimum in the other.** -/
theorem strict_max_forces_reverse_strict_min (f : N → N → α) (p n : N) (h : AddSeparable f)
    (h1 : f p p < f p n) (h2 : f n n < f p n) : f n p < f p p ∧ f n p < f n n := by
  have hc := cross_sum f p n h
  constructor
  · by_contra hc'
    push_neg at hc'
    have h3 : f p p + f n n < f n p + f p n := add_lt_add_of_le_of_lt hc' h2
    rw [add_comm (f n p)] at h3
    exact (ne_of_lt h3) hc.symm
  · by_contra hc'
    push_neg at hc'
    have h3 : f p p + f n n < f p n + f n p := add_lt_add_of_lt_of_le h1 hc'
    exact (ne_of_lt h3) hc.symm

omit [LinearOrder α] [IsOrderedAddMonoid α] in
/-- **Exchange symmetry makes the unlike pair the midpoint.** -/
theorem exchangeSymmetric_midpoint (f : N → N → α) (p n : N) (h : AddSeparable f)
    (hsym : f p n = f n p) : f p n + f p n = f p p + f n n := by
  have hc := cross_sum f p n h
  rw [← hsym] at hc
  exact hc

/-- **An exchange-symmetric additively separable bond is never strictly maximal on `pn`.** -/
theorem exchangeSymmetric_not_strict_max (f : N → N → α) (p n : N) (h : AddSeparable f)
    (hsym : f p n = f n p) : ¬ (f p p < f p n ∧ f n n < f p n) := by
  rintro ⟨h1, h2⟩
  have hm := exchangeSymmetric_midpoint f p n h hsym
  have : f p p + f n n < f p n + f p n := add_lt_add h1 h2
  exact (ne_of_lt this) hm.symm

/-- **Nor strictly minimal on `pn`.** -/
theorem exchangeSymmetric_not_strict_min (f : N → N → α) (p n : N) (h : AddSeparable f)
    (hsym : f p n = f n p) : ¬ (f p n < f p p ∧ f p n < f n n) := by
  rintro ⟨h1, h2⟩
  have hm := exchangeSymmetric_midpoint f p n h hsym
  have : f p n + f p n < f p p + f n n := add_lt_add h1 h2
  exact (ne_of_lt this) hm

/-- **Integer witness of a non-additively-separable exchange-symmetric strict maximum.** -/
theorem twoBody_strict_max_witness :
    ∃ f : Bool → Bool → ℤ, f true false = f false true ∧
      f true true < f true false ∧ f false false < f true false ∧ ¬ AddSeparable f :=
  ⟨fun a b => if a = b then 0 else 1, rfl, by decide, by decide, fun h =>
    exchangeSymmetric_not_strict_max _ true false h rfl ⟨by decide, by decide⟩⟩

omit [LinearOrder α] [IsOrderedAddMonoid α] in
/-- **Equality of opposite-order sums under exchange symmetry.** -/
theorem exchangeSymmetric_reverse_midpoint (f : N → N → α) (p n : N) (h : AddSeparable f)
    (hsym : f p n = f n p) : f n p + f n p = f p p + f n n := by
  rw [← hsym]
  exact exchangeSymmetric_midpoint f p n h hsym

end QOU.Mass.TwoBodyInterfaceBond
