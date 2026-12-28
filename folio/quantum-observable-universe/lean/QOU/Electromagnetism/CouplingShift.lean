/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Electromagnetism.PairEnergy
import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Algebra.Polynomial.Eval.Coeff

/-!
# What can shift the inverse coupling of a quadratic field

Ref: [leitner2026] `conj:photon-ir-zero-mode-bring`, `conj:alpha-em-two-loop-bloch-schwinger`.
Continues `QOU.Electromagnetism.PairEnergy`.

Let `B` be the symmetric biadditive form of the field energy on the potentials, `T` the inverse coupling and `J` a prescribed
current. The action is `T B(A, A) − 2 J(A)`. A response of the charged matter to the field, to second order in the
field, is a second form `W` added to `T B`.

* `fluctuation`: around a solution, the part of the action that varies does not contain `J`.
* `tree_solution`: with `α T = 1` the interaction of two currents is `α` times its value for `T = 1`, a number
  without `α`: no further power of `α` occurs.
* `shift_iff`: `W` changes the inverse coupling from `T` to `T'`, for every potential, if and only if
  `W = (T' − T) B`. A shift is a multiple of the field energy.
* `shift_kills_kernel`: such a `W` vanishes on the potentials without field energy, the harmonic forms among them.
* `kernel_response_silent`, `kernel_response_no_shift`: a response that lives only on potentials without field
  energy leaves every solution as it was, and is a shift only if the shift is zero.
* `constant_quotient`: if a constant `r` is a quotient of polynomials with coefficients in a smaller ring, it is a quotient of two elements
  of that ring.

Not claimed: that the matter responds, or that the field fluctuates. No measured value.
-/

set_option autoImplicit false

namespace QOU.Electromagnetism.CouplingShift

section Shift

variable {R M : Type*} [CommRing R] [AddCommGroup M]

/-- Twice the action, with inverse coupling `T`, field energy `B` and current `J`. -/
def action (T : R) (B : M →+ M →+ R) (J : M →+ R) (A : M) : R := T * B A A - 2 * J A

/-- **The fluctuations do not see the current.** -/
theorem fluctuation {T : R} {B : M →+ M →+ R} (hB : ∀ x y, B x y = B y x) {J : M →+ R}
    {A : M} (h : ∀ a, T * B A a = J a) (a : M) :
    action T B J (A + a) = action T B J A + T * B a a := by
  simp only [action, map_add, AddMonoidHom.add_apply]
  linear_combination T * hB a A + 2 * h a

/-- **Only the first power of the coupling occurs.** Let `A₁`, `A₂` solve the equations of two currents at inverse coupling `1`, and
`A₂'` the second one at `T`. With `α T = 1` the first current reads `A₂'` as `α` times what it reads on `A₂`. -/
theorem tree_solution {T α : R} (hα : α * T = 1) {B : M →+ M →+ R} (hB : ∀ x y, B x y = B y x)
    {J₁ J₂ : M →+ R} {A₁ A₂ A₂' : M} (h₁ : PairEnergy.Solves B J₁ A₁) (h₂ : PairEnergy.Solves B J₂ A₂)
    (h₂' : ∀ a, T * B A₂' a = J₂ a) : J₁ A₂' = α * J₁ A₂ := by
  linear_combination α * PairEnergy.pair_scale hB T h₁ h₂ h₂' - J₁ A₂' * hα

/-- **A shift of the inverse coupling is a multiple of the field energy.** Let `s A` be `α'` times `A`, as read by both forms.
The left side says: for every potential `A`, the current of `A` at coupling one is solved by `s A` once `W` is added. -/
theorem shift_iff {T T' α' : R} (hα : α' * T' = 1) (B W : M →+ M →+ R) {s : M → M}
    (hB : ∀ A a, B (s A) a = α' * B A a) (hW : ∀ A a, W (s A) a = α' * W A a) :
    (∀ A a, T * B (s A) a + W (s A) a = B A a) ↔ ∀ A a, W A a = (T' - T) * B A a := by
  constructor <;> intro h A a
  · have e := h A a
    rw [hB, hW] at e
    linear_combination T' * e - (T * B A a + W A a) * hα
  · rw [hB, hW, h]
    linear_combination B A a * hα

/-- **Potentials without field energy do not enter a shift.** -/
theorem shift_kills_kernel {δ : R} {B W : M →+ M →+ R} (hW : ∀ A a, W A a = δ * B A a) {Z : M}
    (hZ : ∀ a, B Z a = 0) (a : M) : W Z a = 0 := by
  rw [hW, hZ, mul_zero]

/-- **A response on the harmonic part changes no solution.** If `W` vanishes at `A`, the current solved by `A`
is the same with and without `W`. -/
theorem kernel_response_silent {T : R} {B W : M →+ M →+ R} {A : M} (hA : ∀ a, W A a = 0) (a : M) :
    T * B A a + W A a = T * B A a := by
  rw [hA, add_zero]

/-- **It is a shift only when the shift is zero.** Let every potential be a sum of one without field energy and one
without response. If `W = δ B`, then `δ B = 0`. -/
theorem kernel_response_no_shift {δ : R} {B W : M →+ M →+ R} (hW : ∀ A a, W A a = δ * B A a)
    (hsum : ∀ A, ∃ Z E, A = Z + E ∧ (∀ a, B Z a = 0) ∧ ∀ a, W E a = 0) (A a : M) :
    δ * B A a = 0 := by
  obtain ⟨Z, E, rfl, hZ, hE⟩ := hsum A
  rw [← hW, map_add, AddMonoidHom.add_apply, hE, shift_kills_kernel hW hZ, add_zero]

end Shift

section Constants

open Polynomial

variable {K L : Type*} [CommRing K] [CommRing L]

/-- **A constant that is a quotient of polynomials over `K` is a quotient of elements of `K`.** -/
theorem constant_quotient (f : K →+* L) {r : L} {P Q : K[X]} (hQ : Q ≠ 0)
    (h : P.map f = C r * Q.map f) : ∃ a b : K, b ≠ 0 ∧ f a = r * f b :=
  ⟨P.coeff Q.natDegree, Q.leadingCoeff, leadingCoeff_ne_zero.2 hQ, by
    simpa [coeff_C_mul] using congrArg (coeff · Q.natDegree) h⟩

end Constants

end QOU.Electromagnetism.CouplingShift
