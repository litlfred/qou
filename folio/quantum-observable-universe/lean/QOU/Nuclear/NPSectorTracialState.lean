import Mathlib.Data.Matrix.Basis
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# A2 finish (2): tracial functionals on `End(W)` are multiples of the trace

Over any `CommRing R` and finite index type `n`: an `R`-linear functional on `Matrix n n R`
with `φ (A * B) = φ (B * A)` equals `φ (E₀₀) • trace`. Corollary (`Fin 3`, `3` a unit):
a unital tracial functional is `tr / 3`. Ring-first, Mathlib only. No measured value.
-/

namespace QOU.Nuclear.NPSectorTracialState
open Matrix

variable {R : Type*} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]

omit [Fintype n] in
theorem single_eq_smul (i j : n) (c : R) : single i j c = c • single i j (1 : R) := by
  rw [smul_single, smul_eq_mul, mul_one]

variable (φ : Matrix n n R →ₗ[R] R) (hφ : ∀ A B : Matrix n n R, φ (A * B) = φ (B * A))
include hφ

/-- Off-diagonal matrix units are killed by a tracial functional. -/
theorem off_diag (i j : n) (hij : i ≠ j) (c : R) : φ (single i j c) = 0 := by
  have h1 : single i j c = single i i (1 : R) * single i j c := by
    rw [single_mul_single_same, one_mul]
  rw [h1, hφ, single_mul_single_of_ne _ _ _ _ (Ne.symm hij), map_zero]

/-- All diagonal matrix units have the same value. -/
theorem diag_eq (i i0 : n) (c : R) : φ (single i i c) = c * φ (single i0 i0 1) := by
  have h1 : single i i c = single i i0 c * single i0 i (1 : R) := by
    rw [single_mul_single_same, mul_one]
  rw [h1, hφ, single_mul_single_same, one_mul, single_eq_smul, map_smul, smul_eq_mul]

/-- **Classification.** A tracial linear functional on `Matrix n n R` is `φ(E₀₀) · trace`. -/
theorem tracial_eq_smul_trace (i0 : n) (A : Matrix n n R) :
    φ A = φ (single i0 i0 1) * trace A := by
  conv_lhs => rw [matrix_eq_sum_single A]
  simp only [map_sum]
  rw [trace, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.sum_eq_single i (fun j _ hji => off_diag φ hφ i j (Ne.symm hji) _) (by simp),
    diag_eq φ hφ i i0, diag, mul_comm]

end QOU.Nuclear.NPSectorTracialState

namespace QOU.Nuclear.NPSectorTracialState
open Matrix
variable {R : Type*} [CommRing R]

/-- **Corollary (sector state).** On `End(W)`, `dim W = 3`, with `3 · inv3 = 1`: a tracial
functional with `φ 1 = 1` is `inv3 · trace`, i.e. the normalised trace `tr / 3`. -/
theorem unital_tracial_fin3 (φ : Matrix (Fin 3) (Fin 3) R →ₗ[R] R)
    (hφ : ∀ A B, φ (A * B) = φ (B * A)) (h1 : φ 1 = 1) (inv3 : R) (h3 : 3 * inv3 = 1)
    (A : Matrix (Fin 3) (Fin 3) R) : φ A = inv3 * trace A := by
  have hc := tracial_eq_smul_trace φ hφ 0
  have htr : trace (1 : Matrix (Fin 3) (Fin 3) R) = 3 := by
    rw [trace_one, Fintype.card_fin]; norm_num
  have hc1 : φ (single 0 0 1) * 3 = 1 := by rw [← htr, ← hc, h1]
  have : φ (single 0 0 1) = inv3 := by linear_combination inv3 * hc1 - φ (single 0 0 1) * h3
  rw [hc, this]

end QOU.Nuclear.NPSectorTracialState

