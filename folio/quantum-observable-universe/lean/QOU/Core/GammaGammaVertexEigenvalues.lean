import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import QOU.Core.QStep

/-!
# Eigenvalues of the γγ vertex `σ₀σ₁⁻¹` on the `(2,1)` block of `H₃(q)`: the algebraic part

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.GammaGammaVertexEigenvalues`**
(per-theorem strangler, `skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old
name and namespace. Over a generic commutative ring `R` (`q⁻¹ = Ring.inverse q`, the old `≠ 0` hypotheses
as `IsUnit`, equivalent over a field): `sigma1_hecke`, `vertex_det`, `vertex_trace`,
`vertex_cayley_hamilton`, `trace_formula_at_one`. The `arccos` value at `q = 1` stays in the
Transcendental module.
-/

namespace QOU.MassTheory.GammaGammaVertexEigenvalues

open Matrix

section Generic

variable {R : Type*} [CommRing R]

/-- `h = q − q⁻¹`, with `q⁻¹ = Ring.inverse q` (the inverse when `q` is a unit). -/
noncomputable def hq (q : R) : R := QStep.stepTwo q (Ring.inverse q)

noncomputable def aq (q : R) : R := hq q * Ring.inverse (1 - q ^ 4)

noncomputable def aq' (q : R) : R := hq q * Ring.inverse (1 - Ring.inverse q ^ 4)

noncomputable def s0 (q : R) : Matrix (Fin 2) (Fin 2) R := !![q, 0; 0, -Ring.inverse q]

noncomputable def s1 (q b : R) : Matrix (Fin 2) (Fin 2) R := !![aq q, b; b, aq' q]

/-- `σ₁⁻¹ = σ₁ − h` (Hecke relation). -/
noncomputable def s1inv (q b : R) : Matrix (Fin 2) (Fin 2) R :=
  s1 q b - hq q • (1 : Matrix (Fin 2) (Fin 2) R)

/-- The γγ pair-production vertex `σ₀σ₁⁻¹`. -/
noncomputable def vertex (q b : R) : Matrix (Fin 2) (Fin 2) R := s0 q * s1inv q b

variable {q b : R}

lemma a_add_a' (hq0 : IsUnit q) (h4 : IsUnit (1 - q ^ 4))
    (h4' : IsUnit (1 - Ring.inverse q ^ 4)) :
    aq q + aq' q = hq q := by
  unfold aq aq' hq
  have e := Ring.mul_inverse_cancel _ hq0
  have e4 := Ring.mul_inverse_cancel _ h4
  have e4' := Ring.mul_inverse_cancel _ h4'
  simp only [QStep.stepTwo]
  · linear_combination (-(q - Ring.inverse q)*(q^4*Ring.inverse q^4*Ring.inverse (1
      - q ^ 4)*Ring.inverse (1 - Ring.inverse q ^ 4)
      + q^3*Ring.inverse q^3*Ring.inverse (1 - q ^ 4)*Ring.inverse (1 - Ring.inverse q ^ 4)
      + q^2*Ring.inverse q^2*Ring.inverse (1 - q ^ 4)*Ring.inverse (1 - Ring.inverse q ^ 4)
      + q*Ring.inverse q*Ring.inverse (1 - q ^ 4)*Ring.inverse (1 - Ring.inverse q ^ 4)
      + Ring.inverse (1 - q ^ 4) + Ring.inverse (1 - Ring.inverse q ^ 4) - 1)) * e
      + (-q*Ring.inverse q*(q - Ring.inverse q)*(Ring.inverse q^4*Ring.inverse (1
      - q ^ 4)*Ring.inverse (1 - Ring.inverse q ^ 4) - Ring.inverse (1 - q ^ 4)*Ring.inverse (1
      - Ring.inverse q ^ 4) + Ring.inverse (1 - q ^ 4)
      + Ring.inverse (1 - Ring.inverse q ^ 4) - 1)) * e4
      + (q*Ring.inverse q*Ring.inverse (1 - q ^ 4)*(q - 1)*(q + 1)*(q - Ring.inverse q)*(q^2
      + 1)*(Ring.inverse (1 - q ^ 4) - 1)) * e4'

lemma sigma1_hecke (hq0 : IsUnit q) (h4 : IsUnit (1 - q ^ 4))
    (h4' : IsUnit (1 - Ring.inverse q ^ 4))
    (hb : b ^ 2 = 1 + aq q * aq' q) :
    s1 q b * s1 q b = hq q • s1 q b + 1 := by
  have hs := a_add_a' hq0 h4 h4'
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s1, Matrix.mul_apply, Fin.sum_univ_two] <;>
    [linear_combination hb + aq q * hs; linear_combination b * hs; linear_combination b * hs;
     linear_combination hb + aq' q * hs]

lemma aq_closed (hq0 : IsUnit q) (h4 : IsUnit (1 - q ^ 4)) :
    IsUnit (q * (1 + q ^ 2)) ∧ aq q = -1 * Ring.inverse (q * (1 + q ^ 2)) := by
  have h2 : IsUnit (1 + q ^ 2) := by
    have h : (1 - q ^ 2) * (1 + q ^ 2) = 1 - q ^ 4 := by ring
    rw [← h] at h4
    exact isUnit_of_mul_isUnit_right h4
  have hu : IsUnit (q * (1 + q ^ 2)) := hq0.mul h2
  refine ⟨hu, ?_⟩
  unfold aq hq
  have e := Ring.mul_inverse_cancel _ hq0
  have e4 := Ring.mul_inverse_cancel _ h4
  have eu := Ring.mul_inverse_cancel _ hu
  simp only [QStep.stepTwo]
  · linear_combination (-q^3*Ring.inverse q*Ring.inverse (1 - q ^ 4)*Ring.inverse (q * (1
      + q ^ 2)) - q*Ring.inverse q*Ring.inverse (1 - q ^ 4)*Ring.inverse (q * (1
      + q ^ 2)) - q*Ring.inverse (1 - q ^ 4)
      + Ring.inverse q*Ring.inverse (1 - q ^ 4) - Ring.inverse (q * (1 + q ^ 2))) * e
      + (q*Ring.inverse q*(q^4*Ring.inverse (1 - q ^ 4)*Ring.inverse (q * (1
      + q ^ 2)) - q^3*Ring.inverse q*Ring.inverse (1 - q ^ 4)*Ring.inverse (q * (1 + q ^ 2))
      + q^2*Ring.inverse (1 - q ^ 4)*Ring.inverse (q * (1
      + q ^ 2)) - q*Ring.inverse q*Ring.inverse (1 - q ^ 4)*Ring.inverse (q * (1
      + q ^ 2)) - q*Ring.inverse (1 - q ^ 4)
      + Ring.inverse q*Ring.inverse (1 - q ^ 4) - Ring.inverse (q * (1 + q ^ 2)))) * e4
      + (q*Ring.inverse q*Ring.inverse (1 - q ^ 4)^2*(q - 1)*(q + 1)*(q - Ring.inverse q)*(q^2
      + 1)) * eu

theorem vertex_det (hq0 : IsUnit q) (h4 : IsUnit (1 - q ^ 4))
    (h4' : IsUnit (1 - Ring.inverse q ^ 4))
    (hb : b ^ 2 = 1 + aq q * aq' q) : (vertex q b).det = 1 := by
  have hs := a_add_a' hq0 h4 h4'
  have e := Ring.mul_inverse_cancel _ hq0
  simp only [vertex, Matrix.det_mul, s0, s1inv, s1, Matrix.det_fin_two_of]
  rw [Matrix.det_fin_two]
  simp [Matrix.sub_apply, Matrix.smul_apply]
  · linear_combination (q*Ring.inverse q) * hb + ((hq q)*q*Ring.inverse q) * hs + (1) * e

lemma vertex_eq : vertex q b =
    !![q * (aq q - hq q), q * b; -Ring.inverse q * b, -Ring.inverse q * (aq' q - hq q)] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [vertex, s0, s1inv, s1, Matrix.mul_apply, Fin.sum_univ_two]

theorem vertex_trace (hq0 : IsUnit q) (h4 : IsUnit (1 - q ^ 4))
    (h4' : IsUnit (1 - Ring.inverse q ^ 4)) :
    (vertex q b).trace = -(q ^ 4 - q ^ 2 + 1) * Ring.inverse (q ^ 2) := by
  have hs := a_add_a' hq0 h4 h4'
  obtain ⟨hu, ha⟩ := aq_closed hq0 h4
  have ha' : aq' q = hq q - aq q := by linear_combination hs
  rw [vertex_eq, Matrix.trace_fin_two_of, ha', ha]
  unfold hq
  have e := Ring.mul_inverse_cancel _ hq0
  have eu := Ring.mul_inverse_cancel _ hu
  have e2 := Ring.mul_inverse_cancel _ (hq0.pow 2)
  simp only [QStep.stepTwo]
  · linear_combination (q^6*Ring.inverse (q * (1 + q ^ 2))*Ring.inverse q*Ring.inverse (q ^ 2)
      + q^4*Ring.inverse (q * (1
      + q ^ 2))*Ring.inverse q*Ring.inverse (q ^ 2) - q^4*Ring.inverse (q ^ 2)
      - q^2*Ring.inverse (q * (1 + q ^ 2))*Ring.inverse q*Ring.inverse (q ^ 2)
      + q^2*Ring.inverse (q ^ 2) + q^2 + q*Ring.inverse (q * (1 + q ^ 2)) - q*Ring.inverse q
      + Ring.inverse (q * (1 + q ^ 2))*Ring.inverse q - Ring.inverse (q ^ 2)) * e
      + (-q*Ring.inverse q*(q^4*Ring.inverse (q ^ 2) + q^3*Ring.inverse (q * (1
      + q ^ 2))*Ring.inverse (q ^ 2) + q^2*Ring.inverse (q * (1
      + q ^ 2))*Ring.inverse q*Ring.inverse (q ^ 2) - q^2*Ring.inverse (q ^ 2) - q^2
      - q*Ring.inverse (q * (1 + q ^ 2)) + q*Ring.inverse q - Ring.inverse (q * (1
      + q ^ 2))*Ring.inverse q + Ring.inverse (q ^ 2))) * eu + (q^2*Ring.inverse (q * (1
      + q ^ 2))*Ring.inverse q*(q^2 + 1)*(q^2 + q*Ring.inverse (q * (1
      + q ^ 2)) - q*Ring.inverse q + Ring.inverse (q * (1 + q ^ 2))*Ring.inverse q)) * e2

/-- Cayley–Hamilton for the vertex: `V² − (tr V)·V + 1 = 0`. -/
theorem vertex_cayley_hamilton (hq0 : IsUnit q) (h4 : IsUnit (1 - q ^ 4))
    (h4' : IsUnit (1 - Ring.inverse q ^ 4))
    (hb : b ^ 2 = 1 + aq q * aq' q) :
    vertex q b * vertex q b - (vertex q b).trace • vertex q b + 1 = 0 := by
  have hd := vertex_det hq0 h4 h4' hb
  rw [Matrix.det_fin_two] at hd
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.trace_fin_two] <;>
    first | ring1 | linear_combination hd | linear_combination -hd

/-- The closed-form trace at `q = 1` is `−1`: the characteristic polynomial is `x² + x + 1`.
Holds in any commutative ring. -/
theorem trace_formula_at_one : (-(1 ^ 4 - 1 ^ 2 + 1) * Ring.inverse (1 ^ 2) : R) = -1 := by
  simp

end Generic

end QOU.MassTheory.GammaGammaVertexEigenvalues
