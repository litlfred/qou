import Mathlib.Tactic
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.Algebra.Basic

/-!
# Relations between masses of three-strand words

`x`, `y` are the two crossings, with `x² = h x + 1`, so `x - h` and `y - h` are their inverses. `T` is any trace functional, for
strands V, for strands W, or for any other strand whose crossing has two eigenvalues.

* `four_particles`: one relation ties the words of the electron, the muon, the tau and the proton.
* `proton_step`: one relation ties the proton word to the square of its step (the figure-eight word) and to three unlinked strands.
* `no_step`: two strands whose double crossing is the identity share a two-eigenvalue crossing only for `h = 0`.
* `only_relation`: the two mass laws leave exactly one linear relation between the electron, muon and proton masses.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace BraidKnotOctonion.KoszulMassRelations

section Words
variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {h : R} {x y : A}

/-- The algebra on three strands. -/
structure Two (h : R) (x y : A) : Prop where
  xx : x * x = h • x + 1
  yy : y * y = h • y + 1
  yxy : y * (x * y) = x * (y * x)

variable (H : Two h x y) (T : A →ₗ[R] R) (hT : ∀ a b, T (a * b) = T (b * a))
include H

theorem xx' (t : A) : x * (x * t) = h • (x * t) + t := by
  rw [← mul_assoc, H.xx, add_mul, smul_mul_assoc, one_mul]
theorem yy' (t : A) : y * (y * t) = h • (y * t) + t := by
  rw [← mul_assoc, H.yy, add_mul, smul_mul_assoc, one_mul]
theorem yxy' (t : A) : y * (x * (y * t)) = x * (y * (x * t)) := by
  rw [← mul_assoc x y t, ← mul_assoc y, H.yxy]; simp only [mul_assoc]

include hT in
theorem T_y : T y = T x := by
  have h1 : T (y * (x * y)) = h * T (x * y) + T x := by
    rw [hT, mul_assoc, H.yy, mul_add, mul_one, mul_smul_comm, map_add, map_smul, smul_eq_mul]
  have h2 : T (x * (y * x)) = h * T (x * y) + T y := by
    rw [hT, mul_assoc, H.xx, mul_add, mul_one, mul_smul_comm, map_add, map_smul, smul_eq_mul, hT y x]
  rw [H.yxy, h2] at h1
  linear_combination h1

include hT in
theorem T_xyx : T (x * (y * x)) = h * T (x * y) + T x := by
  rw [hT, mul_assoc, H.xx, mul_add, mul_one, mul_smul_comm, map_add, map_smul, smul_eq_mul, hT y x, T_y H T hT]

theorem x3' : x * (x * x) = (h ^ 2 + 1) • x + h • (1 : A) := by
  rw [H.xx, mul_add, mul_smul_comm, H.xx, mul_one]; module
theorem x4 : x * (x * (x * x)) = (h ^ 3 + 2 * h) • x + (h ^ 2 + 1) • (1 : A) := by
  rw [x3' H, mul_add, mul_smul_comm, mul_smul_comm, H.xx, mul_one]; module
theorem x6 : x * (x * (x * (x * (x * x)))) = (h ^ 5 + 4 * h ^ 3 + 3 * h) • x + (h ^ 4 + 3 * h ^ 2 + 1) • (1 : A) := by
  rw [x4 H]; simp only [mul_add, mul_smul_comm, H.xx, mul_one]; module

/-- Multiplication by `V = x y⁻¹` on the six words. -/
theorem V1 : x * (y - h • 1) = x * y - h • x := by rw [mul_sub, mul_smul_comm, mul_one]
theorem x2V : x * (x * y - h • x) = h • (x * y) + y - h ^ 2 • x - h • 1 := by
  rw [mul_sub, xx' H, mul_smul_comm, H.xx]; module
theorem V2 : (x * y - h • x) * (x * y - h • x) = y * x - h ^ 2 • (x * y) + (h ^ 3) • x - h • y + h ^ 2 • (1 : A) := by
  have e1 : x * y * (x * y) = h • (x * (y * x)) + y * x := by rw [mul_assoc, H.yxy, xx' H]
  have e2 : x * y * x = x * (y * x) := mul_assoc _ _ _
  rw [sub_mul, mul_sub, mul_sub, smul_mul_assoc, mul_smul_comm, smul_mul_assoc, mul_smul_comm, e1, e2, xx' H, H.xx]; module
theorem V3 : (y * x - h ^ 2 • (x * y) + (h ^ 3) • x - h • y + h ^ 2 • (1 : A)) * (x * y - h • x) =
    (1 - h ^ 4) • (1 : A) - h ^ 2 • (y * x) + (h ^ 4 + h ^ 2) • (x * y) + h ^ 3 • y - (h ^ 5 + h ^ 3) • x := by
  have e1 : x * y * (x * y) = h • (x * (y * x)) + y * x := by rw [mul_assoc, H.yxy, xx' H]
  have e2 : x * y * x = x * (y * x) := mul_assoc _ _ _
  have e3 : y * x * (x * y) = h • (x * (y * x)) + h • y + 1 := by
    rw [mul_assoc, xx' H, mul_add, mul_smul_comm, H.yxy, H.yy]; module
  have e4 : y * x * x = h • (y * x) + y := by rw [mul_assoc, H.xx, mul_add, mul_smul_comm, mul_one]
  simp only [add_mul, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, e1, e2, e3, e4, xx' H, H.xx, H.yxy]; module

/-- The electron word `x y x`. -/
def electron (x y : A) : A := x * (y * x)
/-- The muon word `x⁴ y⁻¹`. -/
def muon (h : R) (x y : A) : A := x * (x * (x * x)) * (y - h • 1)
/-- The tau word `x⁶ y⁻¹`. -/
def tau (h : R) (x y : A) : A := x * (x * (x * (x * (x * x)))) * (y - h • 1)
/-- The step `x y⁻¹`. Its square closes to the figure-eight, its cube (the proton word) to the Borromean rings. -/
def step (h : R) (x y : A) : A := x * (y - h • 1)

include hT

theorem T_electron : T (electron x y) = h * T (x * y) + T x := T_xyx H T hT
theorem T_muon : T (muon h x y) = (h ^ 3 + 2 * h) * T (x * y) + (1 - h ^ 2 - h ^ 4) * T x - (h ^ 3 + h) * T 1 := by
  rw [muon, x4 H, show ((h ^ 3 + 2 * h) • x + (h ^ 2 + 1) • (1 : A)) * (y - h • 1) = (h ^ 3 + 2 * h) • (x * y) + (h ^ 2 + 1) • y
    - (h ^ 4 + 2 * h ^ 2) • x - (h ^ 3 + h) • (1 : A) by
      simp only [add_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]; module]
  simp only [map_add, map_sub, map_smul, smul_eq_mul, T_y H T hT]; ring
theorem T_tau : T (tau h x y) = (h ^ 5 + 4 * h ^ 3 + 3 * h) * T (x * y) + (1 - 3 * h ^ 4 - h ^ 6) * T x
    - (h ^ 5 + 3 * h ^ 3 + h) * T 1 := by
  rw [tau, x6 H, show ((h ^ 5 + 4 * h ^ 3 + 3 * h) • x + (h ^ 4 + 3 * h ^ 2 + 1) • (1 : A)) * (y - h • 1) =
    (h ^ 5 + 4 * h ^ 3 + 3 * h) • (x * y) + (h ^ 4 + 3 * h ^ 2 + 1) • y - (h ^ 6 + 4 * h ^ 4 + 3 * h ^ 2) • x
    - (h ^ 5 + 3 * h ^ 3 + h) • (1 : A) by
      simp only [add_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]; module]
  simp only [map_add, map_sub, map_smul, smul_eq_mul, T_y H T hT]; ring
theorem T_step2 : T (step h x y * step h x y) = (1 - h ^ 2) * T (x * y) + (h ^ 3 - h) * T x + h ^ 2 * T 1 := by
  rw [step, V1 H, V2 H]
  simp only [map_add, map_sub, map_smul, smul_eq_mul, T_y H T hT, hT y x]; ring
theorem T_proton : T (step h x y * step h x y * step h x y) = h ^ 4 * T (x * y) - h ^ 5 * T x + (1 - h ^ 4) * T 1 := by
  rw [step, V1 H, V2 H, V3 H]
  simp only [map_add, map_sub, map_smul, smul_eq_mul, T_y H T hT, hT y x]; ring

/-- **Electron, muon, tau and proton words are tied by one relation**, for every trace. -/
theorem four_particles : h * T (step h x y * step h x y * step h x y) =
    (1 - h ^ 2) * T (electron x y) - (h ^ 4 + 2 * h ^ 2 + 2) * T (muon h x y) + (h ^ 2 + 1) * T (tau h x y) := by
  rw [T_proton H T hT, T_electron H T hT, T_muon H T hT, T_tau H T hT]; ring

/-- **The proton word, the figure-eight word and three unlinked strands are tied by one relation.** -/
theorem proton_step : (1 - h ^ 2) * (T (step h x y * step h x y * step h x y) - T 1) =
    h ^ 4 * (T (step h x y * step h x y) - T 1) := by
  rw [T_proton H T hT, T_step2 H T hT]; ring

end Words

section Joint
variable {R M : Type*} [CommRing R] [Ring M] [Algebra R M]

/-- If a crossing undoes itself (independent strands) and also satisfies `c² = h c + 1`, then `h = 0`. -/
theorem no_step (h : R) (c : M) (h1 : c * c = 1) (h2 : c * c = h • c + 1) : algebraMap R M h = 0 := by
  have h3 : h • c = 0 := by rw [h1] at h2; simpa using h2.symm
  have h4 := congrArg (· * c) h3
  simpa [smul_mul_assoc, h1, Algebra.algebraMap_eq_smul_one] using h4
end Joint

section Laws
open Polynomial
variable {R : Type*} [CommRing R]

/-- **The two mass laws leave one linear relation.** `v` is the volume as a free variable, `d = 1/ħ²`, `F` the Borromean factor:
muon `v d`, proton `2 F v d - 12`, electron `1`. A relation `a·1 + b·μ + c·p = 0` is a multiple of `p = 2 F μ - 12`. -/
theorem only_relation (d F a b c : R) (hd : IsUnit d)
    (e : C a + C b * (X * C d) + C c * (C (2 * F) * (X * C d) - C 12) = (0 : R[X])) : a = 12 * c ∧ b = -(2 * F * c) := by
  have e' : C (a - 12 * c) + C ((b + 2 * F * c) * d) * X = (0 : R[X]) := by
    rw [← e]; simp only [map_sub, map_mul, map_add]; ring
  have e0 := congrArg (fun p => coeff p 0) e'
  have e1 := congrArg (fun p => coeff p 1) e'
  simp only [coeff_add, coeff_C_zero, coeff_C_mul, coeff_X_zero, coeff_X_one, mul_zero, add_zero, coeff_zero, coeff_C_succ, zero_add, mul_one] at e0 e1
  exact ⟨sub_eq_zero.1 e0, eq_neg_of_add_eq_zero_left ((IsUnit.mul_left_eq_zero hd).1 e1)⟩
end Laws
end BraidKnotOctonion.KoszulMassRelations
