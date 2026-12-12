/-
  β₆ = (σ₁σ₂)²σ₂σ₁ and σ₁σ₂⁻¹ act by the same matrix on V_(2,1).

  `pion_half_figure_eight` (the block's `lean.ref`, ring form: `q · qi = 1`,
  `(q² + 1) · t = 1`) proves, on the explicit 2×2 seminormal matrices, the braid
  relation, `σ₂ · σ₂⁻¹ = 1`, `(σ₁σ₂)³ = 1`, the matrix equality
  `ρ(β₆) = ρ(σ₁σ₂⁻¹)`, hence `ρ(σ₁σ₂⁻¹)² = ρ(β₆)²`, and trace `−(h²+1)`,
  determinant `1`. `pion_half_figure_eight_traces` is the earlier field form of
  the trace / determinant part.

  NOT proved: any statement about complex arguments (phases) of the eigenvalues
  beyond the equality of the two matrices; nothing about the meson word.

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

end Seminormal

section RingForm

open Matrix

/-- Seminormal generator `σ₁` on `V_(2,1)` over a commutative ring, with `qi` the inverse
  of `q`: eigenvalues `q` and `−q⁻¹`. -/
def pionS1R {R : Type*} [CommRing R] (q qi : R) : Matrix (Fin 2) (Fin 2) R :=
  !![q, 0; 0, -qi]

/-- Seminormal generator `σ₂` on `V_(2,1)` over a commutative ring, with `qi = q⁻¹` and
  `t = (q² + 1)⁻¹` given as unit witnesses. -/
def pionS2R {R : Type*} [CommRing R] (q qi t : R) : Matrix (Fin 2) (Fin 2) R :=
  !![-(qi * t), 1;
     (q ^ 2 - q + 1) * (q ^ 2 + q + 1) * t ^ 2, q ^ 3 * t]

/-- `σ₂⁻¹ = σ₂ − (q − q⁻¹)` on `V_(2,1)`, written out entrywise. -/
def pionS2invR {R : Type*} [CommRing R] (q qi t : R) : Matrix (Fin 2) (Fin 2) R :=
  !![-(qi * t) - (q - qi), 1;
     (q ^ 2 - q + 1) * (q ^ 2 + q + 1) * t ^ 2, q ^ 3 * t - (q - qi)]

/-- **`β₆` and `σ₁σ₂⁻¹` act by the same matrix on `V_(2,1)` (ring form).** Over any
  commutative ring containing `q` with inverse `qi` and `q² + 1` with inverse `t`, the
  seminormal matrices `s1 = pionS1R`, `s2 = pionS2R` satisfy the braid relation, `pionS2invR`
  is the inverse of `s2`, the full twist `(σ₁σ₂)³` acts as the identity, and
  `β₆ = (σ₁σ₂)²σ₂σ₁` acts by exactly the matrix of `σ₁σ₂⁻¹`. Hence `ρ(σ₁σ₂⁻¹)² = ρ(β₆)²`, and
  the common matrix has trace `−(h²+1)` and determinant `1`, `h = q − q⁻¹`. -/
theorem pion_half_figure_eight {R : Type*} [CommRing R] (q qi t : R)
    (hq : q * qi = 1) (ht : (q ^ 2 + 1) * t = 1) :
    let h := q - qi
    let s1 := pionS1R q qi
    let s2 := pionS2R q qi t
    let s2inv := pionS2invR q qi t
    s1 * s2 * s1 = s2 * s1 * s2 ∧
    s2 * s2inv = 1 ∧
    (s1 * s2) * (s1 * s2) * (s1 * s2) = 1 ∧
    (s1 * s2) * (s1 * s2) * s2 * s1 = s1 * s2inv ∧
    (s1 * s2inv) * (s1 * s2inv) =
      ((s1 * s2) * (s1 * s2) * s2 * s1) * ((s1 * s2) * (s1 * s2) * s2 * s1) ∧
    trace (s1 * s2inv) = -(h ^ 2 + 1) ∧
    det (s1 * s2inv) = 1 := by
  intro h s1 s2 s2inv
  have hbr : s1 * s2 * s1 = s2 * s1 * s2 := by
    simp only [s1, s2, pionS1R, pionS2R, Matrix.mul_fin_two]
    ext i j; fin_cases i <;> fin_cases j <;>
      simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.empty_val', Matrix.cons_val_fin_one, Fin.zero_eta, Fin.mk_one, Fin.isValue]
    · linear_combination (t*(q^3*t + q*t - q - qi*t)) * hq + (q*t) * ht
    · linear_combination (q^2*t + t - 1) * hq + (1) * ht
    · linear_combination (t^2*(q^2 - q + 1)*(q^2 + q + 1)*(q^2*t + t - 1)) * hq + (t^2*(q^2 - q + 1)*(q^2 + q + 1)) * ht
    · linear_combination (q*t*(q^4*t + q*qi + 1)) * hq + (-q*t) * ht
  have hinv : s2 * s2inv = 1 := by
    simp only [s2, s2inv, pionS2R, pionS2invR, Matrix.mul_fin_two, Matrix.one_fin_two]
    ext i j; fin_cases i <;> fin_cases j <;>
      simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.empty_val', Matrix.cons_val_fin_one, Fin.zero_eta, Fin.mk_one, Fin.isValue]
    · linear_combination (-t*(q*qi*t + t - 1)) * hq + (q^2*t + qi^2*t + 1) * ht
    · linear_combination (q*t) * hq + (q - qi) * ht
    · linear_combination (-q*t^2*(q^2*t - q^2 - 1)) * hq + (t^2*(q^5 - qi)) * ht
    · linear_combination (q^2*t) * hq + (q^4*t + t + 1) * ht
  have hcube : (s1 * s2) * (s1 * s2) * (s1 * s2) = 1 := by
    simp only [s1, s2, pionS1R, pionS2R, Matrix.mul_fin_two, Matrix.one_fin_two]
    ext i j; fin_cases i <;> fin_cases j <;>
      simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.empty_val', Matrix.cons_val_fin_one, Fin.zero_eta, Fin.mk_one, Fin.isValue]
    · linear_combination (t^3*(q^7*qi + q^6 + 3*q^5*qi + 3*q^4 + 3*q^3*qi - q^2*qi^2 + 3*q^2 + q*qi + 1)) * hq + (q^4*t^2 + 2*q^2*t^2 + q^2*t + t^2 + t + 1) * ht
    · linear_combination (q^2*qi*t^2*(q^2 - q + 1)*(q^2 + q + 1)) * hq + (0) * ht
    · linear_combination (-q*qi^2*t^4*(q^2 - q + 1)^2*(q^2 + q + 1)^2) * hq + (0) * ht
    · linear_combination (-t^3*(q^8*qi^2 - q^7*qi - q^6 - 3*q^5*qi - 3*q^4 - 3*q^3*qi - 3*q^2 - q*qi - 1)) * hq + (q^4*t^2 + 2*q^2*t^2 + q^2*t + t^2 + t + 1) * ht
  have heq : (s1 * s2) * (s1 * s2) * s2 * s1 = s1 * s2inv := by
    simp only [s1, s2, s2inv, pionS1R, pionS2R, pionS2invR, Matrix.mul_fin_two]
    ext i j; fin_cases i <;> fin_cases j <;>
      simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.empty_val', Matrix.cons_val_fin_one, Fin.zero_eta, Fin.mk_one, Fin.isValue]
    · linear_combination (-q^8*t^3 - 2*q^6*t^3 + q^5*qi*t^3 - q^4*t^3 + q^3*qi*t^3 - q^2*qi^2*t^3 + t - 1) * hq + (-q^6*t^2 - q^4*t^2 - q^4*t - q^2 + 1) * ht
    · linear_combination (q*t^2*(q^5*qi + q^4 + 2*q^3*qi + 2*q^2 + q*qi - qi^2 + 1)) * hq + (q*(q^2*t + t + 1)) * ht
    · linear_combination (t^2*(q^10*qi*t^2 + q^8*qi*t^2 - q^7*qi^2*t^2 - q^7*t^2 - 2*q^5*qi^2*t^2 - 3*q^5*t^2 - 2*q^4*qi*t^2 - 2*q^3*qi^2*t^2 - 4*q^3*t^2 + q^3 - 2*q^2*qi*t^2 - q*qi^2*t^2 - 2*q*t^2 + q*t + q - qi*t^2)) * hq + (-t^2*(q^5*t + 2*q^3*t + q^3 + 2*q*t + q + qi*t + qi)) * ht
    · linear_combination (-q^8*qi^2*t^3 - q^6*qi^2*t^3 - 2*q^4*qi^2*t^3 - q^3*qi*t^3 - 2*q^2*qi^2*t^3 - q^2*t^3 + q^2*t - q*qi*t^3 + q*qi*t^2 + q*qi*t - qi^2*t^3 - t^3 + t^2 + t - 1) * hq + (-qi^2*t^2 - qi^2*t - qi^2 - t^2 + 1) * ht
  have htr : trace (s1 * s2inv) = -(h ^ 2 + 1) := by
    simp only [h, s1, s2inv, pionS1R, pionS2invR, Matrix.mul_fin_two, Matrix.trace_fin_two_of]
    linear_combination (-t*(q^2 + 1)) * hq + (-1) * ht
  have hdet : det (s1 * s2inv) = 1 := by
    simp only [s1, s2inv, pionS1R, pionS2invR, Matrix.mul_fin_two, Matrix.det_fin_two_of]
    linear_combination (q^4*t^2 + q^4*t + q^3*qi*t^2 - q^3*qi*t + 2*q^2*t^2 - q^2*t - q^2 - 2*q*qi*t + 2*q*qi + qi^2*t - qi^2 + t^2 - 2*t + 2) * hq + (q^2*t + q^2 + qi^2 + t - 1) * ht
  exact ⟨hbr, hinv, hcube, heq, by rw [heq], htr, hdet⟩

end RingForm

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

end QOU.BraidsAndKnots
