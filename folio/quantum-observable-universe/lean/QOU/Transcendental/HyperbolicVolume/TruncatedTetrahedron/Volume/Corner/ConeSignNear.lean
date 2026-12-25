import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Corner.ConeSignCoords

/-!
# The corners in coordinates: `coneSign_near`

A step of `Corner.lean`.

Archimedean step: T3 coneSign_near
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

variable {A B C D : ℝ × ℂ × ℝ} {a b c x₀ x₁ x₂ x₃ : ℝ} {p : H3}

/-- The nearer corner at `A`. -/
theorem coneSign_near (h : d4 A B C D ≠ 0) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hp : liftH p = x₀ • A + x₁ • B + x₂ • C + x₃ • D) :
    coneSign ![A, A + a • B, A + b • C, A + c • D] p =
      ((SignType.sign (d4 A B C D) : SignType) : ℝ) *
        if (0 ≤ x₁ ∧ 0 ≤ x₂ ∧ 0 ≤ x₃) ∧ a⁻¹ * x₁ + b⁻¹ * x₂ + c⁻¹ * x₃ ≤ x₀ then 1 else 0 := by
  have e : det4 ![A, A + a • B, A + b • C, A + c • D] = a * b * c * d4 A B C D := by
    simp only [det4, d4, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, Prod.fst_add,
      Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.add_re, Complex.add_im,
      Complex.smul_re, Complex.smul_im]
    ring
  have hpos : 0 < a * b * c := by positivity
  have hp' : liftH p = ∑ i, (![x₀ - (a⁻¹ * x₁ + b⁻¹ * x₂ + c⁻¹ * x₃), a⁻¹ * x₁, b⁻¹ * x₂,
      c⁻¹ * x₃] : Fin 4 → ℝ) i • (![A, A + a • B, A + b • C, A + c • D] : Fin 4 → ℝ × ℂ × ℝ) i := by
    rw [hp, Fin.sum_univ_four]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, smul_add, smul_smul]
    rw [show a⁻¹ * x₁ * a = x₁ by field_simp, show b⁻¹ * x₂ * b = x₂ by field_simp,
      show c⁻¹ * x₃ * c = x₃ by field_simp]
    module
  rw [coneSign_coords (by rw [e]; exact mul_ne_zero hpos.ne' h) hp', e, sign_mul, sign_pos hpos,
    one_mul]
  congr 1
  refine if_congr ?_ rfl rfl
  simp only [Fin.forall_fin_succ, Matrix.cons_val_zero, Matrix.cons_val_succ, IsEmpty.forall_iff,
    and_true, sub_nonneg, mul_nonneg_iff_of_pos_left (inv_pos.2 ha),
    mul_nonneg_iff_of_pos_left (inv_pos.2 hb), mul_nonneg_iff_of_pos_left (inv_pos.2 hc)]
  tauto

end QOU.HyperbolicVolume.TruncatedTetrahedron
