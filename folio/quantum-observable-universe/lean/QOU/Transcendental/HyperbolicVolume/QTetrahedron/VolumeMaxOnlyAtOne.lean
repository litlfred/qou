import QOU.Transcendental.HyperbolicVolume.QTetrahedron.Shape
import QOU.Transcendental.HyperbolicVolume.MaxVolume.AbsBlochDEqIff

set_option autoImplicit false

/-!
# The q-tetrahedron has maximal volume only at `q = 1`: `blochD_qShape_lt_iff`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.QTetrahedron`.

Archimedean step: T3 `blochD_qShape_lt_iff`
-/

open Complex QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume.QTetrahedron

/-- For `q > 0` the volume of the q-tetrahedron is less than the volume of the regular ideal
tetrahedron exactly when `q ≠ 1`. -/
theorem blochD_qShape_lt_iff {q : ℝ} (hq : 0 < q) :
    |blochD (qShape q)| < blochD ωReg ↔ q ≠ 1 := by
  rw [lt_iff_le_and_ne, and_iff_right (abs_blochD_le _), not_iff_not, abs_blochD_eq_iff]
  constructor
  · have nω : normSq ωReg = 1 := by
      rw [normSq_eq_norm_sq, ωReg, norm_exp_ofReal_mul_I, one_pow]
    have nq : normSq (qShape q) = q⁻¹ := by
      have := (qShapePair hq).norm
      rw [mul_conj] at this
      exact Complex.ofReal_injective this
    rintro (h | h)
    · rw [h, nω] at nq; exact (inv_eq_one.mp nq.symm)
    · rw [h, normSq_conj, nω] at nq; exact (inv_eq_one.mp nq.symm)
  · rintro rfl
    left
    have h3 : (1 : ℝ) + 1 + 1⁻¹ = 3 := by norm_num
    apply Complex.ext
    · rw [ωReg, exp_ofReal_mul_I_re, Real.cos_pi_div_three]; norm_num [qShape]
    · rw [ωReg, exp_ofReal_mul_I_im, Real.sin_pi_div_three]
      simp only [qShape, h3]; norm_num

end QOU.HyperbolicVolume.QTetrahedron
