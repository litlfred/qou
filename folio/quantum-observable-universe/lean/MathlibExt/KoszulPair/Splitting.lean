import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Ring.Commute
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# Splitting one letter off a row of crossings

Let `U 0, U 1, …` be elements of an algebra over a commutative ring `R` that satisfy the braid relations and
`(U i + e x) (U i - e y) = 0` with `e * e = 1`. The element

`split x e U j = x^(j-1) + e x^(j-2) U₀ + x^(j-3) U₀ U₁ + …` (`j` terms)

moves each of `j` letters in turn to the front. With `e = -1`, `x = a`, `y = b` it is the comultiplication of the
exterior side of a crossing with the eigenvalues `a` and `-b`; with `e = 1`, `x = b`, `y = a` and the crossings in the
reversed order it is that of the symmetric side. One proof covers both.

* `split_mul_first`: `split` carries the first relation into a later one;
* `split_mul_split`: two splittings in a row factor through `U₀ + e x`;
* `bracket x y j = x^(j-1) + x^(j-2) y + … + y^(j-1)`.

No number is inverted.
-/

set_option autoImplicit false

namespace MathlibExt.KoszulPair

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- `x^(j-1) + x^(j-2) y + … + y^(j-1)`. -/
def bracket (x y : R) : ℕ → R
  | 0 => 0
  | j + 1 => x ^ j + y * bracket x y j

theorem bracket_succ' (x y : R) (j : ℕ) : bracket x y (j + 1) = x * bracket x y j + y ^ j := by
  induction j with
  | zero => simp [bracket]
  | succ j ih =>
    have e : bracket x y (j + 1) = x ^ j + y * bracket x y j := rfl
    change x ^ (j + 1) + y * bracket x y (j + 1) = _
    linear_combination y * ih - x * e

theorem bracket_comm (x y : R) (j : ℕ) : bracket x y j = bracket y x j := by
  induction j with
  | zero => rfl
  | succ j ih => rw [bracket_succ', bracket, ih]; ring

theorem bracket_add (x y : R) (i j : ℕ) :
    bracket x y (i + j) = x ^ j * bracket x y i + y ^ i * bracket x y j := by
  induction i with
  | zero => simp [bracket]
  | succ i ih =>
    rw [show i + 1 + j = (i + j) + 1 by omega, bracket, ih, bracket]
    ring

/-- The relations of a row of `N` crossings with the eigenvalues `-e x` and `e y`. -/
structure Row (x y e : R) (U : ℕ → A) (N : ℕ) : Prop where
  quad : ∀ i, i < N → (U i + (e * x) • 1) * (U i - (e * y) • 1) = 0
  braid : ∀ i, i + 1 < N → U i * U (i + 1) * U i = U (i + 1) * U i * U (i + 1)
  comm : ∀ i j, i + 1 < j → j < N → U i * U j = U j * U i

theorem Row.tail {x y e : R} {U : ℕ → A} {N : ℕ} (h : Row x y e U (N + 1)) :
    Row x y e (fun i => U (i + 1)) N :=
  ⟨fun i hi => h.quad _ (by omega), fun i hi => h.braid _ (by omega),
    fun i j hij hj => h.comm _ _ (by omega) (by omega)⟩

theorem Row.mono {x y e : R} {U : ℕ → A} {N M : ℕ} (h : Row x y e U N) (hM : M ≤ N) : Row x y e U M :=
  ⟨fun i hi => h.quad _ (by omega), fun i hi => h.braid _ (by omega),
    fun i j hij hj => h.comm _ _ hij (by omega)⟩

/-- **The splitting** of one letter off `j` letters. -/
def split (x e : R) : ℕ → (ℕ → A) → A
  | 0, _ => 0
  | j + 1, U => x ^ j • 1 + e • (U 0 * split x e j fun i => U (i + 1))

@[simp] theorem split_zero (x e : R) (U : ℕ → A) : split x e 0 U = 0 := rfl

theorem split_succ (x e : R) (j : ℕ) (U : ℕ → A) :
    split x e (j + 1) U = x ^ j • 1 + e • (U 0 * split x e j fun i => U (i + 1)) := rfl

@[simp] theorem split_one (x e : R) (U : ℕ → A) : split x e 1 U = 1 := by simp [split_succ]

/-- An element that commutes with the crossings commutes with the splitting. -/
theorem commute_split {x e : R} {z : A} : ∀ {j : ℕ} {U : ℕ → A}, (∀ i, i + 1 < j → Commute z (U i)) →
    Commute z (split x e j U)
  | 0, _, _ => Commute.zero_right z
  | 1, U, _ => by rw [split_one]; exact Commute.one_right z
  | j + 2, U, h => by
    rw [split_succ]
    exact ((Commute.one_right z).smul_right _).add_right
      (((h 0 (by omega)).mul_right (commute_split fun i hi => h (i + 1) (by omega))).smul_right e)

variable {x y e : R} {U : ℕ → A}

/-- **The first relation** goes to the relation behind it. -/
theorem split_mul_first (he : e * e = 1) {j : ℕ} (h : Row x y e U (j + 1)) :
    split x e (j + 2) U * (U 0 - (e * y) • 1) =
      (U 1 - (e * y) • 1) * (U 0 * U 1 * split x e j fun i => U (i + 2)) := by
  have hc : Commute (U 0) (split x e j fun i => U (i + 2)) :=
    commute_split fun i hi => h.comm 0 (i + 2) (by omega) (by omega)
  set P := split x e j fun i => U (i + 2) with hP
  have hq := h.quad 0 (by omega)
  have e1 : split x e (j + 2) U = (x ^ j * e) • (U 0 + (e * x) • 1) + U 0 * U 1 * P := by
    rw [split_succ, split_succ]
    change x ^ (j + 1) • (1 : A) + e • (U 0 * (x ^ j • 1 + e • (U 1 * P))) = _
    simp only [mul_add, mul_smul_comm, mul_one, smul_add, smul_smul, he, one_smul, mul_assoc]
    rw [show x ^ j * (e * (e * x)) = x ^ (j + 1) by linear_combination x ^ (j + 1) * he, mul_comm e]
    abel
  rw [e1, add_mul, smul_mul_assoc, hq, smul_zero, zero_add]
  rcases j with _ | j
  · simp [hP]
  · have hb := h.braid 0 (by omega)
    simp only [zero_add] at hb
    calc U 0 * U 1 * P * (U 0 - (e * y) • 1) = U 0 * U 1 * (P * U 0) - (e * y) • (U 0 * U 1 * P) := by
          simp only [mul_sub, mul_smul_comm, mul_one, mul_assoc]
      _ = U 0 * U 1 * U 0 * P - (e * y) • (U 0 * U 1 * P) := by rw [← hc.eq, ← mul_assoc]
      _ = _ := by rw [hb]; simp only [sub_mul, smul_mul_assoc, one_mul, mul_assoc]

/-- **Two splittings in a row** factor through `U₀ + e x`. -/
theorem split_mul_split (he : e * e = 1) : ∀ {j : ℕ} {U : ℕ → A}, Row x y e U j →
    ∃ X, (split x e j fun i => U (i + 1)) * split x e (j + 1) U = (U 0 + (e * x) • 1) * X
  | 0, _, _ => ⟨0, by simp⟩
  | 1, U, _ => ⟨e • 1, by
      simp only [split_succ, split_zero, mul_zero, smul_zero, add_zero, pow_zero, one_smul, one_mul, mul_one,
        mul_smul_comm, smul_add, smul_smul]
      rw [show e * (e * x) = x ^ (0 + 1) by linear_combination x * he]
      abel⟩
  | j + 2, U, h => by
    obtain ⟨X, hX⟩ := split_mul_split he (h.tail (N := j + 1))
    have hc : Commute (U 0) (split x e (j + 1) fun i => U (i + 2)) :=
      commute_split fun i hi => h.comm 0 (i + 2) (by omega) (by omega)
    have hb := h.braid 0 (by omega)
    simp only [zero_add] at hb
    set E := split x e (j + 2) fun i => U (i + 1) with hE
    change split x e (j + 1) (fun i => U (i + 2)) * E = (U 1 + (e * x) • 1) * X at hX
    set E' := split x e (j + 1) fun i => U (i + 2) with hE'
    have e1 : E = x ^ (j + 1) • 1 + e • (U 1 * E') := rfl
    have e2 : E * (U 0 * E) = x ^ (j + 1) • (U 0 * E) + e • ((U 0 + (e * x) • 1) * (U 1 * U 0 * X)) := by
      have e3 : E * (U 0 * E) = (x ^ (j + 1) • 1 + e • (U 1 * E')) * (U 0 * E) := congrArg (· * (U 0 * E)) e1
      rw [e3, add_mul, smul_mul_assoc, one_mul, smul_mul_assoc]
      congr 2
      calc U 1 * E' * (U 0 * E) = U 1 * (E' * U 0) * E := by simp only [mul_assoc]
        _ = U 1 * U 0 * (E' * E) := by rw [← hc.eq]; simp only [mul_assoc]
        _ = U 1 * U 0 * U 1 * X + (e * x) • (U 1 * U 0 * X) := by
          rw [hX]; simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_assoc]
        _ = _ := by rw [← hb]; simp only [add_mul, smul_mul_assoc, one_mul, mul_assoc]
    refine ⟨(e * x ^ (j + 1)) • E + U 1 * U 0 * X, ?_⟩
    rw [split_succ, mul_add, mul_smul_comm, mul_one, mul_smul_comm, e2, mul_add, mul_smul_comm]
    simp only [smul_add, add_mul, smul_mul_assoc, one_mul, smul_smul, he, one_smul]
    rw [show e * x ^ (j + 1) * (e * x) = x ^ (j + 2) by linear_combination x ^ (j + 2) * he,
      show e * (e * (e * x)) = e * x by linear_combination e * x * he]
    abel

end MathlibExt.KoszulPair
