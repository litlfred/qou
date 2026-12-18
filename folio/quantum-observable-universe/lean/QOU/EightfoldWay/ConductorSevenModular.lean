import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# Conductor-7 modular data: a complex 3-dimensional representation of `PSL(2,7)`

N = 3 front (`qou-dm8q`), level selection. The flavour lead (#11307,
`FiniteFlavourCandidates.complex_three_iff`) forces level `p = 7` *once* flavour sits in a
`PSL(2,p)` quotient of `B₃`. The native route proposed by the degree-five thread (#11360) is
the congruence property of modular categories (Ng–Schauenburg 2010, cited): the
`SL(2,ℤ)` action, through which `B₃` acts (`σ₁ ↦ T`, `σ₂ ↦ S T⁻¹ S⁻¹` up to normalisation),
factors through `SL(2, ℤ/N)` with `N` the order of the twist `T`.

This file supplies the explicit data at conductor `N = 7`, over any field `K` with a primitive
7th root `ζ` (hypothesis `hΦ : 1 + ζ + ⋯ + ζ⁶ = 0`):

* `T = diag(ζ², ζ, ζ⁴)` and `√-7 · S = (ζ^(3ab) − ζ^(−3ab))_{a,b ∈ {1,2,3}}` (the odd part of
  the Weil representation of `SL(2, 𝔽₇)`).
* `psl27_relations`: `S² = 1`, `T⁷ = 1`, `(ST)³ = 1`, `(ST⁴)⁴ = 1` with `S = δ⁻¹ (√-7 S)`,
  `δ = 1 + 2(ζ + ζ² + ζ⁴)`, `δ² = -7`. These are the defining relations of `PSL(2,7)`
  (Coxeter–Moser, *Generators and Relations* §7.5, cited), so `S, T` generate a 3-dimensional
  representation of a quotient of `PSL(2,7)`, which is simple, hence of `PSL(2,7)` itself once
  the image is nontrivial (`T ≠ 1`).
* `trace_T_ne_trace_T_inv`: `(tr T − tr T⁻¹)² = −7`, so in characteristic `≠ 7`
  `tr T ≠ tr T⁻¹`: the representation is **not self-dual**, `Hom(𝟙, W ⊗ W) = 0` on the
  `⟨T⟩`-character level. This is the complex 3 of `FiniteFlavourCandidates`.

Identification of this data with the rank-3 modular category `SO(3)₅` / `(A₁,5)½`
(Rowell–Stong–Wang 2009) is cited, not formalised. Tier: proved (relations, non-self-duality);
cited (presentation of `PSL(2,7)`, the congruence property, the category identification).
No measured input.
-/

set_option maxHeartbeats 4000000
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false

namespace QOU.EightfoldWay.ConductorSevenModular

variable {K : Type*} [Field K] (ζ : K)

/-- The scaled modular `S`-matrix `√-7 · S` at conductor 7 (Weil representation, odd part). -/
def kS : Matrix (Fin 3) (Fin 3) K := !![-ζ^4 + ζ^3, ζ^6 - ζ, -ζ^5 + ζ^2; ζ^6 - ζ, ζ^5 - ζ^2, ζ^4 - ζ^3; -ζ^5 + ζ^2, ζ^4 - ζ^3, ζ^6 - ζ]

/-- The modular `T`-matrix, twists `ζ^(2a²)`, `a = 1, 2, 3`. -/
def kT : Matrix (Fin 3) (Fin 3) K := !![ζ^2, 0, 0; 0, ζ, 0; 0, 0, ζ^4]

/-- Reduced product `kS * kS`. -/
def kSS : Matrix (Fin 3) (Fin 3) K := !![-7, 0, 0; 0, -7, 0; 0, 0, -7]

/-- Reduced product `kT * kT`. -/
def kT2 : Matrix (Fin 3) (Fin 3) K := !![ζ^4, 0, 0; 0, ζ^2, 0; 0, 0, ζ]

/-- Reduced product `kT2 * kT2`. -/
def kT4 : Matrix (Fin 3) (Fin 3) K := !![ζ, 0, 0; 0, ζ^4, 0; 0, 0, ζ^2]

/-- Reduced product `kT4 * kT2`. -/
def kT6 : Matrix (Fin 3) (Fin 3) K := !![ζ^5, 0, 0; 0, -ζ^5 - ζ^4 - ζ^3 - ζ^2 - ζ - 1, 0; 0, 0, ζ^3]

/-- Reduced product `kT6 * kT`. -/
def kT7 : Matrix (Fin 3) (Fin 3) K := !![1, 0, 0; 0, 1, 0; 0, 0, 1]

/-- Reduced product `kS * kT`. -/
def kA : Matrix (Fin 3) (Fin 3) K := !![2*ζ^5 + ζ^4 + ζ^3 + ζ^2 + ζ + 1, 1 - ζ^2, -ζ^5 - ζ^4 - ζ^3 - 2*ζ^2 - ζ - 1; -ζ^3 + ζ, -ζ^5 - ζ^4 - 2*ζ^3 - ζ^2 - ζ - 1, ζ - 1; ζ^4 - 1, ζ^5 - ζ^4, -ζ^5 + ζ^3]

/-- Reduced product `kA * kA`. -/
def kA2 : Matrix (Fin 3) (Fin 3) K := !![4*ζ^5 + 2*ζ^3 + 3*ζ^2 + 3*ζ + 2, ζ^5 - 3*ζ^3 - ζ^2 - ζ - 3, -2*ζ^5 - ζ^3 + 2*ζ^2 + 2*ζ - 1; -ζ^5 - 4*ζ^4 - 2*ζ^3 - 2*ζ^2 - 4*ζ - 1, -2*ζ^5 - ζ^4 - 4*ζ^3 - 4*ζ^2 - ζ - 2, 4*ζ^5 + 2*ζ^4 + ζ^3 + ζ^2 + 2*ζ + 4; -3*ζ^5 - 2*ζ^4 - 4*ζ^3 - 2*ζ^2 - 3*ζ, ζ^5 + 3*ζ^4 - ζ^3 + 3*ζ^2 + ζ, -2*ζ^5 + ζ^4 + 2*ζ^3 + ζ^2 - 2*ζ]

/-- Reduced product `kA2 * kA`. -/
def kA3 : Matrix (Fin 3) (Fin 3) K := !![-14*ζ^4 - 14*ζ^2 - 14*ζ - 7, 0, 0; 0, -14*ζ^4 - 14*ζ^2 - 14*ζ - 7, 0; 0, 0, -14*ζ^4 - 14*ζ^2 - 14*ζ - 7]

/-- Reduced product `kS * kT4`. -/
def kB : Matrix (Fin 3) (Fin 3) K := !![-ζ^5 + ζ^4, -ζ^5 + ζ^3, ζ^4 - 1; 1 - ζ^2, ζ^5 + ζ^4 + ζ^3 + 2*ζ^2 + ζ + 1, -2*ζ^5 - ζ^4 - ζ^3 - ζ^2 - ζ - 1; ζ^5 + ζ^4 + 2*ζ^3 + ζ^2 + ζ + 1, ζ - 1, -ζ^3 + ζ]

/-- Reduced product `kB * kB`. -/
def kB2 : Matrix (Fin 3) (Fin 3) K := !![-3*ζ^5 - ζ^4 - ζ^3 - 3*ζ^2 + 1, 2*ζ^5 + ζ^3 - 2*ζ^2 - 2*ζ + 1, 2*ζ^5 - 2*ζ^4 + 2*ζ^3 - ζ - 1; 3*ζ^4 + 2*ζ^3 + 4*ζ^2 + 2*ζ + 3, 2*ζ^5 + 3*ζ^4 + 3*ζ^3 + 2*ζ^2 + 4, ζ^5 + 4*ζ^4 + 2*ζ^3 + 2*ζ^2 + 4*ζ + 1; ζ^5 + 3*ζ^4 - ζ^3 + 3*ζ^2 + ζ, -2*ζ^5 - 2*ζ^4 - 3*ζ^2 - 4*ζ - 3, ζ^5 - 2*ζ^4 - 2*ζ^3 + ζ^2 + 2]

/-- Reduced product `kB2 * kB2`. -/
def kB4 : Matrix (Fin 3) (Fin 3) K := !![49, 0, 0; 0, 49, 0; 0, 0, 49]

/-- `(√-7 S)² = -7`. -/
theorem kS_sq (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) : (kS ζ) * (kS ζ) = (kSS (K := K)) := by
  ext i j; fin_cases i <;> fin_cases j
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS] <;> linear_combination (ζ^6 - ζ^5 + ζ^4 - ζ^3 + ζ^2 - 7*ζ + 7) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS] <;> linear_combination (ζ^5 - 2*ζ^4 + ζ^3) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS] <;> linear_combination (-ζ^5 + 2*ζ^4 - ζ^3) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS] <;> linear_combination (ζ^5 - 2*ζ^4 + ζ^3) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS] <;> linear_combination (ζ^6 - ζ^5 + ζ^4 - ζ^3 + ζ^2 - 7*ζ + 7) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS] <;> linear_combination (-ζ^5 + 2*ζ^4 - ζ^3) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS] <;> linear_combination (-ζ^5 + 2*ζ^4 - ζ^3) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS] <;> linear_combination (-ζ^5 + 2*ζ^4 - ζ^3) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS] <;> linear_combination (ζ^6 - ζ^5 + ζ^4 - ζ^3 + ζ^2 - 7*ζ + 7) * hΦ

/-- `T²`. -/
theorem kT_sq (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) : (kT ζ) * (kT ζ) = (kT2 ζ) := by
  ext i j; fin_cases i <;> fin_cases j
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2] <;> linear_combination (ζ^2 - ζ) * hΦ

/-- `T⁴`. -/
theorem kT_four (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) : (kT2 ζ) * (kT2 ζ) = (kT4 ζ) := by
  ext i j; fin_cases i <;> fin_cases j
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4] <;> linear_combination (ζ^2 - ζ) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4] <;> ring

/-- `T⁶ = T⁻¹`. -/
theorem kT_six (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) : (kT4 ζ) * (kT2 ζ) = (kT6 ζ) := by
  ext i j; fin_cases i <;> fin_cases j
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6] <;> linear_combination (1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6] <;> ring

/-- `T⁷ = 1`. -/
theorem kT_seven (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) : (kT6 ζ) * (kT ζ) = (kT7 (K := K)) := by
  ext i j; fin_cases i <;> fin_cases j
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7] <;> linear_combination (ζ - 1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7] <;> linear_combination (-1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7] <;> linear_combination (ζ - 1) * hΦ

/-- `A = (√-7 S) T`. -/
theorem kST (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) : (kS ζ) * (kT ζ) = (kA ζ) := by
  ext i j; fin_cases i <;> fin_cases j
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA] <;> linear_combination (-1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA] <;> linear_combination (ζ - 1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA] <;> linear_combination (-ζ^3 + ζ^2 + 1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA] <;> linear_combination (ζ^2 - ζ) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA] <;> linear_combination (1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA] <;> linear_combination (ζ^2 - 2*ζ + 1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA] <;> linear_combination (1 - ζ) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA] <;> linear_combination (ζ^4 - ζ^3) * hΦ

/-- `A²`. -/
theorem kST2 (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) : (kA ζ) * (kA ζ) = (kA2 ζ) := by
  ext i j; fin_cases i <;> fin_cases j
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2] <;> linear_combination (4*ζ^4 - ζ^3 + ζ^2 + ζ) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2] <;> linear_combination (-ζ^4 + ζ^3 - 2*ζ + 3) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2] <;> linear_combination (-ζ^4 - ζ^3 - 2*ζ^2 - 2*ζ - 1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2] <;> linear_combination (-ζ^2 + ζ + 2) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2] <;> linear_combination (ζ^4 + ζ^3 + 3*ζ^2 + ζ + 3) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2] <;> linear_combination (ζ^2 - 3) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2] <;> linear_combination (ζ^3 - ζ^2 + 3*ζ - 1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2] <;> linear_combination (-2*ζ^4 + 3*ζ^3 - ζ^2 - 1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2] <;> linear_combination (ζ^4 - 2*ζ^3 - 2*ζ^2 + 2*ζ + 1) * hΦ

/-- `A³ = (√-7)³ · 1`. -/
theorem kST3 (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) : (kA2 ζ) * (kA ζ) = (kA3 ζ) := by
  ext i j; fin_cases i <;> fin_cases j
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3] <;> linear_combination (8*ζ^4 - 6*ζ^3 + 5*ζ^2 + 4*ζ + 10) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3] <;> linear_combination (-3*ζ^4 + 4*ζ^3 - ζ^2 + 2*ζ + 5) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3] <;> linear_combination (-2*ζ^4 - 2*ζ^3 - 3*ζ^2 - 8*ζ + 1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3] <;> linear_combination (-2*ζ^4 - 3*ζ^3 - 4*ζ - 5) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3] <;> linear_combination (6*ζ^4 - 5*ζ^3 + 7*ζ^2 + 5*ζ + 8) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3] <;> linear_combination (-3*ζ^4 + 6*ζ^3 + 7*ζ^2 + ζ + 3) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3] <;> linear_combination (-6*ζ^4 - 3*ζ^3 - 4*ζ^2 - ζ) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3] <;> linear_combination (-3*ζ^4 + 2*ζ^3 - 2*ζ^2 - 4*ζ) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3] <;> linear_combination (5*ζ^4 - ζ^3 + ζ^2 + 9*ζ + 7) * hΦ

/-- `B = (√-7 S) T⁴`. -/
theorem kST4 (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) : (kS ζ) * (kT4 ζ) = (kB ζ) := by
  ext i j; fin_cases i <;> fin_cases j
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB] <;> ring
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB] <;> linear_combination (ζ^4 - ζ^3) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB] <;> linear_combination (1 - ζ) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB] <;> linear_combination (ζ - 1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB] <;> linear_combination (ζ^3 - ζ^2 - 1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB] <;> linear_combination (1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB] <;> linear_combination (-1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB] <;> linear_combination (ζ^2 - 2*ζ + 1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB] <;> linear_combination (ζ^2 - ζ) * hΦ

/-- `B²`. -/
theorem kST4_2 (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) : (kB ζ) * (kB ζ) = (kB2 ζ) := by
  ext i j; fin_cases i <;> fin_cases j
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB, kB2] <;> linear_combination (ζ^4 - 2*ζ^3 + 3*ζ^2 + ζ - 2) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB, kB2] <;> linear_combination (-2*ζ^3 + ζ^2 + ζ) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB, kB2] <;> linear_combination (2*ζ^4 - 2*ζ^3 - ζ + 1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB, kB2] <;> linear_combination (-2*ζ^4 - ζ^3 - 3*ζ^2 - 3) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB, kB2] <;> linear_combination (ζ^4 + ζ^3 + ζ^2 + 4*ζ - 2) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB, kB2] <;> linear_combination (-2*ζ^4 - ζ^3 + ζ^2 - 4*ζ - 3) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB, kB2] <;> linear_combination (-ζ^4 + ζ^3 - 2*ζ^2 + 2*ζ - 1) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB, kB2] <;> linear_combination (-ζ^4 + ζ + 2) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB, kB2] <;> linear_combination (ζ^3 + ζ - 2) * hΦ

/-- `B⁴ = 49 · 1`. -/
theorem kST4_4 (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) : (kB2 ζ) * (kB2 ζ) = (kB4 (K := K)) := by
  ext i j; fin_cases i <;> fin_cases j
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB, kB2, kB4] <;> linear_combination (11*ζ^4 + 5*ζ^3 - 11*ζ^2 + 40*ζ - 45) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB, kB2, kB4] <;> linear_combination (-6*ζ^4 + 10*ζ^3 - ζ^2 - 11*ζ + 8) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB, kB2, kB4] <;> linear_combination (-2*ζ^4 + 8*ζ^3 - 5*ζ^2 + ζ - 2) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB, kB2, kB4] <;> linear_combination (ζ^4 + 3*ζ^3 + 13*ζ^2 - 4*ζ + 15) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB, kB2, kB4] <;> linear_combination (2*ζ^4 + 6*ζ^3 + 5*ζ^2 + 13*ζ - 33) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB, kB2, kB4] <;> linear_combination (3*ζ^4 + 16*ζ^3 - 10*ζ^2 + 16*ζ + 3) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB, kB2, kB4] <;> linear_combination (-2*ζ^4 - 13*ζ^3 - 5*ζ^2 - 6*ζ - 9) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB, kB2, kB4] <;> linear_combination (-4*ζ^4 + 2*ζ^3 - 3*ζ^2 - 5*ζ - 18) * hΦ
  · simp [Matrix.mul_apply, Fin.sum_univ_three, kS, kT, kSS, kT2, kT4, kT6, kT7, kA, kA2, kA3, kB, kB2, kB4] <;> linear_combination (ζ^4 - 11*ζ^3 - 8*ζ^2 + 31*ζ - 48) * hΦ

/-- `δ = 1 + 2(ζ + ζ² + ζ⁴)` squares to `-7`. -/
theorem delta_sq (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) :
    (1 + 2 * (ζ + ζ^2 + ζ^4)) ^ 2 = (-7 : K) := by
  linear_combination (4*ζ^2 - 4*ζ + 8) * hΦ

/-- **Non-self-duality.** `(tr T − tr T⁻¹)² = −7`, with `T⁻¹ = T⁶`. -/
theorem trace_T_sub_trace_T_inv_sq (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) :
    (Matrix.trace (kT ζ) - Matrix.trace (kT6 ζ)) ^ 2 = (-7 : K) := by
  simp [Matrix.trace, Fin.sum_univ_three, kT, kT6]
  linear_combination (4*ζ^2 - 4*ζ + 8) * hΦ

/-- In characteristic `≠ 7` the character of `W` differs from that of `W*` at `T`. -/
theorem trace_T_ne_trace_T_inv (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0)
    (h7 : (7 : K) ≠ 0) : Matrix.trace (kT ζ) ≠ Matrix.trace (kT6 ζ) := by
  intro h
  have := trace_T_sub_trace_T_inv_sq ζ hΦ
  rw [h, sub_self] at this
  exact h7 (by linear_combination this)

theorem kSS_eq : kSS (K := K) = (-7 : K) • 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [kSS]

theorem kT7_eq : kT7 (K := K) = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [kT7]

theorem kB4_eq : kB4 (K := K) = (49 : K) • 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [kB4]

theorem kA3_eq : kA3 ζ = (-7 * (1 + 2 * (ζ + ζ^2 + ζ^4))) • (1 : Matrix (Fin 3) (Fin 3) K) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [kA3] <;> ring

/-- **The defining relations of `PSL(2,7)`.** With `δ = 1 + 2(ζ + ζ² + ζ⁴)` (`δ² = -7`) and
`S = δ⁻¹ (√-7 S)`: `S² = 1`, `T⁷ = 1`, `(ST)³ = 1`, `(ST⁴)⁴ = 1`. -/
theorem psl27_relations (hΦ : 1 + ζ + ζ^2 + ζ^3 + ζ^4 + ζ^5 + ζ^6 = 0) (h7 : (7 : K) ≠ 0) :
    let δ : K := 1 + 2 * (ζ + ζ^2 + ζ^4)
    (δ⁻¹ • kS ζ) * (δ⁻¹ • kS ζ) = 1 ∧ (kT ζ) ^ 7 = 1 ∧
      ((δ⁻¹ • kS ζ) * kT ζ) ^ 3 = 1 ∧ ((δ⁻¹ • kS ζ) * (kT ζ) ^ 4) ^ 4 = 1 := by
  intro δ
  have hδ2 : δ ^ 2 = -7 := delta_sq ζ hΦ
  have hδ : δ ≠ 0 := by
    intro h; rw [h] at hδ2; exact h7 (by linear_combination hδ2)
  have h7' : (-7 : K) ≠ 0 := by intro e; exact h7 (by linear_combination -e)
  have k3 : ∀ x : K, x ≠ 0 → x ^ 2 = -7 → x⁻¹ ^ 3 * (-7 * x) = 1 := by
    intro x hx h
    have h2 : x⁻¹ ^ 2 = (-7 : K)⁻¹ := by rw [inv_pow, h]
    calc x⁻¹ ^ 3 * (-7 * x) = x⁻¹ ^ 2 * (x⁻¹ * x) * (-7) := by ring
      _ = 1 := by rw [h2, inv_mul_cancel₀ hx, mul_one, inv_mul_cancel₀ h7']
  have k4 : ∀ x : K, x ≠ 0 → x ^ 2 = -7 → x⁻¹ ^ 4 * 49 = 1 := by
    intro x hx h
    have h2 : x⁻¹ ^ 2 = (-7 : K)⁻¹ := by rw [inv_pow, h]
    calc x⁻¹ ^ 4 * 49 = (x⁻¹ ^ 2) ^ 2 * ((-7) * (-7)) := by ring
      _ = 1 := by rw [h2]; field_simp
  have hT2 : (kT ζ) ^ 2 = kT2 ζ := by rw [sq, kT_sq ζ hΦ]
  have hT4 : (kT ζ) ^ 4 = kT4 ζ := by
    rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, hT2, sq, kT_four ζ hΦ]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, kS_sq ζ hΦ, kSS_eq, smul_smul]
    rw [show δ⁻¹ * δ⁻¹ * (-7 : K) = 1 by field_simp; linear_combination -hδ2, one_smul]
  · rw [show (7 : ℕ) = 4 + 2 + 1 from rfl, pow_add, pow_add, hT4, hT2, pow_one,
      kT_six ζ hΦ, kT_seven ζ hΦ, kT7_eq]
  · rw [Matrix.smul_mul, kST ζ hΦ, smul_pow,
      show (kA ζ) ^ 3 = kA ζ * kA ζ * kA ζ by rw [pow_succ, sq],
      kST2 ζ hΦ, kST3 ζ hΦ, kA3_eq, smul_smul]
    rw [show (δ⁻¹ ^ 3 * (-7 * (1 + 2 * (ζ + ζ^2 + ζ^4))) : K) = 1 from k3 δ hδ hδ2, one_smul]
  · rw [hT4, Matrix.smul_mul, kST4 ζ hΦ, smul_pow,
      show (kB ζ) ^ 4 = (kB ζ * kB ζ) * (kB ζ * kB ζ) by
        rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, sq, sq],
      kST4_2 ζ hΦ, kST4_4 ζ hΦ, kB4_eq, smul_smul]
    rw [show (δ⁻¹ ^ 4 * 49 : K) = 1 from k4 δ hδ hδ2, one_smul]

end QOU.EightfoldWay.ConductorSevenModular
