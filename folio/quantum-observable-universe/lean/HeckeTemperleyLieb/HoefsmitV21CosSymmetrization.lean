import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic
import MathlibExt.QStep

/-!
# QOU.BraidKnot.hoefsmit_V21_cos_symmetrization

Algebraic Hoefsmit seminormal matrices for the 2-dimensional irreducible
representation `V_(2,1)` of `H_3(q)` together with cyclotomic phase
symmetrisation over an arbitrary field `R`.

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

/-- Hoefsmit diagonal `d_1` entry of `ρ_(2,1)(σ_1)`: `q³ / (q² + 1)`. -/
def hoefsmit_d1 {R : Type*} [Field R] (q : R) : R := q ^ 3 / (q ^ 2 + 1)

/-- Hoefsmit diagonal `d_2` entry of `ρ_(2,1)(σ_1)`: `-q⁻¹ / (q² + 1)`. -/
def hoefsmit_d2 {R : Type*} [Field R] (q : R) : R := -q⁻¹ / (q ^ 2 + 1)

/-- Off-diagonal coupling square `b² = d_1 · d_2 + 1` (Hecke quadratic
constraint on `σ_1`). -/
def hoefsmit_b_sq {R : Type*} [Field R] (q : R) : R :=
  hoefsmit_d1 q * hoefsmit_d2 q + 1

/-- The Hoefsmit `ρ_(2,1)(σ_0)` `2 × 2` diagonal matrix over `R`. -/
def hoefsmit_sigma0 {R : Type*} [Field R] (q : R) : Matrix (Fin 2) (Fin 2) R :=
  !![q, 0; 0, -q⁻¹]

/-- Generic `2 × 2` symmetric Hoefsmit matrix `!![d1, b; b, d2]`. -/
def hoefsmit_sigma1_gen {R : Type*} [Field R]
    (d1 d2 b : R) : Matrix (Fin 2) (Fin 2) R :=
  !![d1, b; b, d2]

/-- Root-parameterised Hoefsmit `ρ_(2,1)(σ_1)` `2 × 2` matrix carrying its
off-diagonal coupling root `b : R` (`b² = hoefsmit_b_sq q`). -/
def hoefsmit_sigma1 {R : Type*} [Field R]
    (q b : R) : Matrix (Fin 2) (Fin 2) R :=
  hoefsmit_sigma1_gen (hoefsmit_d1 q) (hoefsmit_d2 q) b

/-! ## Hecke quadratic identity on `σ_0` -/

-- Ref: [leitner2026] prop:hoefsmit-V21-cos-symmetrization
-- Ref: [hoefsmit1974] Hoefsmit, Representations of Hecke algebras of finite groups with BN-pairs of classical type, PhD thesis (1974)
/-- `σ_0`'s diagonal action squares to the Hecke quadratic identity
`M² = (q - q⁻¹) M + I` over any field `R`. -/
theorem hoefsmit_sigma0_hecke_quadratic {R : Type*} [Field R]
    (q : R) (hq : q ≠ 0) :
    hoefsmit_sigma0 q * hoefsmit_sigma0 q
      = (q - q⁻¹) • hoefsmit_sigma0 q + (1 : Matrix (Fin 2) (Fin 2) R) := by
  unfold hoefsmit_sigma0
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Matrix.add_apply, Fin.sum_univ_succ] <;>
    field_simp <;>
    ring

/-! ## Hecke quadratic identity on `σ_1` (root-parameterised Hoefsmit matrix) -/

/-- Closed rational form `b² = (q⁴ + q² + 1) / (q² + 1)²` over any field `R`. -/
lemma hoefsmit_b_sq_closed_form {R : Type*} [Field R]
    (q : R) (_hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    hoefsmit_b_sq q = (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2 := by
  unfold hoefsmit_b_sq hoefsmit_d1 hoefsmit_d2
  field_simp
  ring

-- Ref: [leitner2026] prop:hoefsmit-V21-cos-symmetrization
-- Ref: [hoefsmit1974]
/-- Trace of `σ_1`: `tr(σ_1) = d_1 + d_2 = q - q⁻¹`. -/
theorem hoefsmit_sigma1_trace_eq {R : Type*} [Field R]
    (q b : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    Matrix.trace (hoefsmit_sigma1 q b) = q - q⁻¹ := by
  unfold hoefsmit_sigma1 hoefsmit_sigma1_gen hoefsmit_d1 hoefsmit_d2
  simp [Matrix.trace, Fin.sum_univ_succ]
  field_simp
  ring

-- Ref: [leitner2026] prop:hoefsmit-V21-cos-symmetrization
-- Ref: [hoefsmit1974]
/-- Determinant of `σ_1`: `det(σ_1) = d_1 · d_2 - b² = -1` whenever
`b² = hoefsmit_b_sq q`. -/
theorem hoefsmit_sigma1_det_eq {R : Type*} [Field R]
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
whenever `b² = hoefsmit_b_sq q`. -/
theorem hoefsmit_sigma1_hecke_quadratic {R : Type*} [Field R]
    (q b : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (hb : b ^ 2 = hoefsmit_b_sq q) :
    hoefsmit_sigma1 q b * hoefsmit_sigma1 q b
      = (q - q⁻¹) • hoefsmit_sigma1 q b + (1 : Matrix (Fin 2) (Fin 2) R) := by
  have hb' : b * b = hoefsmit_d1 q * hoefsmit_d2 q + 1 := by
    rw [← sq, hb]
    rfl
  unfold hoefsmit_sigma1 hoefsmit_sigma1_gen
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Matrix.add_apply, Fin.sum_univ_succ, hb'] <;>
    simp only [hoefsmit_d1, hoefsmit_d2] <;>
    field_simp <;>
    ring

/-! ## Algebraic phase-unit symmetrisation -/

/-- Convention-neutral rational kernel `u / (u² + 1)`. -/
def cosKernel {R : Type*} [Field R] (u : R) : R := u / (u ^ 2 + 1)

/-- Convention-D Markov parameter `z_D(q) = q³ / (q² + 1) = q² · cosKernel q`. -/
def markovZ_D {R : Type*} [Field R] (q : R) : R := q ^ 2 * cosKernel q

/-- Quantum-integer Hecke differential `h = q - q⁻¹`. -/
def heckeH {R : Type*} [Field R] (q : R) : R := QOU.Core.QStep.stepTwo q q⁻¹

/-- Algebraic cosine `(ζ + ζ⁻¹) / 2` associated with a phase unit `ζ : R`. -/
def algCosPhase {R : Type*} [Field R] (ζ : R) : R := (ζ + ζ⁻¹) / 2

/-- Phase-inversion parity `algCosPhase(ζ⁻¹) = algCosPhase(ζ)`. -/
theorem algCosPhase_inv {R : Type*} [Field R] (ζ : R) :
    algCosPhase ζ⁻¹ = algCosPhase ζ := by
  unfold algCosPhase
  rw [inv_inv, add_comm]

-- Ref: [leitner2026] prop:hoefsmit-V21-cos-symmetrization
-- Ref: [jones1987] https://doi.org/10.2307/1971403
/-- Markov-symmetrised `V_(2,1)` character scaling the unsymmetrised trace by
`algCosPhase ζ = (ζ + ζ⁻¹) / 2`. -/
def markovSymmetrizedV21Character {R : Type*} [Field R]
    (ζ : R) (trace_unsym : R) : R :=
  trace_unsym * algCosPhase ζ

/-- Phase-inversion invariance of the Markov-symmetrised character (`ζ ↔ ζ⁻¹`). -/
theorem hoefsmit_V21_symmetrization_even {R : Type*} [Field R]
    (ζ : R) (trace_unsym : R) :
    markovSymmetrizedV21Character ζ⁻¹ trace_unsym
      = markovSymmetrizedV21Character ζ trace_unsym := by
  unfold markovSymmetrizedV21Character
  rw [algCosPhase_inv]

/-! ## Top-level export -/

-- Ref: [leitner2026] prop:hoefsmit-V21-cos-symmetrization
-- Ref: [hoefsmit1974]
-- Ref: [jones1987] https://doi.org/10.2307/1971403
/-- **Hoefsmit `V_(2,1)` cosine symmetrisation (algebraic canonical export).**
Bundles the Hecke quadratic identity on `σ_0` and root-parameterised `σ_1`, the
trace and determinant closed forms for `σ_1`, and phase-inversion invariance
(`ζ ↔ ζ⁻¹`) of the Markov-symmetrised character over any field `R`. -/
theorem hoefsmit_V21_cos_symmetrization {R : Type*} [Field R]
    (q b ζ : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (hb : b ^ 2 = hoefsmit_b_sq q) :
    (hoefsmit_sigma0 q * hoefsmit_sigma0 q
       = (q - q⁻¹) • hoefsmit_sigma0 q + (1 : Matrix (Fin 2) (Fin 2) R))
    ∧
    (hoefsmit_sigma1 q b * hoefsmit_sigma1 q b
       = (q - q⁻¹) • hoefsmit_sigma1 q b + (1 : Matrix (Fin 2) (Fin 2) R))
    ∧
    (Matrix.trace (hoefsmit_sigma1 q b) = q - q⁻¹)
    ∧
    (Matrix.det (hoefsmit_sigma1 q b) = -1)
    ∧
    (∀ trace_unsym : R,
       markovSymmetrizedV21Character ζ⁻¹ trace_unsym
         = markovSymmetrizedV21Character ζ trace_unsym) :=
  ⟨hoefsmit_sigma0_hecke_quadratic q hq,
   hoefsmit_sigma1_hecke_quadratic q b hq hq2 hb,
   hoefsmit_sigma1_trace_eq q b hq hq2,
   hoefsmit_sigma1_det_eq q b hb,
   hoefsmit_V21_symmetrization_even ζ⟩

/-- **Algebraic eigenphase forcing.** For a unimodular (`det = 1`) `2 × 2`
matrix whose eigenvalues `{ζ, ζ⁻¹}` (`ζ ≠ 0`) satisfy the characteristic
polynomial `ζ² - t · ζ + 1 = 0` in a field of characteristic `≠ 2`, the doubled
algebraic cosine `2 · algCosPhase ζ = ζ + ζ⁻¹` is forced to equal `t`. -/
theorem eigenphase_forced {R : Type*} [Field R] (h2 : (2 : R) ≠ 0)
    {t ζ : R} (hζ : ζ ≠ 0) (hchar : ζ ^ 2 - t * ζ + 1 = 0) :
    2 * algCosPhase ζ = t := by
  have h2cos : 2 * algCosPhase ζ = ζ + ζ⁻¹ := by
    unfold algCosPhase
    exact mul_div_cancel₀ (ζ + ζ⁻¹) h2
  rw [h2cos]
  have hinv : ζ * ζ⁻¹ - 1 = 0 := sub_eq_zero.mpr (mul_inv_cancel₀ hζ)
  have hmul : ζ * (ζ + ζ⁻¹ - t) = 0 := by
    linear_combination hchar + hinv
  exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left hζ)

end QOU.BraidKnot
