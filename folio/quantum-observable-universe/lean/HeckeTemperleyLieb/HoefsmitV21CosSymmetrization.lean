import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic
import MathlibExt.QStep

/-!
# QOU.BraidKnot.hoefsmit_V21_cos_symmetrization

Algebraic Hoefsmit seminormal matrices for the 2-dimensional irreducible
representation `V_(2,1)` of `H_3(q)` together with cyclotomic phase
symmetrisation over an arbitrary commutative ring `R`, with inverses written
`Ring.inverse` (over a field `Ring.inverse x = x⁻¹`, so the field statements are the
case `R` a field).

Per `prop:hoefsmit-V21-cos-symmetrization`:

  ρ_{(2,1)}(σ_0) = diag(q, -q⁻¹)
  ρ_{(2,1)}(σ_1) = !![d_1, b; b, d_2]

with `d_1 = q³ / (q² + 1)`, `d_2 = -q⁻¹ / (q² + 1)`, and off-diagonal coupling
root `b : R` satisfying the Hecke quadratic relation `b² = d_1 · d_2 + 1`.

Under the algebraic cyclotomic representation of eigenphases, a unit-circle
eigenvalue pair `{ζ, ζ⁻¹}` (`ζ ≠ 0`) carries doubled cosine `ζ + ζ⁻¹` and
algebraic cosine `algCosPhase ζ = (ζ + ζ⁻¹) / 2`, which is manifestly invariant
under phase inversion `ζ ↦ ζ⁻¹`. The archimedean `Real.sqrt` / `Real.cos` /
`Real.arccos` specialisation lives in
`QOU.Transcendental.HeckeTemperleyLieb.HoefsmitV21CosSymmetrizationReal`.

LaTeX label: `prop:hoefsmit-V21-cos-symmetrization`
-/

namespace QOU.BraidKnot

open Matrix

noncomputable section

/-- Hoefsmit diagonal `d_1` entry of `ρ_(2,1)(σ_1)`: `q³ / (q² + 1)`. -/
def hoefsmit_d1 {R : Type*} [CommRing R] (q : R) : R := q ^ 3 * Ring.inverse (q ^ 2 + 1)

/-- Hoefsmit diagonal `d_2` entry of `ρ_(2,1)(σ_1)`: `-q⁻¹ / (q² + 1)`. -/
def hoefsmit_d2 {R : Type*} [CommRing R] (q : R) : R := -Ring.inverse q * Ring.inverse (q ^ 2 + 1)

/-- Off-diagonal coupling square `b² = d_1 · d_2 + 1` (Hecke quadratic
constraint on `σ_1`). -/
def hoefsmit_b_sq {R : Type*} [CommRing R] (q : R) : R :=
  hoefsmit_d1 q * hoefsmit_d2 q + 1

/-- The Hoefsmit `ρ_(2,1)(σ_0)` `2 × 2` diagonal matrix over `R`. -/
def hoefsmit_sigma0 {R : Type*} [CommRing R] (q : R) : Matrix (Fin 2) (Fin 2) R :=
  !![q, 0; 0, -Ring.inverse q]

/-- Generic `2 × 2` symmetric Hoefsmit matrix `!![d1, b; b, d2]`.
The paper's seminormal `σ_1` has the diagonal in the order `d2, d1` (the order that
satisfies the braid relation with `σ_0`); trace, determinant and the Hecke quadratic
proved here are unchanged by swapping the two diagonal entries. -/
def hoefsmit_sigma1_gen {R : Type*} [CommRing R]
    (d1 d2 b : R) : Matrix (Fin 2) (Fin 2) R :=
  !![d1, b; b, d2]

/-- Root-parameterised Hoefsmit `ρ_(2,1)(σ_1)` `2 × 2` matrix carrying its
off-diagonal coupling root `b : R` (`b² = hoefsmit_b_sq q`). -/
def hoefsmit_sigma1 {R : Type*} [CommRing R]
    (q b : R) : Matrix (Fin 2) (Fin 2) R :=
  hoefsmit_sigma1_gen (hoefsmit_d1 q) (hoefsmit_d2 q) b

/-! ## Hecke quadratic identity on `σ_0` -/

-- Ref: [leitner2026] prop:hoefsmit-V21-cos-symmetrization
-- Ref: [hoefsmit1974] Hoefsmit, Representations of Hecke algebras of finite groups with BN-pairs of classical type, PhD thesis (1974)
/-- `σ_0`'s diagonal action squares to the Hecke quadratic identity
`M² = (q - q⁻¹) M + I` for a unit `q` of any commutative ring `R`. -/
theorem hoefsmit_sigma0_hecke_quadratic {R : Type*} [CommRing R]
    (q : R) (hq : IsUnit q) :
    hoefsmit_sigma0 q * hoefsmit_sigma0 q
      = (q - Ring.inverse q) • hoefsmit_sigma0 q + (1 : Matrix (Fin 2) (Fin 2) R) := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  unfold hoefsmit_sigma0
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Matrix.add_apply, Fin.sum_univ_succ] <;>
    linear_combination e

/-! ## Hecke quadratic identity on `σ_1` (root-parameterised Hoefsmit matrix) -/

/-- Closed rational form `b² = (q⁴ + q² + 1) / (q² + 1)²`, for units `q`, `q² + 1`. -/
lemma hoefsmit_b_sq_closed_form {R : Type*} [CommRing R]
    (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    hoefsmit_b_sq q = (q ^ 4 + q ^ 2 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have f : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hq2
  unfold hoefsmit_b_sq hoefsmit_d1 hoefsmit_d2
  rw [← Ring.inverse_pow]
  · linear_combination (q^4*Ring.inverse (q ^ 2 + 1)^2 + q^2*Ring.inverse (q ^ 2 + 1)^2
      + Ring.inverse (q ^ 2 + 1)^2 - 1) * e + (-q*Ring.inverse q*(q^2*Ring.inverse (q ^ 2 + 1)
      + Ring.inverse (q ^ 2 + 1) + 1)) * f

-- Ref: [leitner2026] prop:hoefsmit-V21-cos-symmetrization
-- Ref: [hoefsmit1974]
/-- Trace of `σ_1`: `tr(σ_1) = d_1 + d_2 = q - q⁻¹`. -/
theorem hoefsmit_sigma1_trace_eq {R : Type*} [CommRing R]
    (q b : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    Matrix.trace (hoefsmit_sigma1 q b) = q - Ring.inverse q := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have f : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hq2
  unfold hoefsmit_sigma1 hoefsmit_sigma1_gen hoefsmit_d1 hoefsmit_d2
  simp [Matrix.trace, Fin.sum_univ_succ]
  · linear_combination (-q^3*Ring.inverse (q ^ 2 + 1) + q^2*Ring.inverse q*Ring.inverse (q ^ 2
      + 1) + q + Ring.inverse q*Ring.inverse (q ^ 2 + 1) - Ring.inverse q) * e
      + (q*Ring.inverse q*(q - Ring.inverse q)) * f

-- Ref: [leitner2026] prop:hoefsmit-V21-cos-symmetrization
-- Ref: [hoefsmit1974]
/-- Determinant of `σ_1`: `det(σ_1) = d_1 · d_2 - b² = -1` whenever
`b² = hoefsmit_b_sq q`. -/
theorem hoefsmit_sigma1_det_eq {R : Type*} [CommRing R]
    (q b : R) (hb : b ^ 2 = hoefsmit_b_sq q) :
    Matrix.det (hoefsmit_sigma1 q b) = -1 := by
  unfold hoefsmit_sigma1 hoefsmit_sigma1_gen
  rw [Matrix.det_fin_two_of]
  have hb' : b * b = hoefsmit_d1 q * hoefsmit_d2 q + 1 := by
    rw [← sq, hb]
    rfl
  rw [hb']
  ring

-- Ref: [leitner2026] prop:hoefsmit-V21-cos-symmetrization
-- Ref: [hoefsmit1974]
/-- `σ_1` satisfies the matrix Hecke quadratic `M² = (q - q⁻¹) · M + I`
whenever `b² = hoefsmit_b_sq q`, for units `q`, `q² + 1`. -/
theorem hoefsmit_sigma1_hecke_quadratic {R : Type*} [CommRing R]
    (q b : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (hb : b ^ 2 = hoefsmit_b_sq q) :
    hoefsmit_sigma1 q b * hoefsmit_sigma1 q b
      = (q - Ring.inverse q) • hoefsmit_sigma1 q b + (1 : Matrix (Fin 2) (Fin 2) R) := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have f : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hq2
  have hb' : b * b = hoefsmit_d1 q * hoefsmit_d2 q + 1 := by
    rw [← sq, hb]
    rfl
  unfold hoefsmit_sigma1 hoefsmit_sigma1_gen
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Matrix.add_apply, Fin.sum_univ_succ, hb'] <;>
    simp only [hoefsmit_d1, hoefsmit_d2]
  · linear_combination (-q^3*Ring.inverse (q ^ 2 + 1)*(q^3*Ring.inverse (q ^ 2
      + 1) - q^2*Ring.inverse q*Ring.inverse (q ^ 2
      + 1) - q - Ring.inverse q*Ring.inverse (q ^ 2 + 1) + Ring.inverse q)) * e
      + (q^4*Ring.inverse q*Ring.inverse (q ^ 2 + 1)*(q - Ring.inverse q)) * f
  · linear_combination (-b*(q^3*Ring.inverse (q ^ 2
      + 1) - q^2*Ring.inverse q*Ring.inverse (q ^ 2
      + 1) - q - Ring.inverse q*Ring.inverse (q ^ 2 + 1) + Ring.inverse q)) * e
      + (b*q*Ring.inverse q*(q - Ring.inverse q)) * f
  · linear_combination (-b*(q^3*Ring.inverse (q ^ 2
      + 1) - q^2*Ring.inverse q*Ring.inverse (q ^ 2
      + 1) - q - Ring.inverse q*Ring.inverse (q ^ 2 + 1) + Ring.inverse q)) * e
      + (b*q*Ring.inverse q*(q - Ring.inverse q)) * f
  · linear_combination (Ring.inverse q*Ring.inverse (q ^ 2
      + 1)*(q^4*Ring.inverse q*Ring.inverse (q ^ 2
      + 1) - q^3*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1) + q^3*Ring.inverse (q ^ 2
      + 1) - q^2*Ring.inverse q - q*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)
      + q*Ring.inverse q^2 - q - Ring.inverse q*Ring.inverse (q ^ 2 + 1) + Ring.inverse q)) * e
      + (-q^2*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)*(q - Ring.inverse q)) * f

/-! ## Algebraic phase-unit symmetrisation -/

/-- Convention-neutral rational kernel `u / (u² + 1)`. -/
def cosKernel {R : Type*} [CommRing R] (u : R) : R := u * Ring.inverse (u ^ 2 + 1)

/-- Convention-D Markov parameter `z_D(q) = q³ / (q² + 1) = q² · cosKernel q`. -/
def markovZ_D {R : Type*} [CommRing R] (q : R) : R := q ^ 2 * cosKernel q

/-- Quantum-integer Hecke differential `h = q - q⁻¹`. -/
def heckeH {R : Type*} [CommRing R] (q : R) : R := QStep.stepTwo q (Ring.inverse q)

/-- Algebraic cosine `(ζ + ζ⁻¹) / 2` associated with a phase unit `ζ : R`
(both inverses are `Ring.inverse`). -/
def algCosPhase {R : Type*} [CommRing R] (ζ : R) : R := (ζ + Ring.inverse ζ) * Ring.inverse 2

/-- `Ring.inverse` is an involution on units. -/
private theorem inverse_inverse_of_isUnit {R : Type*} [CommRing R] {ζ : R} (hζ : IsUnit ζ) :
    Ring.inverse (Ring.inverse ζ) = ζ := by
  obtain ⟨u, rfl⟩ := hζ
  rw [Ring.inverse_unit, Ring.inverse_unit, inv_inv]

/-- Phase-inversion parity `algCosPhase(ζ⁻¹) = algCosPhase(ζ)` for a unit `ζ`. -/
theorem algCosPhase_inv {R : Type*} [CommRing R] {ζ : R} (hζ : IsUnit ζ) :
    algCosPhase (Ring.inverse ζ) = algCosPhase ζ := by
  unfold algCosPhase
  rw [inverse_inverse_of_isUnit hζ, add_comm]

-- Ref: [leitner2026] prop:hoefsmit-V21-cos-symmetrization
-- Ref: [jones1987] https://doi.org/10.2307/1971403
/-- Markov-symmetrised `V_(2,1)` character scaling the unsymmetrised trace by
`algCosPhase ζ = (ζ + ζ⁻¹) / 2`. -/
def markovSymmetrizedV21Character {R : Type*} [CommRing R]
    (ζ : R) (trace_unsym : R) : R :=
  trace_unsym * algCosPhase ζ

/-- Phase-inversion invariance of the Markov-symmetrised character (`ζ ↔ ζ⁻¹`). -/
theorem hoefsmit_V21_symmetrization_even {R : Type*} [CommRing R]
    {ζ : R} (hζ : IsUnit ζ) (trace_unsym : R) :
    markovSymmetrizedV21Character (Ring.inverse ζ) trace_unsym
      = markovSymmetrizedV21Character ζ trace_unsym := by
  unfold markovSymmetrizedV21Character
  rw [algCosPhase_inv hζ]

/-! ## Top-level export -/

-- Ref: [leitner2026] prop:hoefsmit-V21-cos-symmetrization
-- Ref: [hoefsmit1974]
-- Ref: [jones1987] https://doi.org/10.2307/1971403
/-- **Hoefsmit `V_(2,1)` cosine symmetrisation (algebraic canonical export).**
Bundles the Hecke quadratic identity on `σ_0` and root-parameterised `σ_1`, the
trace and determinant closed forms for `σ_1`, and phase-inversion invariance
(`ζ ↔ ζ⁻¹`) of the Markov-symmetrised character, over any commutative ring `R`
with `q`, `q² + 1`, `ζ` units. -/
theorem hoefsmit_V21_cos_symmetrization {R : Type*} [CommRing R]
    (q b ζ : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (hζ : IsUnit ζ)
    (hb : b ^ 2 = hoefsmit_b_sq q) :
    (hoefsmit_sigma0 q * hoefsmit_sigma0 q
       = (q - Ring.inverse q) • hoefsmit_sigma0 q + (1 : Matrix (Fin 2) (Fin 2) R))
    ∧
    (hoefsmit_sigma1 q b * hoefsmit_sigma1 q b
       = (q - Ring.inverse q) • hoefsmit_sigma1 q b + (1 : Matrix (Fin 2) (Fin 2) R))
    ∧
    (Matrix.trace (hoefsmit_sigma1 q b) = q - Ring.inverse q)
    ∧
    (Matrix.det (hoefsmit_sigma1 q b) = -1)
    ∧
    (∀ trace_unsym : R,
       markovSymmetrizedV21Character (Ring.inverse ζ) trace_unsym
         = markovSymmetrizedV21Character ζ trace_unsym) :=
  ⟨hoefsmit_sigma0_hecke_quadratic q hq,
   hoefsmit_sigma1_hecke_quadratic q b hq hq2 hb,
   hoefsmit_sigma1_trace_eq q b hq hq2,
   hoefsmit_sigma1_det_eq q b hb,
   hoefsmit_V21_symmetrization_even hζ⟩

/-- **Algebraic eigenphase forcing.** For a unimodular (`det = 1`) `2 × 2`
matrix whose eigenvalues `{ζ, ζ⁻¹}` (`ζ` a unit) satisfy the characteristic
polynomial `ζ² - t · ζ + 1 = 0`, with `2` a unit, the doubled algebraic cosine
`2 · algCosPhase ζ = ζ + ζ⁻¹` is forced to equal `t`. -/
theorem eigenphase_forced {R : Type*} [CommRing R] (h2 : IsUnit (2 : R))
    {t ζ : R} (hζ : IsUnit ζ) (hchar : ζ ^ 2 - t * ζ + 1 = 0) :
    2 * algCosPhase ζ = t := by
  have e2 : (2 : R) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
  have e : ζ * Ring.inverse ζ = 1 := Ring.mul_inverse_cancel _ hζ
  unfold algCosPhase
  linear_combination (ζ + Ring.inverse ζ) * e2 + Ring.inverse ζ * hchar - (ζ - t) * e

/-! ## Unit-ring specializations (formerly `FieldForm`)

Over any commutative ring, phase inversion `ζ ↦ Ring.inverse ζ` is an involution on units, so the
parity holds for every unit `ζ`. -/

section UnitForm

variable {K : Type*} [CommRing K]

/-- Phase-inversion parity for a unit `ζ` over any commutative ring. -/
theorem algCosPhase_inv_field {ζ : K} (hζ : IsUnit ζ) :
    algCosPhase (Ring.inverse ζ) = algCosPhase ζ := by
  unfold algCosPhase
  obtain ⟨u, rfl⟩ := hζ
  simp only [Ring.inverse_unit, inv_inv]
  ring

/-- Phase-inversion invariance of the Markov-symmetrised character for a unit `ζ` over any
commutative ring. -/
theorem hoefsmit_V21_symmetrization_even_field {ζ : K} (hζ : IsUnit ζ) (trace_unsym : K) :
    markovSymmetrizedV21Character (Ring.inverse ζ) trace_unsym
      = markovSymmetrizedV21Character ζ trace_unsym := by
  unfold markovSymmetrizedV21Character
  rw [algCosPhase_inv_field hζ]

end UnitForm

end

end QOU.BraidKnot
