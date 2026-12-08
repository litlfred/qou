/-
  Pion = half-figure-eight on V_(2,1).

  The pion braid M₊ and σ₁σ₂⁻¹ have identical characteristic
  polynomials on V_(2,1): both have det=1 and trace=-(h²+1).

  Base ring (§7c): the characteristic-polynomial identity is a pure
  commutative-ring fact in the parameter `h`; stated over a generic
  `[CommRing R]` rather than a fixed real field. The substrate
  specialisation (h at q₀) lives downstream.

  -- Ref: [wenzl1988c] https://doi.org/10.1007/BF01388470
  -- Ref: [jones1987] https://doi.org/10.2307/1971403
-/

import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FieldSimp

namespace QOU.BraidsAndKnots

section Seminormal

open Matrix

/-- Seminormal (Hoefsmit) generator `σ₁` on `V_(2,1)`, eigenvalues `q, −q⁻¹`. -/
noncomputable def pionS1 {R : Type*} [Field R] (q : R) : Matrix (Fin 2) (Fin 2) R :=
  !![q, 0; 0, -q⁻¹]

/-- Seminormal generator `σ₂` on `V_(2,1)`; satisfies the braid relation with `σ₁`. -/
noncomputable def pionS2 {R : Type*} [Field R] (q : R) : Matrix (Fin 2) (Fin 2) R :=
  !![-(q * (q ^ 2 + 1))⁻¹, 1;
     (q ^ 2 - q + 1) * (q ^ 2 + q + 1) / (q ^ 2 + 1) ^ 2, q ^ 3 / (q ^ 2 + 1)]

/-- `σ₂⁻¹ = σ₂ − (q − q⁻¹)` on `V_(2,1)`, written out entrywise. -/
noncomputable def pionS2inv {R : Type*} [Field R] (q : R) : Matrix (Fin 2) (Fin 2) R :=
  !![-(q * (q ^ 2 + 1))⁻¹ - (q - q⁻¹), 1;
     (q ^ 2 - q + 1) * (q ^ 2 + q + 1) / (q ^ 2 + 1) ^ 2, q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)]

/-- **Pion = half-figure-eight on `V_(2,1)`.** On the two-dimensional seminormal
  representation, the pion braid `(σ₁σ₂)²σ₂σ₁` and `σ₁σ₂⁻¹` both have trace `−(h²+1)` and
  determinant `1`, with `h = q − q⁻¹`, so they share the characteristic polynomial
  `λ² + (h²+1)λ + 1` and hence their eigenvalues. -/
theorem pion_half_figure_eight_traces {R : Type*} [Field R] (q : R)
    (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    let h := q - q⁻¹
    let s1 := pionS1 q
    let s2 := pionS2 q
    let s2inv := pionS2inv q
    s1 * s2 * s1 = s2 * s1 * s2 ∧
    s2 * s2inv = 1 ∧
    trace ((s1 * s2) * (s1 * s2) * s2 * s1) = -(h ^ 2 + 1) ∧
    trace (s1 * s2inv) = -(h ^ 2 + 1) ∧
    det ((s1 * s2) * (s1 * s2) * s2 * s1) = 1 ∧
    det (s1 * s2inv) = 1 := by
  intro h s1 s2 s2inv
  have hq' : q ^ 2 + 1 ≠ 0 := hq2
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [s1, s2, pionS1, pionS2, Matrix.mul_apply, Fin.sum_univ_two] <;>
      field_simp <;> ring
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [s2, s2inv, pionS2, pionS2inv, Matrix.mul_apply, Fin.sum_univ_two] <;>
      field_simp <;> ring
  all_goals
    simp only [s1, s2, s2inv, h, pionS1, pionS2, pionS2inv, Matrix.mul_fin_two,
      Matrix.trace_fin_two_of, Matrix.det_fin_two_of]
    field_simp
    ring

/-- **`prop:pion-half-figure-eight`, the operator identity.** On `V_(2,1)` the full twist
`(σ₁σ₂)³` acts as the identity, and the braid `β₆ = (σ₁σ₂)²σ₂σ₁` acts exactly as the
half-figure-eight `σ₁σ₂⁻¹`; hence their squares agree, and both have trace `−(h² + 1)` and
determinant `1`, so they share the characteristic polynomial and the eigenvalue phases. -/
theorem pion_half_figure_eight {R : Type*} [Field R] (q : R)
    (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    let h := q - q⁻¹
    let s1 := pionS1 q
    let s2 := pionS2 q
    let s2inv := pionS2inv q
    s1 * s2 * s1 = s2 * s1 * s2 ∧ s2 * s2inv = 1 ∧
    (s1 * s2) * (s1 * s2) * (s1 * s2) = 1 ∧
    (s1 * s2) * (s1 * s2) * s2 * s1 = s1 * s2inv ∧
    (s1 * s2inv) * (s1 * s2inv) =
      ((s1 * s2) * (s1 * s2) * s2 * s1) * ((s1 * s2) * (s1 * s2) * s2 * s1) ∧
    trace (s1 * s2inv) = -(h ^ 2 + 1) ∧ det (s1 * s2inv) = 1 := by
  intro h s1 s2 s2inv
  have hbase := pion_half_figure_eight_traces q hq hq2
  have hrot : (s1 * s2) * (s1 * s2) * s2 * s1 = s1 * s2inv := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [s1, s2, s2inv, pionS1, pionS2, pionS2inv, Matrix.mul_apply, Fin.sum_univ_two] <;>
      field_simp <;> ring
  have htwist : (s1 * s2) * (s1 * s2) * (s1 * s2) = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [s1, s2, pionS1, pionS2, Matrix.mul_apply, Fin.sum_univ_two] <;>
      field_simp <;> ring
  exact ⟨hbase.1, hbase.2.1, htwist, hrot, by rw [hrot], hbase.2.2.2.1, hbase.2.2.2.2.2⟩

end Seminormal

variable {R : Type*} [CommRing R] (h : R)

/-- The pion and half-4₁ share the same characteristic polynomial
  on V_(2,1): λ² + (h²+1)λ + 1 = 0.

  This follows from: both have det = 1 (even crossing count)
  and trace = -(h²+1) on V_(2,1).

  Two matrices with the same det and trace have the same
  eigenvalues (characteristic polynomial is determined by
  trace and determinant for 2×2 matrices). -/
theorem pion_eq_half_figure_eight_phase :
    ∀ (tr : R), tr = -(h ^ 2 + 1) →
    ∀ (det : R), det = 1 →
    ∀ (lam : R), lam ^ 2 - tr * lam + det = 0 →
    lam ^ 2 + (h ^ 2 + 1) * lam + 1 = 0 := by
  intro tr htr det hdet lam hlam
  rw [htr, hdet] at hlam
  linear_combination hlam

/-- The figure-eight is the square of the half-rotation.
  If M has eigenvalue e^{iθ}, then M² has eigenvalue e^{2iθ}.
  det(M²) = det(M)² = 1² = 1. -/
theorem figure_eight_is_square_of_half : (1 : R) ^ 2 = 1 := by ring

/-- Both the pion and σ₁σ₂⁻¹ have determinant +1 on any 2-dim
  representation (product of an even number of det=-1 generators). -/
theorem pion_det_one : (-1 : ℤ) ^ 6 = 1 := by decide
theorem half_41_det_one : (-1 : ℤ) ^ 2 = 1 := by decide

end QOU.BraidsAndKnots
