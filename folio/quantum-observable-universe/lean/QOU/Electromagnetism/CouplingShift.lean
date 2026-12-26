/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# What can shift the inverse coupling of a quadratic field

Ref: [leitner2026] `conj:photon-ir-zero-mode-bring`, `conj:alpha-em-two-loop-bloch-schwinger`.
Continues `QOU.Electromagnetism.PairEnergy`.

Let `B` be the symmetric bilinear form of the field energy on a module `M` of potentials, `T` the inverse
coupling and `J` a prescribed current. The action is `S(A) = T B(A, A) − 2 J(A)`. A response of
the charged matter to the field, to second order in the field, is a second symmetric form `W` added to `T B`.

* `fluctuation`: around a solution, the part of `S` that varies does not contain `J`.
* `tree_solution`: with `α T = 1` the solution is `α` times the one for `T = 1`. So the interaction of two
  currents is `α` times a number without `α`: no further power of `α` occurs.
* `shift_iff`: `W` changes the inverse coupling from `T` to `T'`, for every potential, if and only if
  `W = (T' − T) B`. A shift is a multiple of the field energy.
* `shift_kills_kernel`: such a `W` vanishes on the potentials without field energy, the harmonic forms among them.
* `kernel_response_silent`, `kernel_response_no_shift`: a response that lives only on potentials without field
  energy leaves every solution as it was, and is a shift only if the shift is zero.
* `constant_not_descend`: for a field extension `K ⊂ L` and `r ∈ L` outside `K`, no quotient of two polynomials over `K`
  is the constant `r`.

Not claimed: that the matter responds, or that the field fluctuates. No measured value.
-/

set_option autoImplicit false

namespace QOU.Electromagnetism.CouplingShift

section Shift

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- Twice the action, with inverse coupling `T`, field energy `B` and current `J`. -/
def action (T : R) (B : M →ₗ[R] M →ₗ[R] R) (J : M →ₗ[R] R) (A : M) : R := T * B A A - 2 * J A

/-- **The fluctuations do not see the current.** -/
theorem fluctuation {T : R} {B : M →ₗ[R] M →ₗ[R] R} (hB : ∀ x y, B x y = B y x) {J : M →ₗ[R] R}
    {A : M} (h : (T • B) A = J) (a : M) :
    action T B J (A + a) = action T B J A + T * B a a := by
  have e : T * B A a = J a := by rw [← h]; rfl
  simp only [action, map_add, LinearMap.add_apply]
  linear_combination T * hB a A + 2 * e

/-- **Only the first power of the coupling occurs.** If `A` solves the equation at inverse coupling `1`, then
`α A` solves it at `T`, and a second current reads it as `α` times its value on `A`. -/
theorem tree_solution {T α : R} (hα : α * T = 1) {B : M →ₗ[R] M →ₗ[R] R} {J J' : M →ₗ[R] R} {A : M}
    (h : B A = J) : (T • B) (α • A) = J ∧ J' (α • A) = α * J' A := by
  refine ⟨?_, by simp⟩
  rw [LinearMap.smul_apply, map_smul, smul_smul, mul_comm, hα, one_smul, h]

/-- **A shift of the inverse coupling is a multiple of the field energy.** The left side says: for every
potential `A`, the current of `A` at coupling one is solved by `α' A` once `W` is added. -/
theorem shift_iff {T T' α' : R} (hα : α' * T' = 1) (B W : M →ₗ[R] M →ₗ[R] R) :
    (∀ A, (T • B + W) (α' • A) = B A) ↔ W = (T' - T) • B := by
  constructor
  · intro h
    ext A a
    have e := LinearMap.congr_fun (h A) a
    simp only [map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul] at e ⊢
    linear_combination T' * e - (T * B A a + W A a) * hα
  · rintro rfl A
    ext a
    simp only [map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]
    linear_combination B A a * hα

/-- **Potentials without field energy do not enter a shift.** -/
theorem shift_kills_kernel {δ : R} {B W : M →ₗ[R] M →ₗ[R] R} (hW : W = δ • B) {Z : M}
    (hZ : B Z = 0) : W Z = 0 := by
  rw [hW, LinearMap.smul_apply, hZ, smul_zero]

/-- **A response on the harmonic part changes no solution.** If `W` vanishes at `A`, the current solved by `A`
is the same with and without `W`. -/
theorem kernel_response_silent {T : R} {B W : M →ₗ[R] M →ₗ[R] R} {A : M} (hA : W A = 0) :
    (T • B + W) A = (T • B) A := by
  rw [LinearMap.add_apply, hA, add_zero]

/-- **It is a shift only when the shift is zero.** Let every potential be a sum of one without field energy and one
without response. If `W = δ B`, then `δ B = 0`. -/
theorem kernel_response_no_shift {δ : R} {B W : M →ₗ[R] M →ₗ[R] R} (hW : W = δ • B)
    (hsum : ∀ A, ∃ Z E, A = Z + E ∧ B Z = 0 ∧ W E = 0) : δ • B = 0 := by
  ext A : 1
  obtain ⟨Z, E, rfl, hZ, hE⟩ := hsum A
  rw [map_add, ← hW, hE, shift_kills_kernel hW hZ, add_zero, LinearMap.zero_apply]

end Shift

section Constants

open Polynomial

variable {K L : Type*} [Field K] [Field L] [Algebra K L]

/-- **A constant outside `K` is no quotient of polynomials over `K`.** -/
theorem constant_not_descend {r : L} (hr : r ∉ Set.range (algebraMap K L)) {P Q : K[X]} (hQ : Q ≠ 0) :
    P.map (algebraMap K L) ≠ C r * Q.map (algebraMap K L) := by
  intro h
  have e := congrArg (coeff · Q.natDegree) h
  simp only [coeff_map, coeff_C_mul, coeff_natDegree] at e
  have hq : algebraMap K L Q.leadingCoeff ≠ 0 := by
    simpa using hQ
  exact hr ⟨P.coeff Q.natDegree / Q.leadingCoeff, by rw [map_div₀, e, mul_div_cancel_right₀ _ hq]⟩

end Constants

end QOU.Electromagnetism.CouplingShift
