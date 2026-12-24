import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import QOU.Core.QStep

/-!
# Eigenvalues of the γγ vertex `σ₀σ₁⁻¹` on the `(2,1)` block of `H₃(q)`

PR #8804 §36 (owner, 2026-11-22: *"Try eigenvalues approach"*, then *"Prove the H₃ eigenvalue
facts in Lean"*). The probe `mn_vertex_eigenvalue_probe.py` measured these; this file proves them.

Hoefsmit form of the `(2,1)` block, over a commutative ring `R` (§7c) with `q : Rˣ` and
`1 − q⁴` a unit: `σ₀ = diag(q, −q⁻¹)`, `σ₁ = [[a, b], [b, a']]` with `a = h/(1 − q⁴)`,
`a' = h/(1 − q⁻⁴)`, `h = q − q⁻¹`, and `b` any element with `b² = 1 + a·a'` (a square root,
kept as a hypothesis so nothing archimedean enters). Division is `Ring.inverse`; over a field
the statements are the familiar ones with `≠ 0` hypotheses. `1 − q⁻⁴ = −q⁻⁴(1 − q⁴)` is then
a unit too, so it needs no hypothesis of its own.

## What is proved (sorry-free)
* `a_add_a'` — `a + a' = h`.
* `sigma1_hecke` — `σ₁² = h·σ₁ + 1` (the data are a Hecke representation).
* `vertex_det` — `det(σ₀σ₁⁻¹) = 1`, with `σ₁⁻¹ = σ₁ − h`. So the eigenvalues are `λ, λ⁻¹`.
* `vertex_trace` — `tr(σ₀σ₁⁻¹) = −(q⁴ − q² + 1)·q⁻²`.
* `vertex_cayley_hamilton` — `V² − (tr V)·V + 1 = 0`.
* `trace_formula_at_one` — the trace formula at `q = 1` is `−1`, so the characteristic
  polynomial there is `x² + x + 1`: the eigenvalues are the primitive cube roots of unity.

The value at `q = 1` is taken from the closed-form trace, which is a polynomial in `q, q⁻¹`;
the Hoefsmit entries themselves are singular at `q = 1` (`1 − q⁴ = 0`). The phase
`arccos(−1/2)/2π = 1/3` is in `QOU.Transcendental.MassTheory.GammaGammaVertexEigenvalues`.

Namespace `…GammaGammaVertexEigenvaluesUnits` (units form, `q : Rˣ`): the `IsUnit`-hypothesis
form of the same facts lives in `QOU.Core.GammaGammaVertexEigenvalues` under
`QOU.MassTheory.GammaGammaVertexEigenvalues`, and the two modules declared the same
fully-qualified names, so they could not be imported together.
-/

namespace QOU.MassTheory.GammaGammaVertexEigenvaluesUnits

open Matrix

variable {R : Type*} [CommRing R]

/-- `Ring.inverse a = b` from `a * b = 1`. -/
lemma inverse_eq_of_mul_eq_one {a b : R} (h : a * b = 1) : Ring.inverse a = b := by
  simpa using Ring.inverse_unit (Units.mkOfMulEqOne a b h)

/-- `h = q − q⁻¹`. -/
def hq (q : Rˣ) : R := QStep.stepTwo (q : R) ((q⁻¹ : Rˣ) : R)
noncomputable def aq (q : Rˣ) : R := hq q * Ring.inverse (1 - (q : R) ^ 4)
noncomputable def aq' (q : Rˣ) : R := hq q * Ring.inverse (1 - ((q⁻¹ : Rˣ) : R) ^ 4)

def s0 (q : Rˣ) : Matrix (Fin 2) (Fin 2) R := !![(q : R), 0; 0, -((q⁻¹ : Rˣ) : R)]
noncomputable def s1 (q : Rˣ) (b : R) : Matrix (Fin 2) (Fin 2) R := !![aq q, b; b, aq' q]
/-- `σ₁⁻¹ = σ₁ − h` (Hecke relation). -/
noncomputable def s1inv (q : Rˣ) (b : R) : Matrix (Fin 2) (Fin 2) R :=
  s1 q b - hq q • (1 : Matrix (Fin 2) (Fin 2) R)
/-- The γγ pair-production vertex `σ₀σ₁⁻¹`. -/
noncomputable def vertex (q : Rˣ) (b : R) : Matrix (Fin 2) (Fin 2) R := s0 q * s1inv q b

variable {q : Rˣ} {b : R}

/-- `a' = −q⁴·a`: `1/(1 − q⁻⁴) = −q⁴/(1 − q⁴)`. -/
lemma aq'_eq (h4 : IsUnit (1 - (q : R) ^ 4)) : aq' q = -(q : R) ^ 4 * aq q := by
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hi : (1 - (q : R) ^ 4) * Ring.inverse (1 - (q : R) ^ 4) = 1 :=
    Ring.mul_inverse_cancel _ h4
  have hj : Ring.inverse (1 - ((q⁻¹ : Rˣ) : R) ^ 4) =
      -(q : R) ^ 4 * Ring.inverse (1 - (q : R) ^ 4) := by
    apply inverse_eq_of_mul_eq_one
    linear_combination (Ring.inverse (1 - (q : R) ^ 4) *
      (1 + (q : R) * ((q⁻¹ : Rˣ) : R)) * (1 + ((q : R) * ((q⁻¹ : Rˣ) : R)) ^ 2)) * hqq + hi
  unfold aq aq'
  rw [hj]
  ring

lemma a_add_a' (h4 : IsUnit (1 - (q : R) ^ 4)) : aq q + aq' q = hq q := by
  have hi : (1 - (q : R) ^ 4) * Ring.inverse (1 - (q : R) ^ 4) = 1 :=
    Ring.mul_inverse_cancel _ h4
  rw [aq'_eq h4]
  unfold aq
  linear_combination hq q * hi

lemma sigma1_hecke (h4 : IsUnit (1 - (q : R) ^ 4)) (hb : b ^ 2 = 1 + aq q * aq' q) :
    s1 q b * s1 q b = hq q • s1 q b + 1 := by
  have hs := a_add_a' h4
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s1, Matrix.mul_apply, Fin.sum_univ_two] <;>
    [linear_combination hb + aq q * hs; linear_combination b * hs; linear_combination b * hs;
     linear_combination hb + aq' q * hs]

/-- `a·q(1 + q²) = −1`, i.e. `a = −1/(q(1 + q²))`. -/
lemma aq_closed (h4 : IsUnit (1 - (q : R) ^ 4)) : aq q * ((q : R) * (1 + (q : R) ^ 2)) = -1 := by
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hi : (1 - (q : R) ^ 4) * Ring.inverse (1 - (q : R) ^ 4) = 1 :=
    Ring.mul_inverse_cancel _ h4
  unfold aq hq QStep.stepTwo
  linear_combination (-(1 + (q : R) ^ 2) * Ring.inverse (1 - (q : R) ^ 4)) * hqq - hi

theorem vertex_det (h4 : IsUnit (1 - (q : R) ^ 4)) (hb : b ^ 2 = 1 + aq q * aq' q) :
    (vertex q b).det = 1 := by
  have hs := a_add_a' h4
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  simp only [vertex, Matrix.det_mul, s0, s1inv, s1, Matrix.det_fin_two_of]
  rw [Matrix.det_fin_two]
  simp [Matrix.sub_apply, Matrix.smul_apply]
  linear_combination ((q : R) * ((q⁻¹ : Rˣ) : R)) * hb +
    ((q : R) * ((q⁻¹ : Rˣ) : R) * hq q) * hs +
    (1 - b ^ 2 + aq q * aq' q - hq q * aq q - hq q * aq' q + hq q ^ 2) * hqq

lemma vertex_eq : vertex q b =
    !![(q : R) * (aq q - hq q), (q : R) * b;
      -((q⁻¹ : Rˣ) : R) * b, -((q⁻¹ : Rˣ) : R) * (aq' q - hq q)] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [vertex, s0, s1inv, s1, Matrix.mul_apply, Fin.sum_univ_two]

theorem vertex_trace (h4 : IsUnit (1 - (q : R) ^ 4)) :
    (vertex q b).trace = -((q : R) ^ 4 - (q : R) ^ 2 + 1) * ((q⁻¹ : Rˣ) : R) ^ 2 := by
  have hs := a_add_a' h4
  have ha := aq_closed h4
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have ha' : aq' q = hq q - aq q := by linear_combination hs
  rw [vertex_eq, Matrix.trace_fin_two_of, ha']
  unfold hq QStep.stepTwo
  set qi := ((q⁻¹ : Rˣ) : R)
  set t := (q : R) * (aq q - ((q : R) - qi)) + -qi * ((q : R) - qi - aq q - ((q : R) - qi))
  have h1 : t * (q : R) ^ 2 = -((q : R) ^ 4 - (q : R) ^ 2 + 1) := by
    simp only [t]
    linear_combination ha + (aq q * (q : R) + (q : R) ^ 2) * hqq
  linear_combination qi ^ 2 * h1 - t * ((q : R) * qi + 1) * hqq

/-- Cayley–Hamilton for the vertex: `V² − (tr V)·V + 1 = 0`. -/
theorem vertex_cayley_hamilton (h4 : IsUnit (1 - (q : R) ^ 4)) (hb : b ^ 2 = 1 + aq q * aq' q) :
    vertex q b * vertex q b - (vertex q b).trace • vertex q b + 1 = 0 := by
  have hd := vertex_det h4 hb
  rw [Matrix.det_fin_two] at hd
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.trace_fin_two] <;>
    first | ring1 | linear_combination hd | linear_combination -hd

/-- The closed-form trace `−(q⁴ − q² + 1)·q⁻²` at `q = 1` is `−1`: the characteristic polynomial
is `x² + x + 1`. Holds in any commutative ring. -/
theorem trace_formula_at_one : (-(1 ^ 4 - 1 ^ 2 + 1) * 1 ^ 2 : R) = -1 := by norm_num

end QOU.MassTheory.GammaGammaVertexEigenvaluesUnits
