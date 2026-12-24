import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic

/-!
# The seminormal representation on `V_(2,1)`, and why its characters cannot be the ladder phase

This module formalises the `H₃(q)` seminormal representation on `V_(2,1)` over an
arbitrary field `K`, parameterised by a coupling root `b : K` satisfying
`HoefsmitCouplingSq q b` (`b² = (q⁴ + q² + 1) / (q² + 1)²`):

* `σ₁ = diag(q, -q⁻¹)` on the standard tableaux `[[1,2],[3]]`, `[[1,3],[2]]`.
* `σ₂ = !![d₂, b; b, d₁]` with `d₁ = q³ / (q² + 1)`, `d₂ = -1 / (q(q² + 1))`.
* `det(σ₁) = det(σ₂) = -1`, so `det(σ₁σ₂) = +1`, while `trace(σ₁σ₂) = -1`
  identically in `q` (independent of `b`).
* Consequently any phase unit `ζ : K` (`ζ ≠ 0`) matching
  `trace(σ₁σ₂) = ζ + ζ⁻¹` is pinned to a primitive cube root of unity satisfying
  `1 + ζ + ζ² = 0` (`ζ + ζ⁻¹ = -1`), with zero `q`-dependence.

The archimedean `Real.sqrt` / `Real.cos` specialisation lives in
`QOU.Transcendental.HeckeTemperleyLieb.SeminormalV21TraceReal`.

-- Ref: [hoefsmit1974] Hoefsmit, Representations of Hecke algebras of finite groups with BN-pairs of classical type, PhD thesis (1974)
-/

namespace QOU.QBeta.Seminormal

open Matrix

variable {K : Type*} [CommRing K]

/-- `σ₁ = diag(q, -(Ring.inverse q))` on the two standard tableaux of shape `(2, 1)`. -/
noncomputable def sigma1 (q : K) : Matrix (Fin 2) (Fin 2) K :=
  !![q, 0; 0, -(Ring.inverse q)]

/-- Lower-right seminormal entry, `d₁ = q³ / (q² + 1)`. -/
noncomputable def d1 (q : K) : K := q ^ 3 * Ring.inverse (q ^ 2 + 1)

/-- Upper-left seminormal entry, `d₂ = -1 / (q(q² + 1))`. -/
noncomputable def d2 (q : K) : K := -(Ring.inverse q * Ring.inverse (q ^ 2 + 1))

/-- Algebraic defining polynomial for the Hoefsmit off-diagonal coupling `b`:
`b² = (q⁴ + q² + 1) / (q² + 1)²`. -/
def HoefsmitCouplingSq (q b : K) : Prop :=
  b ^ 2 = (q ^ 4 + q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) ^ 2

/-- `σ₂` in the symmetric gauge, parameterised by root `b : K`. -/
noncomputable def sigma2 (q b : K) : Matrix (Fin 2) (Fin 2) K :=
  !![d2 q, b; b, d1 q]

/-- `d₁ + d₂ = h = q - (Ring.inverse q)`: the Hecke trace condition. -/
theorem d1_add_d2 {q : K} (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    d1 q + d2 q = q - (Ring.inverse q) := by
  unfold d1 d2
  linear_combination (-q^3*(Ring.inverse (q ^ 2 + 1)) + q^2*(Ring.inverse q)*(Ring.inverse (q ^ 2 + 1)) + q + (Ring.inverse q)*(Ring.inverse (q ^ 2 + 1)) - (Ring.inverse q)) * (Ring.mul_inverse_cancel _ hq) + (q*(Ring.inverse q)*(q - (Ring.inverse q))) * (Ring.mul_inverse_cancel _ hq2)

/-- **The off-diagonal square is `d₁d₂ + 1`** whenever `HoefsmitCouplingSq q b` holds. -/
theorem bCoupling_sq {q b : K} (_hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (hb : HoefsmitCouplingSq q b) :
    b ^ 2 = d1 q * d2 q + 1 := by
  rw [hb]
  unfold d1 d2
  linear_combination (-q^4*(Ring.inverse (q ^ 2 + 1))^2 - q^2*(Ring.inverse (q ^ 2 + 1))^2 - (Ring.inverse (q ^ 2 + 1))^2
      + 1) * (Ring.mul_inverse_cancel _ _hq) + (q*(Ring.inverse q)*(q^2*(Ring.inverse (q ^ 2 + 1)) + (Ring.inverse (q ^ 2 + 1))
      + 1)) * (Ring.mul_inverse_cancel _ hq2)

/-- `det σ₁ = -1`. -/
theorem det_sigma1 {q : K} (hq : IsUnit q) : (sigma1 q).det = -1 := by
  simp [sigma1, Matrix.det_fin_two_of]
  linear_combination (1) * (Ring.mul_inverse_cancel _ hq)

/-- `det σ₂ = -1` under `HoefsmitCouplingSq q b`. -/
theorem det_sigma2 {q b : K} (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (hb : HoefsmitCouplingSq q b) :
    (sigma2 q b).det = -1 := by
  have hb2 : b * b = d1 q * d2 q + 1 := by
    rw [← sq]
    exact bCoupling_sq hq hq2 hb
  simp only [sigma2, Matrix.det_fin_two_of]
  rw [hb2]
  ring

/-- The scalar content of the trace identity: `q · d₂ - (Ring.inverse q) · d₁ = -1`. -/
theorem trace_entries_eq {q : K} (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    q * d2 q + -((Ring.inverse q) * d1 q) = -1 := by
  unfold d1 d2
  linear_combination (-1) * (Ring.mul_inverse_cancel _ hq) + (-q*(Ring.inverse q)) * (Ring.mul_inverse_cancel _ hq2)

/-- The explicit product `σ₁σ₂`. -/
theorem sigma1_mul_sigma2_eq (q b : K) :
    sigma1 q * sigma2 q b
      = !![q * d2 q, q * b; -(Ring.inverse q) * b, -(Ring.inverse q) * d1 q] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sigma1, sigma2, Matrix.mul_apply, Fin.sum_univ_two]

/-- **`trace (σ₁σ₂) = -1`, identically in `q` and independent of `b`.** -/
theorem trace_sigma1_mul_sigma2 {q : K} (b : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    (sigma1 q * sigma2 q b).trace = -1 := by
  rw [sigma1_mul_sigma2_eq, Matrix.trace_fin_two_of, neg_mul]
  exact trace_entries_eq hq hq2

/-- `det (σ₁σ₂) = 1`. -/
theorem det_sigma1_mul_sigma2 {q b : K} (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (hb : HoefsmitCouplingSq q b) :
    (sigma1 q * sigma2 q b).det = 1 := by
  rw [Matrix.det_mul, det_sigma1 hq, det_sigma2 hq hq2 hb]
  norm_num

/-- **Cyclotomic phase rigidity of `σ₁σ₂`.** Because `trace(σ₁σ₂) = -1`
identically in `q`, any unit `ζ` with `trace(σ₁σ₂) = ζ + ζ⁻¹` has `ζ + ζ⁻¹ = -1` (twice the
algebraic cosine) and satisfies the third cyclotomic polynomial `1 + ζ + ζ² = 0` (`ζ = ζ₃`). -/
theorem sigma1_mul_sigma2_forces_constant_phase {q b ζ : K}
    (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (hζ : IsUnit ζ)
    (hspec : (sigma1 q * sigma2 q b).trace = ζ + Ring.inverse ζ) :
    ζ + Ring.inverse ζ = -1 ∧ 1 + ζ + ζ ^ 2 = 0 := by
  rw [trace_sigma1_mul_sigma2 b hq hq2] at hspec
  refine ⟨hspec.symm, ?_⟩
  linear_combination -ζ * hspec - Ring.mul_inverse_cancel _ hζ

end QOU.QBeta.Seminormal
