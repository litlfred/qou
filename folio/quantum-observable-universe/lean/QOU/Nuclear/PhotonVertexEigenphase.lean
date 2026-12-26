import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases

/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
-/

set_option autoImplicit false

/-!
# The V_(2,1) eigenphase of the photon vertex and of the γγ base V³

The photon's pair-production vertex is `V = σ₀σ₁⁻¹` (owner ruling 2026-11-20), and the
scored Q_β base is `V³` (`docs/audits/2026-11-20-qbeta-flavour-weight-split.md`). This file
computes the trace and determinant of `V` and `V³` on the two-dimensional Hecke block
`V_(2,1)`, using only the Hecke relation and the four character values that define that block.

Results (generic `[CommRing R]`, `h = q − q⁻¹`):

* `det_vertex`         : det V = 1.
* `trace_vertex`       : tr V = −(1 + h²).
* `trace_cube_of_det_one` : a 2×2 matrix with det 1 has tr M³ = (tr M)³ − 3 tr M.
* `two_sub_trace_vertex_cube` : 2 − tr V³ = h⁴ (h² + 3).
* `qInt_three_eq`      : h² + 3 = q² + 1 + q⁻² = [3]_q (symmetric q-integer).

Ordered-field Chebyshev / Pell consequences (purely algebraic, zero transcendental functions):

* `vertex_cube_elliptic` : if h ≠ 0 and h² < 1 then −2 < tr V³ < 2.
* `trace_pow_eq_chebyshev` : `tr Mⁿ = 2 Tₙ(tr M / 2)` over any characteristic-zero field.
* `trace_pow_pell_identities` : `tr(Mⁿ)² + (4 − tr(M)²) U_{n−1}(tr M / 2)² = 4`, the algebraic
  Chebyshev–Pell identity `1 − Tₙ(x)² = (1 − x²) U_{n−1}(x)²`.
* `abs_trace_pow_le_two` & `tower_bracket_le_three` : over any strict linear ordered field,
  `|tr M| ≤ 2` implies `|tr Mⁿ| ≤ 2` and `|1 + tr V^{3k}| ≤ 3` for all `k`.

No empirical input appears anywhere in this file.
-/

namespace QOU.QBeta.PhotonVertexEigenphase

open Matrix

variable {R : Type*} [CommRing R]

/-- Cayley–Hamilton for 2×2 matrices of determinant one, at the third power. -/
theorem trace_cube_of_det_one (M : Matrix (Fin 2) (Fin 2) R) (hM : M.det = 1) :
    (M ^ 3).trace = M.trace ^ 3 - 3 * M.trace := by
  rw [Matrix.det_fin_two] at hM
  simp only [pow_succ, pow_zero, Matrix.one_mul, Matrix.trace_fin_two, Matrix.mul_apply,
    Fin.sum_univ_two]
  linear_combination (-3 * (M 0 0 + M 1 1)) * hM

/-- The data of the V_(2,1) block: two matrices satisfying the Hecke relation
`σ² = h σ + 1`, with the character values `χ(σ) = h`, `det σ = −1` and
`χ(σ₀σ₁) = −1`. -/
structure HeckeBlock (h : R) where
  S0 : Matrix (Fin 2) (Fin 2) R
  S1 : Matrix (Fin 2) (Fin 2) R
  hecke1 : S1 * S1 = h • S1 + 1
  tr0 : S0.trace = h
  det0 : S0.det = -1
  det1 : S1.det = -1
  tr01 : (S0 * S1).trace = -1

/-- `σ₁⁻¹ = σ₁ − h` in the block, so the vertex is `V = σ₀ (σ₁ − h)`. -/
def vertex {h : R} (B : HeckeBlock h) : Matrix (Fin 2) (Fin 2) R :=
  B.S0 * (B.S1 - h • (1 : Matrix (Fin 2) (Fin 2) R))

theorem s1_mul_inv {h : R} (B : HeckeBlock h) :
    B.S1 * (B.S1 - h • (1 : Matrix (Fin 2) (Fin 2) R)) = 1 := by
  rw [Matrix.mul_sub, B.hecke1, Matrix.mul_smul, Matrix.mul_one]
  abel

theorem det_vertex {h : R} (B : HeckeBlock h) : (vertex B).det = 1 := by
  have h1 := congrArg Matrix.det (s1_mul_inv B)
  rw [Matrix.det_mul, B.det1, Matrix.det_one] at h1
  have h2 : (B.S1 - h • (1 : Matrix (Fin 2) (Fin 2) R)).det = -1 := by
    linear_combination -h1
  rw [vertex, Matrix.det_mul, B.det0, h2]
  ring

theorem trace_vertex {h : R} (B : HeckeBlock h) : (vertex B).trace = -(1 + h ^ 2) := by
  rw [vertex, Matrix.mul_sub, Matrix.trace_sub, Matrix.mul_smul, Matrix.mul_one,
    Matrix.trace_smul, B.tr01, B.tr0, smul_eq_mul]
  ring

theorem two_sub_trace_vertex_cube {h : R} (B : HeckeBlock h) :
    2 - (vertex B ^ 3).trace = h ^ 4 * (h ^ 2 + 3) := by
  rw [trace_cube_of_det_one _ (det_vertex B), trace_vertex B]
  ring

/-- `h² + 3` is the symmetric quantum integer `[3]_q = q² + 1 + q⁻²`. -/
theorem qInt_three_eq (q qi : R) (hq : q * qi = 1) :
    (q - qi) ^ 2 + 3 = q ^ 2 + 1 + qi ^ 2 := by
  linear_combination (-2 : R) * hq

/-- Ordered-ring slice: for `0 < h² < 1` the block of `V³` lies strictly inside `(-2, 2)`. -/
theorem vertex_cube_elliptic {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {h : K} (B : HeckeBlock h) (hh : h ≠ 0) (hsmall : h ^ 2 < 1) :
    -2 < (vertex B ^ 3).trace ∧ (vertex B ^ 3).trace < 2 := by
  have key := two_sub_trace_vertex_cube B
  have hpos : 0 < h ^ 2 := by positivity
  have h4 : 0 < h ^ 4 * (h ^ 2 + 3) := by positivity
  have _ := hh
  constructor
  · have hx2 : h ^ 2 * h ^ 2 < 1 := by nlinarith
    have hlt : h ^ 4 * (h ^ 2 + 3) < 4 := by
      have e : h ^ 4 * (h ^ 2 + 3) = (h ^ 2 * h ^ 2) * (h ^ 2 + 3) := by ring
      rw [e]
      calc (h ^ 2 * h ^ 2) * (h ^ 2 + 3) < 1 * 4 :=
            mul_lt_mul'' hx2 (by linarith) (by positivity) (by positivity)
        _ = 4 := by norm_num
    linarith
  · linarith

/-! ### The whole γγ tower `V^{3k}`

The flavour split on a weight space `W ≅ V_3 ⊕ V_(2,1)` is
`ε_flavour(V^{3k}) = −h·(1 + tr_{V_(2,1)} V^{3k}) / [2]_q³` (σ acts as `q` on `V_3`, so `V`
acts as `1` there). The results below bound the bracket for every `k`: `|1 + tr V^{3k}| ≤ 3`
purely from the algebraic Chebyshev–Pell identity `4 − tr(Mⁿ)² = (4 − tr(M)²) U_{n−1}(tr M / 2)²`. -/

/-- Cayley–Hamilton: a 2×2 matrix of determinant one satisfies `M² = (tr M) M − 1`. -/
theorem sq_of_det_one (M : Matrix (Fin 2) (Fin 2) R) (hM : M.det = 1) :
    M * M = M.trace • M - 1 := by
  rw [Matrix.det_fin_two] at hM
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.trace_fin_two] <;>
    first | linear_combination (-1 : R) * hM | ring

theorem trace_pow_add_two (M : Matrix (Fin 2) (Fin 2) R) (hM : M.det = 1) (n : ℕ) :
    (M ^ (n + 2)).trace = M.trace * (M ^ (n + 1)).trace - (M ^ n).trace := by
  rw [pow_add, sq, sq_of_det_one M hM, Matrix.mul_sub, Matrix.mul_smul, Matrix.mul_one,
    ← pow_succ, Matrix.trace_sub, Matrix.trace_smul, smul_eq_mul]

/-- Companion Chebyshev sequence `U_{n-1}(t / 2)` for the trace parameter `t = 2 x`. -/
def pellU {S : Type*} [CommRing S] (t : S) : ℕ → S
  | 0 => 0
  | 1 => 1
  | n + 2 => t * pellU t (n + 1) - pellU t n

open Polynomial Polynomial.Chebyshev in
/-- `tr Mⁿ = 2 Tₙ(tr M / 2)` for a 2×2 matrix of determinant one over any characteristic-zero field. -/
theorem trace_pow_eq_chebyshev {K : Type*} [Field K] [CharZero K]
    (M : Matrix (Fin 2) (Fin 2) K) (hM : M.det = 1) (n : ℕ) :
    (M ^ n).trace = 2 * (T K (n : ℤ)).eval (M.trace / 2) := by
  have key : ∀ m : ℕ, (M ^ m).trace = 2 * (T K (m : ℤ)).eval (M.trace / 2) ∧
      (M ^ (m + 1)).trace = 2 * (T K ((m + 1 : ℕ) : ℤ)).eval (M.trace / 2) := by
    intro m
    induction m with
    | zero =>
      refine ⟨?_, ?_⟩
      · norm_num [Matrix.trace_one]
      · simp
        exact (mul_div_cancel₀ M.trace two_ne_zero).symm
    | succ m ih =>
      refine ⟨ih.2, ?_⟩
      rw [trace_pow_add_two M hM, ih.1, ih.2]
      have e : ((m + 1 + 1 : ℕ) : ℤ) = (m : ℤ) + 2 := by push_cast; ring
      have e1 : ((m + 1 : ℕ) : ℤ) = (m : ℤ) + 1 := by push_cast; ring
      rw [e, e1, T_add_two]
      simp only [eval_sub, eval_mul, eval_X, eval_ofNat]
      ring
  exact (key n).1

/-- Coupled Chebyshev–Pell identities for `(M ^ n).trace` and `pellU M.trace n`:
`tr(Mⁿ)² + (4 − tr(M)²) · pellU(tr M, n)² = 4`, equivalent after dividing by `4` to
`1 − Tₙ(x)² = (1 − x²) U_{n−1}(x)²` at `x = tr(M) / 2`.

Over any commutative ring, with no hypothesis on `2`: the first two identities hold because both
sides satisfy the recurrence `s_{n+2} = t s_{n+1} − s_n` with the same two first terms, and the
third is `4` times Cassini's identity `U_{n+1}² − t U_{n+1} U_n + U_n² = 1`. -/
theorem trace_pow_pell_identities {K : Type*} [CommRing K]
    (M : Matrix (Fin 2) (Fin 2) K) (hM : M.det = 1) (n : ℕ) :
    2 * (M ^ (n + 1)).trace = M.trace * (M ^ n).trace - (4 - M.trace ^ 2) * pellU M.trace n ∧
    2 * pellU M.trace (n + 1) = (M ^ n).trace + M.trace * pellU M.trace n ∧
    (M ^ n).trace ^ 2 + (4 - M.trace ^ 2) * pellU M.trace n ^ 2 = 4 := by
  have a0 : (M ^ 0).trace = 2 := by norm_num [Matrix.trace_one]
  have a1 : (M ^ 1).trace = M.trace := by rw [pow_one]
  have a2 : (M ^ 2).trace = M.trace * M.trace - 2 := by rw [trace_pow_add_two M hM 0, a1, a0]
  have p0 : pellU M.trace 0 = 0 := rfl
  have p1 : pellU M.trace 1 = 1 := rfl
  have p2 : pellU M.trace 2 = M.trace * 1 - 0 := rfl
  -- the first two identities, by two-step induction
  have two : ∀ m,
      (2 * (M ^ (m + 1)).trace = M.trace * (M ^ m).trace - (4 - M.trace ^ 2) * pellU M.trace m) ∧
      (2 * (M ^ (m + 2)).trace =
        M.trace * (M ^ (m + 1)).trace - (4 - M.trace ^ 2) * pellU M.trace (m + 1)) ∧
      (2 * pellU M.trace (m + 1) = (M ^ m).trace + M.trace * pellU M.trace m) ∧
      (2 * pellU M.trace (m + 2) = (M ^ (m + 1)).trace + M.trace * pellU M.trace (m + 1)) := by
    intro m
    induction m with
    | zero =>
      simp only [zero_add]
      rw [a0, a1, a2, p0, p1, p2]
      exact ⟨by ring, by ring, by ring, by ring⟩
    | succ m ih =>
      obtain ⟨h1, h2, h3, h4⟩ := ih
      have e2 : (M ^ (m + 2)).trace = M.trace * (M ^ (m + 1)).trace - (M ^ m).trace :=
        trace_pow_add_two M hM m
      have e3 : (M ^ (m + 3)).trace = M.trace * (M ^ (m + 2)).trace - (M ^ (m + 1)).trace :=
        trace_pow_add_two M hM (m + 1)
      have v2 : pellU M.trace (m + 2) = M.trace * pellU M.trace (m + 1) - pellU M.trace m := rfl
      have v3 : pellU M.trace (m + 3) = M.trace * pellU M.trace (m + 2) - pellU M.trace (m + 1) :=
        rfl
      refine ⟨h2, ?_, h4, ?_⟩
      · show 2 * (M ^ (m + 3)).trace =
          M.trace * (M ^ (m + 2)).trace - (4 - M.trace ^ 2) * pellU M.trace (m + 2)
        rw [e3]
        linear_combination M.trace * h2 - h1 - M.trace * e2 + (4 - M.trace ^ 2) * v2
      · show 2 * pellU M.trace (m + 3) = (M ^ (m + 2)).trace + M.trace * pellU M.trace (m + 2)
        rw [v3]
        linear_combination M.trace * h4 - h3 - e2 - M.trace * v2
  -- Cassini's identity for `pellU`
  have cas : ∀ m, pellU M.trace (m + 1) ^ 2 - M.trace * pellU M.trace (m + 1) * pellU M.trace m +
      pellU M.trace m ^ 2 = 1 := by
    intro m
    induction m with
    | zero => rw [p0, p1]; ring
    | succ m ih =>
      have v : pellU M.trace (m + 2) = M.trace * pellU M.trace (m + 1) - pellU M.trace m := rfl
      show pellU M.trace (m + 2) ^ 2 - M.trace * pellU M.trace (m + 2) * pellU M.trace (m + 1) +
        pellU M.trace (m + 1) ^ 2 = 1
      rw [v]; linear_combination ih
  refine ⟨(two n).1, (two n).2.2.1, ?_⟩
  linear_combination (-(M ^ n).trace - 2 * pellU M.trace (n + 1) + M.trace * pellU M.trace n) *
    (two n).2.2.1 + 4 * cas n

/-- Over any strict linear ordered commutative ring, a 2×2 matrix of determinant one with `|tr M| ≤ 2`
has `|tr Mⁿ| ≤ 2` for every `n : ℕ`. -/
theorem abs_trace_pow_le_two {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (M : Matrix (Fin 2) (Fin 2) K) (hM : M.det = 1)
    (ht : |M.trace| ≤ 2) (n : ℕ) : |(M ^ n).trace| ≤ 2 := by
  obtain ⟨h1, h2⟩ := abs_le.mp ht
  have h4 : 0 ≤ 4 - M.trace ^ 2 := by nlinarith
  have hpell := (trace_pow_pell_identities M hM n).2.2
  have hnn : 0 ≤ (4 - M.trace ^ 2) * pellU M.trace n ^ 2 := mul_nonneg h4 (sq_nonneg _)
  have hsq : (M ^ n).trace ^ 2 ≤ (2 : K) ^ 2 := by nlinarith
  have habs : |(M ^ n).trace| ≤ |(2 : K)| := sq_le_sq.mp hsq
  rwa [abs_of_nonneg (by norm_num : (0 : K) ≤ 2)] at habs

/-- The γγ tower bracket over any strict linear ordered field:
`|1 + tr_{V_(2,1)} V^{3k}| ≤ 3` for every `k`. -/
theorem tower_bracket_le_three {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {h : K} (B : HeckeBlock h) (hh : h ≠ 0) (hsmall : h ^ 2 < 1)
    (k : ℕ) : |1 + (vertex B ^ (3 * k)).trace| ≤ 3 := by
  have hdet : (vertex B ^ 3).det = 1 := by rw [Matrix.det_pow, det_vertex B]; norm_num
  obtain ⟨l, u⟩ := vertex_cube_elliptic B hh hsmall
  have ht : |(vertex B ^ 3).trace| ≤ 2 := abs_le.mpr ⟨by linarith, by linarith⟩
  have hk := abs_trace_pow_le_two _ hdet ht k
  rw [← pow_mul] at hk
  calc |1 + (vertex B ^ (3 * k)).trace| ≤ |(1 : K)| + |(vertex B ^ (3 * k)).trace| :=
        abs_add_le _ _
    _ ≤ 3 := by rw [abs_one]; linarith

end QOU.QBeta.PhotonVertexEigenphase
