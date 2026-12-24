import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Corner.ConeSignCoords
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Corner.ConeSignNear

/-!
# The corners in coordinates

The other steps are in the modules of `Corner/`, one theorem in each.

Archimedean step: T3 coneSign_far
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

variable {A B C D : ℝ × ℂ × ℝ} {a b c x₀ x₁ x₂ x₃ : ℝ} {p : H3}

/-- The farther corner at `A`. -/
theorem coneSign_far (h : d4 A B C D ≠ 0)
    (hp : liftH p = x₀ • A + x₁ • B + x₂ • C + x₃ • D) :
    coneSign ![A, B + a • A, C + b • A, D + c • A] p =
      ((SignType.sign (d4 A B C D) : SignType) : ℝ) *
        if (0 ≤ x₁ ∧ 0 ≤ x₂ ∧ 0 ≤ x₃) ∧ a * x₁ + b * x₂ + c * x₃ ≤ x₀ then 1 else 0 := by
  have e : det4 ![A, B + a • A, C + b • A, D + c • A] = d4 A B C D := by
    simp only [det4, d4, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, Prod.fst_add,
      Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.add_re, Complex.add_im,
      Complex.smul_re, Complex.smul_im]
    ring
  have hp' : liftH p = ∑ i, (![x₀ - (a * x₁ + b * x₂ + c * x₃), x₁, x₂, x₃] : Fin 4 → ℝ) i •
      (![A, B + a • A, C + b • A, D + c • A] : Fin 4 → ℝ × ℂ × ℝ) i := by
    rw [hp, Fin.sum_univ_four]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    module
  rw [coneSign_coords (by rw [e]; exact h) hp', e]
  congr 1
  refine if_congr ?_ rfl rfl
  simp only [Fin.forall_fin_succ, Matrix.cons_val_zero, Matrix.cons_val_succ, IsEmpty.forall_iff,
    and_true, sub_nonneg]
  tauto

end QOU.HyperbolicVolume.TruncatedTetrahedron
