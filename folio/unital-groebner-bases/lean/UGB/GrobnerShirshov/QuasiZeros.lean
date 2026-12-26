import Mathlib.Data.ZMod.Basic
import Mathlib.SetTheory.Cardinal.Finite
import UGB.GrobnerShirshov.Basic

/-!
# Quasi-zeros of a ring with 1

A *quasi-zero* of a ring `A` with 1 is a nonzero element `a` with `b a c = 0` for all `b, c ∈ A`
not both `1`.  This is the notion of Leitner and Pawloski, *Unital Gröbner bases over arbitrary
commutative ground rings*, arXiv:math/0409565v2, stated there for an algebra `A` over a commutative
ring `R`.  The scalars play no role in the condition, so it is a property of the ring `A` alone.

The two-element field has a quasi-zero, namely `1`, and it is the only ring with 1 that has one.

* `UGB.GrobnerShirshov.noQuasiZeros_iff_forall_not_isQuasiZero`: `NoQuasiZeros A` says that no
  element of `A` is a quasi-zero.
* `UGB.GrobnerShirshov.noQuasiZeros_of_ne`: an element other than `0` and `1` excludes quasi-zeros.
* `UGB.GrobnerShirshov.IsQuasiZero.eq_one`: a quasi-zero is equal to `1`.
* `UGB.GrobnerShirshov.not_noQuasiZeros_iff`: `A` has a quasi-zero exactly when `A ≃+* ZMod 2`.
-/

namespace UGB.GrobnerShirshov

variable {A : Type*} [Ring A]

/-- A **quasi-zero**: a nonzero element killed by every product `b a c` with `b, c` not both `1`. -/
def IsQuasiZero (a : A) : Prop :=
  a ≠ 0 ∧ ∀ b c : A, ¬(b = 1 ∧ c = 1) → b * a * c = 0

theorem noQuasiZeros_iff_forall_not_isQuasiZero :
    NoQuasiZeros A ↔ ∀ a : A, ¬IsQuasiZero a :=
  ⟨fun h a ha => ha.1 (h a ha.2), fun h a ha => by_contra fun h0 => h a ⟨h0, ha⟩⟩

/-- A ring with an element `x` other than `0` and `1` has no quasi-zeros, because
`a = a x + a (1 - x)` and both products vanish for a quasi-zero `a`. -/
theorem noQuasiZeros_of_ne {x : A} (h0 : x ≠ 0) (h1 : x ≠ 1) : NoQuasiZeros A := by
  intro a ha
  have e1 : 1 * a * x = 0 := ha 1 x fun h => h1 h.2
  have e2 : 1 * a * (1 - x) = 0 := ha 1 (1 - x) fun h => h0 (sub_eq_self.1 h.2)
  rw [one_mul] at e1 e2
  rwa [mul_sub, mul_one, e1, sub_zero] at e2

/-- If `A` has a quasi-zero, then `0` and `1` are its only elements. -/
theorem IsQuasiZero.eq_zero_or_one {a : A} (ha : IsQuasiZero a) (x : A) : x = 0 ∨ x = 1 := by
  by_contra h
  rw [not_or] at h
  exact ha.1 (noQuasiZeros_of_ne h.1 h.2 a ha.2)

/-- The only possible quasi-zero is `1`. -/
theorem IsQuasiZero.eq_one {a : A} (ha : IsQuasiZero a) : a = 1 :=
  (ha.eq_zero_or_one a).resolve_left ha.1

/-- In the field with two elements, `1` is a quasi-zero. -/
theorem isQuasiZero_one_zmod_two : IsQuasiZero (1 : ZMod 2) := by
  unfold IsQuasiZero; decide

/-- **`A` has a quasi-zero exactly when it is the field with two elements.** -/
theorem not_noQuasiZeros_iff : ¬NoQuasiZeros A ↔ Nonempty (ZMod 2 ≃+* A) := by
  rw [noQuasiZeros_iff_forall_not_isQuasiZero, not_forall_not]
  constructor
  · rintro ⟨a, ha⟩
    have h01 : (0 : A) ≠ 1 := fun h => ha.1 (ha.eq_one.trans h.symm)
    have hc : Nat.card A = 2 :=
      Nat.card_eq_two_iff.2 ⟨0, 1, h01, Set.eq_univ_of_forall ha.eq_zero_or_one⟩
    have : Finite A := Nat.finite_of_card_ne_zero (by rw [hc]; exact two_ne_zero)
    let _ := Fintype.ofFinite A
    exact ⟨ZMod.ringEquivOfPrime A Nat.prime_two (by rw [← hc, Nat.card_eq_fintype_card])⟩
  · rintro ⟨e⟩
    refine ⟨e 1, (map_ne_zero_iff e e.injective).2 one_ne_zero, fun b c hbc => ?_⟩
    obtain ⟨b, rfl⟩ := e.surjective b
    obtain ⟨c, rfl⟩ := e.surjective c
    rw [← map_mul, ← map_mul, isQuasiZero_one_zmod_two.2 b c fun h => hbc
      ⟨h.1 ▸ map_one e, h.2 ▸ map_one e⟩, map_zero]

end UGB.GrobnerShirshov
