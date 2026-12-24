/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Gell-Mann matrices over a commutative ring with formal roots `i` and `√3`

The eight Gell-Mann matrices `λ₀, …, λ₇` and the `𝔰𝔲(3)` generators `T^a = ½ λ_a` are defined
over an arbitrary commutative ring `R`, given two elements `i s : R`. The imaginary unit is taken
as a formal root, `i ^ 2 = -1`, and `√3` as a formal root, `s ^ 2 = 3` with `s` a unit; the
eighth matrix is `λ₇ = s⁻¹ • diag(1, 1, -2)` with `s⁻¹ = Ring.inverse s`. The halving in
`T^a` uses `[Invertible (2 : R)]`.

Proved here, purely algebraically (`ring`, `linear_combination`, `fin_cases`):

* `gellMann_trace_zero`: every `λ_a` is traceless (no hypotheses on `i`, `s`).
* `gellMann_trace_mul`: `tr(λ_a λ_b) = 2 δ_ab`.
* `gellMann_fierz`: `∑_e tr(X λ_e) tr(Y λ_e) = 2 tr(XY) - 2 s⁻² tr X tr Y`.
* `su3Gen_trace_zero_and_killing_orthonormal`: `tr T^a = 0`, `tr(T^a T^b) = ½ δ_ab`.
* `su3_fierz_trace_completeness`:
  `∑_e tr(X T^e) tr(Y T^e) = ½ tr(XY) - ½ · 3⁻¹ · tr X tr Y`.

Extracted from `QOU.Transcendental.StandardModel.RibbonPantBernKosowerGluonVertex`, whose
`gellMannLambda` is the complex instance. The one bridge, proved in that module, identifies it
with `gellMann Complex.I (Real.sqrt 3 : ℂ)` and supplies `(√3 : ℂ) ^ 2 = 3` via `Real.sq_sqrt`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.GellMannFormalRoot

open Matrix

variable {R : Type*} [CommRing R]

/-- The eight Gell-Mann matrices with formal imaginary unit `i` and formal `√3 = s`. -/
noncomputable def gellMann (i s : R) : Fin 8 → Matrix (Fin 3) (Fin 3) R
  | 0 => !![0, 1, 0; 1, 0, 0; 0, 0, 0]
  | 1 => !![0, -i, 0; i, 0, 0; 0, 0, 0]
  | 2 => !![1, 0, 0; 0, -1, 0; 0, 0, 0]
  | 3 => !![0, 0, 1; 0, 0, 0; 1, 0, 0]
  | 4 => !![0, 0, -i; 0, 0, 0; i, 0, 0]
  | 5 => !![0, 0, 0; 0, 0, 1; 0, 1, 0]
  | 6 => !![0, 0, 0; 0, 0, -i; 0, i, 0]
  | 7 => Ring.inverse s • !![1, 0, 0; 0, 1, 0; 0, 0, -2]

/-- The `𝔰𝔲(3)` generators `T^a = ½ λ_a`. -/
noncomputable def su3Gen [Invertible (2 : R)] (i s : R) (a : Fin 8) : Matrix (Fin 3) (Fin 3) R :=
  ⅟(2 : R) • gellMann i s a

/-- Explicit traces `tr(X λ_a)` of an arbitrary `3 × 3` matrix against the Gell-Mann matrices. -/
theorem trace_mul_gellMann (i s : R) (X : Matrix (Fin 3) (Fin 3) R) :
    trace (X * gellMann i s 0) = X 0 1 + X 1 0 ∧
    trace (X * gellMann i s 1) = i * (X 0 1 - X 1 0) ∧
    trace (X * gellMann i s 2) = X 0 0 - X 1 1 ∧
    trace (X * gellMann i s 3) = X 0 2 + X 2 0 ∧
    trace (X * gellMann i s 4) = i * (X 0 2 - X 2 0) ∧
    trace (X * gellMann i s 5) = X 1 2 + X 2 1 ∧
    trace (X * gellMann i s 6) = i * (X 1 2 - X 2 1) ∧
    trace (X * gellMann i s 7) = Ring.inverse s * (X 0 0 + X 1 1 - 2 * X 2 2) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
  · simp [gellMann, Matrix.trace_fin_three, Matrix.mul_apply, Fin.sum_univ_three]; try ring

/-- From `s ^ 2 = 3` with `s` a unit: `3 · (s⁻¹)² = 1`. -/
theorem three_mul_inverse_sq {s : R} (hs : s ^ 2 = 3) (hu : IsUnit s) :
    3 * Ring.inverse s ^ 2 = 1 := by
  have h := Ring.mul_inverse_cancel s hu
  linear_combination (-(Ring.inverse s) ^ 2) * hs + (s * Ring.inverse s + 1) * h

/-- `Ring.inverse 3 = (s⁻¹)²` when `s ^ 2 = 3` with `s` a unit. -/
theorem inverse_three_eq {s : R} (hs : s ^ 2 = 3) (hu : IsUnit s) :
    Ring.inverse (3 : R) = Ring.inverse s ^ 2 := by
  have h3 := three_mul_inverse_sq hs hu
  have hu3 : IsUnit (3 : R) := isUnit_of_mul_eq_one _ _ h3
  calc Ring.inverse (3 : R) = Ring.inverse 3 * (3 * Ring.inverse s ^ 2) := by rw [h3, mul_one]
    _ = (Ring.inverse 3 * 3) * Ring.inverse s ^ 2 := by ring
    _ = Ring.inverse s ^ 2 := by rw [Ring.inverse_mul_cancel _ hu3, one_mul]

/-- Every Gell-Mann matrix is traceless. -/
theorem gellMann_trace_zero (i s : R) (a : Fin 8) : trace (gellMann i s a) = 0 := by
  fin_cases a <;> (simp [gellMann, Matrix.trace_fin_three]; try ring)

/-- Trace orthogonality `tr(λ_a λ_b) = 2 δ_ab`. -/
theorem gellMann_trace_mul {i s : R} (hi : i ^ 2 = -1) (hs : s ^ 2 = 3) (hu : IsUnit s)
    (a b : Fin 8) :
    trace (gellMann i s a * gellMann i s b) = if a = b then 2 else 0 := by
  have h3 := three_mul_inverse_sq hs hu
  rcases trace_mul_gellMann i s (gellMann i s a) with ⟨h0, h1, h2, h3', h4, h5, h6, h7⟩
  fin_cases b <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue] <;>
    [rw [h0]; rw [h1]; rw [h2]; rw [h3']; rw [h4]; rw [h5]; rw [h6]; rw [h7]] <;>
    fin_cases a <;> simp [gellMann] <;>
    first | ring1 | linear_combination (-2 : R) * hi | linear_combination 2 * h3

/-- Gell-Mann Fierz completeness:
    `∑_e tr(X λ_e) tr(Y λ_e) = 2 tr(XY) - 2 (s⁻¹)² tr X tr Y`. -/
theorem gellMann_fierz {i s : R} (hi : i ^ 2 = -1) (hs : s ^ 2 = 3) (hu : IsUnit s)
    (X Y : Matrix (Fin 3) (Fin 3) R) :
    (∑ e : Fin 8, trace (X * gellMann i s e) * trace (Y * gellMann i s e)) =
      2 * trace (X * Y) - 2 * Ring.inverse s ^ 2 * trace X * trace Y := by
  have h3 := three_mul_inverse_sq hs hu
  rcases trace_mul_gellMann i s X with ⟨hx0, hx1, hx2, hx3, hx4, hx5, hx6, hx7⟩
  rcases trace_mul_gellMann i s Y with ⟨hy0, hy1, hy2, hy3, hy4, hy5, hy6, hy7⟩
  rw [Fin.sum_univ_eight, hx0, hx1, hx2, hx3, hx4, hx5, hx6, hx7,
    hy0, hy1, hy2, hy3, hy4, hy5, hy6, hy7]
  simp only [Matrix.trace_fin_three, Matrix.mul_apply, Fin.sum_univ_three]
  linear_combination ((X 0 1 - X 1 0) * (Y 0 1 - Y 1 0) + (X 0 2 - X 2 0) * (Y 0 2 - Y 2 0) +
      (X 1 2 - X 2 1) * (Y 1 2 - Y 2 1)) * hi +
    (-((X 0 0 - X 1 1) * (Y 0 0 - Y 1 1) -
      2 * (X 0 0 * Y 0 0 + X 1 1 * Y 1 1 + X 2 2 * Y 2 2))) * h3

/-- `𝔰𝔲(3)` generators are traceless and Killing-orthonormal: `tr(T^a T^b) = ½ δ_ab`. -/
theorem su3Gen_trace_zero_and_killing_orthonormal [Invertible (2 : R)] {i s : R}
    (hi : i ^ 2 = -1) (hs : s ^ 2 = 3) (hu : IsUnit s) :
    (∀ a : Fin 8, trace (su3Gen i s a) = 0) ∧
    (∀ a b : Fin 8, trace (su3Gen i s a * su3Gen i s b) = if a = b then ⅟(2 : R) else 0) := by
  refine ⟨fun a => ?_, fun a b => ?_⟩
  · simp [su3Gen, Matrix.trace_smul, gellMann_trace_zero]
  · simp only [su3Gen, Matrix.smul_mul, Matrix.mul_smul, Matrix.trace_smul, smul_eq_mul,
      gellMann_trace_mul hi hs hu]
    split_ifs
    · linear_combination ⅟(2 : R) * (mul_invOf_self (2 : R))
    · ring

/-- `𝔰𝔲(3)` Fierz completeness:
    `∑_e tr(X T^e) tr(Y T^e) = ½ tr(XY) - ½ · 3⁻¹ · tr X tr Y`. -/
theorem su3_fierz_trace_completeness [Invertible (2 : R)] {i s : R}
    (hi : i ^ 2 = -1) (hs : s ^ 2 = 3) (hu : IsUnit s) (X Y : Matrix (Fin 3) (Fin 3) R) :
    (∑ e : Fin 8, trace (X * su3Gen i s e) * trace (Y * su3Gen i s e)) =
      ⅟(2 : R) * trace (X * Y) - ⅟(2 : R) * Ring.inverse (3 : R) * trace X * trace Y := by
  have h2 : (2 : R) * ⅟(2 : R) = 1 := mul_invOf_self _
  simp only [su3Gen, Matrix.mul_smul, Matrix.trace_smul, smul_eq_mul]
  calc (∑ e : Fin 8, ⅟(2 : R) * trace (X * gellMann i s e) *
          (⅟(2 : R) * trace (Y * gellMann i s e)))
      = ⅟(2 : R) * ⅟(2 : R) *
          ∑ e : Fin 8, trace (X * gellMann i s e) * trace (Y * gellMann i s e) := by
        rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by ring
    _ = _ := by
        rw [gellMann_fierz hi hs hu, inverse_three_eq hs hu]
        linear_combination (⅟(2 : R) * trace (X * Y) -
          ⅟(2 : R) * Ring.inverse s ^ 2 * trace X * trace Y) * h2

end QOU.Core.GellMannFormalRoot
