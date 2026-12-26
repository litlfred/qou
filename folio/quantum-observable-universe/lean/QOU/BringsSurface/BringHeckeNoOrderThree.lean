/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.BringsSurface.BringHeckeCommensurability
import QOU.BringsSurface.BringTriangleTraces

set_option autoImplicit false

/-!
# Hecke group `H₄` has no element of order 3; every homomorphism `B₃ → H₄` has abelian image

Route 2 of the O'Hara selection question (beans `qou-99qc`, `qou-pzsi`, `qou-brfy`):
target (L3) of `computations/probes/bring_route2/preregistration.md` §3, proved.

The pre-registration routes braids to Bring's surface through `Γ₀(2)` and a commensurability
with the Hecke group `H₄ = ⟨S, U⟩` (`S : z ↦ -1/z`, `U : z ↦ z + rt2`, `rt2^2 = 2`) rather
than through a homomorphism `B₃ → H₄`, on the grounds that

  *`H₄` has no element of order 3, so every homomorphism from `B₃ = ⟨x, y | x² = y³⟩` to
  `H₄` has abelian image.*

* Every element of `H₄` (as a matrix in `SL(2, K)` over any characteristic-zero field `K`
  carrying `rt2` with `rt2^2 = 2`, e.g. `ℚ(√2)`) has one of two **Hecke shapes**,
  `[[a, b·rt2], [c·rt2, d]]` or `[[a·rt2, b], [c, d·rt2]]` with `a, b, c, d ∈ ℤ`
  (`heckeShape_S`, `heckeShape_U`, `heckeShape_U_inv`, `HeckeShape.mul`,
  `heckeShape_of_mem_closure`).
* No Hecke-shaped matrix of determinant `1` has trace `±1` (`trace_sq_ne_one`): in the first
  shape `ad − 2bc = 1` forces `a, d` odd, so `a + d` is even; in the second the trace is
  `(a + d)·rt2`, whose square `2(a + d)²` is even.
* Hence (`eq_one_or_neg_one_of_pow_three`) a Hecke-shaped `M` with `M³ = ±1` is `±1`: `H₄`
  has no element of order `3` in `PSL(2, K)`.
* If `A² = ±B³` with `B` Hecke-shaped of determinant `1`, then `AB = BA`
  (`commute_of_sq_eq_pm_cube`).

**Base ring (§7c, bean `qou-dk7p`).** Purely algebraic over a commutative domain `[CommRing K] [IsDomain K] [CharZero K]` with
`rt2 ^ 2 = 2`; zero `ℝ` completion or `Real.sqrt` imports.
-/

namespace QOU.BringHecke

open Matrix

/-! ### Commutant of a non-scalar `2 × 2` matrix -/

section Commutant

variable {K : Type*} [CommRing K] [IsDomain K]

/-- Diagonal-and-off-diagonal criterion for scalar `2 × 2` matrices. -/
theorem eq_smul_one_of_entries (G : Matrix (Fin 2) (Fin 2) K) (h01 : G 0 1 = 0) (h10 : G 1 0 = 0)
    (hd : G 0 0 = G 1 1) : G = G 0 0 • (1 : Matrix (Fin 2) (Fin 2) K) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [h01, h10, hd]

/-- Two matrices that commute with the same non-scalar `2 × 2` matrix commute with each other. -/
theorem commute_of_commute_nonscalar (G X Y : Matrix (Fin 2) (Fin 2) K)
    (hG : ∀ c : K, G ≠ c • 1) (hX : X * G = G * X) (hY : Y * G = G * Y) : X * Y = Y * X := by
  have e := fun (M N : Matrix (Fin 2) (Fin 2) K) (h : M * N = N * M) (i j : Fin 2) =>
    congrFun (congrFun h i) j
  have x1 := e _ _ hX 0 0; have x2 := e _ _ hX 0 1; have x3 := e _ _ hX 1 0
  have y1 := e _ _ hY 0 0; have y2 := e _ _ hY 0 1; have y3 := e _ _ hY 1 0
  simp only [Matrix.mul_apply, Fin.sum_univ_two] at x1 x2 x3 y1 y2 y3
  set p := G 0 0; set q := G 0 1; set r := G 1 0; set s := G 1 1
  have E1x : X 0 1 * r - q * X 1 0 = 0 := by linear_combination x1
  have E1y : Y 0 1 * r - q * Y 1 0 = 0 := by linear_combination y1
  have E2x : q * (X 0 0 - X 1 1) - X 0 1 * (p - s) = 0 := by linear_combination x2
  have E2y : q * (Y 0 0 - Y 1 1) - Y 0 1 * (p - s) = 0 := by linear_combination y2
  have E3x : X 1 0 * (p - s) - r * (X 0 0 - X 1 1) = 0 := by linear_combination x3
  have E3y : Y 1 0 * (p - s) - r * (Y 0 0 - Y 1 1) = 0 := by linear_combination y3
  have key : X 0 1 * Y 1 0 = Y 0 1 * X 1 0 ∧
      Y 0 1 * (X 0 0 - X 1 1) = X 0 1 * (Y 0 0 - Y 1 1) ∧
      X 1 0 * (Y 0 0 - Y 1 1) = Y 1 0 * (X 0 0 - X 1 1) := by
    by_cases hq : q = 0
    · by_cases hr : r = 0
      · have hw : p - s ≠ 0 := by
          intro hw
          exact hG p (eq_smul_one_of_entries G hq hr (sub_eq_zero.mp hw))
        have a1 : X 0 1 = 0 := by
          have : X 0 1 * (p - s) = 0 := by linear_combination -E2x + (X 0 0 - X 1 1) * hq
          simpa [hw] using this
        have a2 : Y 0 1 = 0 := by
          have : Y 0 1 * (p - s) = 0 := by linear_combination -E2y + (Y 0 0 - Y 1 1) * hq
          simpa [hw] using this
        have a3 : X 1 0 = 0 := by
          have : X 1 0 * (p - s) = 0 := by linear_combination E3x + (X 0 0 - X 1 1) * hr
          simpa [hw] using this
        have a4 : Y 1 0 = 0 := by
          have : Y 1 0 * (p - s) = 0 := by linear_combination E3y + (Y 0 0 - Y 1 1) * hr
          simpa [hw] using this
        simp [a1, a2, a3, a4]
      · have a1 : X 0 1 = 0 := by
          have : X 0 1 * r = 0 := by linear_combination E1x + X 1 0 * hq
          simpa [hr] using this
        have a2 : Y 0 1 = 0 := by
          have : Y 0 1 * r = 0 := by linear_combination E1y + Y 1 0 * hq
          simpa [hr] using this
        refine ⟨by simp [a1, a2], by simp [a1, a2], mul_left_cancel₀ hr ?_⟩
        linear_combination -(X 1 0) * E3y + Y 1 0 * E3x
    · have h1 : X 0 1 * Y 1 0 = Y 0 1 * X 1 0 :=
        mul_left_cancel₀ hq (by linear_combination -(X 0 1) * E1y + Y 0 1 * E1x)
      have h2 : Y 0 1 * (X 0 0 - X 1 1) = X 0 1 * (Y 0 0 - Y 1 1) :=
        mul_left_cancel₀ hq (by linear_combination Y 0 1 * E2x - X 0 1 * E2y)
      refine ⟨h1, h2, mul_left_cancel₀ hq ?_⟩
      linear_combination -(Y 0 0 - Y 1 1) * E1x + (X 0 0 - X 1 1) * E1y - r * h2
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination key.1
  · linear_combination key.2.1
  · linear_combination key.2.2
  · linear_combination -key.1

end Commutant

/-! ### Matrices with `M³` scalar and trace not `±1` are scalar -/

section Cube

variable {K : Type*} [CommRing K] [IsDomain K]

/-- `M³ = (t² − 1) M − t` for `det M = 1`, `t = tr M`. -/
theorem cube_eq (M : Matrix (Fin 2) (Fin 2) K) (hdet : M.det = 1) :
    M ^ 3 = (M.trace ^ 2 - 1) • M - M.trace • (1 : Matrix (Fin 2) (Fin 2) K) := by
  have h2 := QOU.BringTriangle.sq_eq_trace_smul_sub M
  rw [hdet, one_smul] at h2
  rw [pow_three, h2, mul_sub, mul_smul_comm, h2, mul_one, smul_sub, smul_smul, ← pow_two,
    sub_smul, one_smul]
  abel

/-- If `det M = 1`, `(tr M)² ≠ 1` and `M³` is a scalar, then `M` is a scalar. -/
theorem scalar_of_cube_scalar (M : Matrix (Fin 2) (Fin 2) K) (hdet : M.det = 1)
    (ht : M.trace ^ 2 ≠ 1) (c : K) (h : M ^ 3 = c • (1 : Matrix (Fin 2) (Fin 2) K)) :
    ∃ μ : K, M = μ • (1 : Matrix (Fin 2) (Fin 2) K) := by
  have hne : M.trace ^ 2 - 1 ≠ 0 := sub_ne_zero.mpr ht
  have key : (M.trace ^ 2 - 1) • M = (c + M.trace) • (1 : Matrix (Fin 2) (Fin 2) K) := by
    have e := cube_eq M hdet
    rw [h] at e
    rw [add_smul, e]
    abel
  have e := fun i j => congrFun (congrFun key i) j
  have e00 := e 0 0
  have e01 := e 0 1
  have e10 := e 1 0
  have e11 := e 1 1
  simp only [smul_apply, smul_eq_mul, one_apply_eq, one_apply_ne (show (0 : Fin 2) ≠ 1 by decide),
    one_apply_ne (show (1 : Fin 2) ≠ 0 by decide), mul_zero, mul_one] at e00 e01 e10 e11
  refine ⟨M 0 0, eq_smul_one_of_entries M ((mul_eq_zero.mp e01).resolve_left hne)
    ((mul_eq_zero.mp e10).resolve_left hne) (mul_left_cancel₀ hne (e00.trans e11.symm))⟩

/-- Determinant of a scalar `2 × 2` matrix. -/
theorem det_smul_one (μ : K) : (μ • (1 : Matrix (Fin 2) (Fin 2) K)).det = μ ^ 2 := by
  rw [Matrix.det_smul, Matrix.det_one, mul_one, Fintype.card_fin]

/-- A determinant-one scalar `2 × 2` matrix is `±1`. -/
theorem eq_one_or_neg_one_of_scalar (M : Matrix (Fin 2) (Fin 2) K) (hdet : M.det = 1)
    (μ : K) (hμ : M = μ • (1 : Matrix (Fin 2) (Fin 2) K)) : M = 1 ∨ M = -1 := by
  subst hμ
  rw [det_smul_one, pow_two] at hdet
  rcases mul_self_eq_one_iff.mp hdet with h | h
  · left; rw [h, one_smul]
  · right; rw [h, neg_one_smul]

end Cube

/-! ### Hecke shapes -/

section Shapes

variable {K : Type*} [CommRing K] [IsDomain K] [CharZero K]

/-- `[[a, b·rt2], [c·rt2, d]]` with integer `a, b, c, d`. -/
def EvenShape (rt2 : K) (M : Matrix (Fin 2) (Fin 2) K) : Prop :=
  ∃ a b c d : ℤ, M = !![(a : K), (b : K) * rt2; (c : K) * rt2, (d : K)]

/-- `[[a·rt2, b], [c, d·rt2]]` with integer `a, b, c, d`. -/
def OddShape (rt2 : K) (M : Matrix (Fin 2) (Fin 2) K) : Prop :=
  ∃ a b c d : ℤ, M = !![(a : K) * rt2, (b : K); (c : K), (d : K) * rt2]

/-- The two shapes of an element of `H₄`. -/
def HeckeShape (rt2 : K) (M : Matrix (Fin 2) (Fin 2) K) : Prop :=
  EvenShape rt2 M ∨ OddShape rt2 M

omit [CharZero K] in
/-- Product of two even-shape matrices is even-shape. -/
theorem EvenShape.mul {rt2 : K} (hrt2 : rt2 ^ 2 = 2) {M N : Matrix (Fin 2) (Fin 2) K}
    (hM : EvenShape rt2 M) (hN : EvenShape rt2 N) : EvenShape rt2 (M * N) := by
  obtain ⟨a, b, c, d, rfl⟩ := hM
  obtain ⟨a', b', c', d', rfl⟩ := hN
  refine ⟨a * a' + 2 * b * c', a * b' + b * d', c * a' + d * c', 2 * c * b' + d * d', ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination ((b : K) * c') * hrt2
  · ring
  · ring
  · linear_combination ((c : K) * b') * hrt2

omit [CharZero K] in
/-- Product of even-shape and odd-shape is odd-shape. -/
theorem EvenShape.mul_odd {rt2 : K} (hrt2 : rt2 ^ 2 = 2) {M N : Matrix (Fin 2) (Fin 2) K}
    (hM : EvenShape rt2 M) (hN : OddShape rt2 N) : OddShape rt2 (M * N) := by
  obtain ⟨a, b, c, d, rfl⟩ := hM
  obtain ⟨a', b', c', d', rfl⟩ := hN
  refine ⟨a * a' + b * c', a * b' + 2 * b * d', 2 * c * a' + d * c', c * b' + d * d', ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  · ring
  · linear_combination ((b : K) * d') * hrt2
  · linear_combination ((c : K) * a') * hrt2
  · ring

omit [CharZero K] in
/-- Product of odd-shape and even-shape is odd-shape. -/
theorem OddShape.mul_even {rt2 : K} (hrt2 : rt2 ^ 2 = 2) {M N : Matrix (Fin 2) (Fin 2) K}
    (hM : OddShape rt2 M) (hN : EvenShape rt2 N) : OddShape rt2 (M * N) := by
  obtain ⟨a, b, c, d, rfl⟩ := hM
  obtain ⟨a', b', c', d', rfl⟩ := hN
  refine ⟨a * a' + b * c', 2 * a * b' + b * d', c * a' + 2 * d * c', c * b' + d * d', ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  · ring
  · linear_combination ((a : K) * b') * hrt2
  · linear_combination ((d : K) * c') * hrt2
  · ring

omit [CharZero K] in
/-- Product of two odd-shape matrices is even-shape. -/
theorem OddShape.mul {rt2 : K} (hrt2 : rt2 ^ 2 = 2) {M N : Matrix (Fin 2) (Fin 2) K}
    (hM : OddShape rt2 M) (hN : OddShape rt2 N) : EvenShape rt2 (M * N) := by
  obtain ⟨a, b, c, d, rfl⟩ := hM
  obtain ⟨a', b', c', d', rfl⟩ := hN
  refine ⟨2 * a * a' + b * c', a * b' + b * d', c * a' + d * c', c * b' + 2 * d * d', ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination ((a : K) * a') * hrt2
  · ring
  · ring
  · linear_combination ((d : K) * d') * hrt2

omit [CharZero K] in
/-- `HeckeShape` is closed under matrix multiplication. -/
theorem HeckeShape.mul {rt2 : K} (hrt2 : rt2 ^ 2 = 2) {M N : Matrix (Fin 2) (Fin 2) K}
    (hM : HeckeShape rt2 M) (hN : HeckeShape rt2 N) : HeckeShape rt2 (M * N) := by
  rcases hM with hM | hM <;> rcases hN with hN | hN
  · exact Or.inl (hM.mul hrt2 hN)
  · exact Or.inr (hM.mul_odd hrt2 hN)
  · exact Or.inr (hM.mul_even hrt2 hN)
  · exact Or.inl (hM.mul hrt2 hN)

omit [CharZero K] in
/-- Identity matrix has Hecke shape. -/
theorem heckeShape_one (rt2 : K) : HeckeShape rt2 1 :=
  Or.inl ⟨1, 0, 0, 1, by ext i j; fin_cases i <;> fin_cases j <;> simp⟩

omit [CharZero K] in
/-- Inversion generator `S` has Hecke shape. -/
theorem heckeShape_S (rt2 : K) : HeckeShape rt2 (sHecke (K := K)) :=
  Or.inr ⟨0, -1, 1, 0, by ext i j; fin_cases i <;> fin_cases j <;> simp [sHecke]⟩

omit [CharZero K] in
/-- Translation generator `U` has Hecke shape. -/
theorem heckeShape_U (rt2 : K) : HeckeShape rt2 (uHecke rt2) :=
  Or.inl ⟨1, 1, 0, 1, by ext i j; fin_cases i <;> fin_cases j <;> simp [uHecke]⟩

/-- `U⁻¹ : z ↦ z - rt2`. -/
def uHeckeInv (rt2 : K) : Matrix (Fin 2) (Fin 2) K := !![1, -rt2; 0, 1]

omit [CharZero K] in
/-- `U · U⁻¹ = 1`. -/
theorem uHecke_mul_uHeckeInv (rt2 : K) : uHecke rt2 * uHeckeInv rt2 = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [uHecke, uHeckeInv, Matrix.mul_apply]

omit [CharZero K] in
/-- `U⁻¹` has Hecke shape. -/
theorem heckeShape_U_inv (rt2 : K) : HeckeShape rt2 (uHeckeInv rt2) :=
  Or.inl ⟨1, -1, 0, 1, by ext i j; fin_cases i <;> fin_cases j <;> simp [uHeckeInv]⟩

omit [CharZero K] in
/-- Every element of the monoid generated by `S`, `U`, `U⁻¹` (`S⁻¹ = S³`) has a Hecke
shape and determinant `1`. -/
theorem heckeShape_of_mem_closure {rt2 : K} (hrt2 : rt2 ^ 2 = 2) {M : Matrix (Fin 2) (Fin 2) K}
    (hM : M ∈ Submonoid.closure ({sHecke, uHecke rt2, uHeckeInv rt2} :
      Set (Matrix (Fin 2) (Fin 2) K))) :
    HeckeShape rt2 M ∧ M.det = 1 := by
  induction hM using Submonoid.closure_induction with
  | mem x hx =>
    rcases hx with rfl | rfl | rfl
    · exact ⟨heckeShape_S rt2, by simp [sHecke, Matrix.det_fin_two]⟩
    · exact ⟨heckeShape_U rt2, by simp [uHecke, Matrix.det_fin_two]⟩
    · exact ⟨heckeShape_U_inv rt2, by simp [uHeckeInv, Matrix.det_fin_two]⟩
  | one => exact ⟨heckeShape_one rt2, Matrix.det_one⟩
  | mul x y _ _ hx hy =>
      exact ⟨hx.1.mul hrt2 hy.1, by rw [Matrix.det_mul, hx.2, hy.2, one_mul]⟩

private lemma zmod2_even_trace (x y z w : ZMod 2) (h1 : x * w - 2 * y * z = 1) :
    (x + w) ^ 2 ≠ 1 := by
  revert x y z w; decide

private lemma zmod2_two_mul (k : ZMod 2) : 2 * k ≠ 1 := by
  revert k; decide

/-- No Hecke-shaped matrix of determinant `1` has trace `±1`. -/
theorem trace_sq_ne_one {rt2 : K} (hrt2 : rt2 ^ 2 = 2) {M : Matrix (Fin 2) (Fin 2) K}
    (hM : HeckeShape rt2 M) (hdet : M.det = 1) :
    M.trace ^ 2 ≠ 1 := by
  rcases hM with ⟨a, b, c, d, rfl⟩ | ⟨a, b, c, d, rfl⟩
  · rw [Matrix.det_fin_two_of] at hdet
    rw [Matrix.trace_fin_two_of]
    intro ht
    have hz : ((a * d - 2 * b * c : ℤ) : K) = 1 := by
      push_cast; linear_combination hdet + ((b : K) * c) * hrt2
    have hz' : a * d - 2 * b * c = 1 := by exact_mod_cast hz
    have htR : (((a + d) ^ 2 : ℤ) : K) = 1 := by
      push_cast; linear_combination ht
    have ht' : (a + d) ^ 2 = 1 := by exact_mod_cast htR
    have h1 := congrArg (Int.cast : ℤ → ZMod 2) hz'
    have h2 := congrArg (Int.cast : ℤ → ZMod 2) ht'
    push_cast at h1 h2
    exact zmod2_even_trace _ _ _ _ h1 h2
  · rw [Matrix.trace_fin_two_of]
    intro ht
    have hz : ((2 * (a + d) ^ 2 : ℤ) : K) = 1 := by
      push_cast; linear_combination ht - ((a : K) + d) ^ 2 * hrt2
    have hz' : 2 * (a + d) ^ 2 = 1 := by exact_mod_cast hz
    have h1 := congrArg (Int.cast : ℤ → ZMod 2) hz'
    push_cast at h1
    exact zmod2_two_mul _ h1

/-- `H₄` has no element of order `3` in `PSL(2, K)`: a Hecke-shaped `M` of determinant `1`
with `M³ = ±1` is `±1`. -/
theorem eq_one_or_neg_one_of_pow_three {rt2 : K} (hrt2 : rt2 ^ 2 = 2)
    {M : Matrix (Fin 2) (Fin 2) K} (hM : HeckeShape rt2 M)
    (hdet : M.det = 1) (h : M ^ 3 = 1 ∨ M ^ 3 = -1) : M = 1 ∨ M = -1 := by
  obtain ⟨μ, hμ⟩ : ∃ μ : K, M = μ • (1 : Matrix (Fin 2) (Fin 2) K) := by
    rcases h with h | h
    · exact scalar_of_cube_scalar M hdet (trace_sq_ne_one hrt2 hM hdet) 1 (by rw [h, one_smul])
    · exact scalar_of_cube_scalar M hdet (trace_sq_ne_one hrt2 hM hdet) (-1)
        (by rw [h, neg_one_smul])
  exact eq_one_or_neg_one_of_scalar M hdet μ hμ

/-- **(L3)** If `B` is Hecke-shaped of determinant `1` and `A² = ±B³` (the relation `x² = y³`
of `B₃`, lifted from `PSL(2)` to `SL(2)`), then `A` and `B` commute. -/
theorem commute_of_sq_eq_pm_cube {rt2 : K} (hrt2 : rt2 ^ 2 = 2)
    {A B : Matrix (Fin 2) (Fin 2) K}
    (hB : HeckeShape rt2 B) (dB : B.det = 1) (h : A ^ 2 = B ^ 3 ∨ A ^ 2 = -B ^ 3) :
    A * B = B * A := by
  obtain ⟨ε, hε, hεε⟩ : ∃ ε : K, A ^ 2 = ε • B ^ 3 ∧ ε * ε = 1 := by
    rcases h with h | h
    · exact ⟨1, by rw [h, one_smul], by norm_num⟩
    · exact ⟨-1, by rw [h, neg_one_smul], by norm_num⟩
  by_cases hs : ∃ μ : K, A ^ 2 = μ • (1 : Matrix (Fin 2) (Fin 2) K)
  · obtain ⟨μ, hμ⟩ := hs
    have hB3 : B ^ 3 = (ε * μ) • (1 : Matrix (Fin 2) (Fin 2) K) := by
      rw [MulAction.mul_smul, ← hμ, hε, smul_smul, hεε, one_smul]
    obtain ⟨ν, rfl⟩ := scalar_of_cube_scalar B dB (trace_sq_ne_one hrt2 hB dB) _ hB3
    rw [Matrix.mul_smul, Matrix.smul_mul, mul_one, one_mul]
  · push_neg at hs
    refine commute_of_commute_nonscalar (A ^ 2) A B hs ?_ ?_
    · rw [← pow_succ', ← pow_succ]
    · rw [hε, Matrix.mul_smul, Matrix.smul_mul, ← pow_succ', ← pow_succ]

end Shapes

end QOU.BringHecke
