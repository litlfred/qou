import QOU.Transcendental.HyperbolicVolume.Inversion.NormToE3Sq

set_option autoImplicit false

/-!
# The inversion of H³: `inv3_eq`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Inversion`.

Archimedean step: T3 `inv3_eq`
-/

open MeasureTheory Set

namespace QOU.HyperbolicVolume

/-- The inversion in the unit sphere about `0`: the Poincaré extension of `w ↦ 1/w̄`. -/
noncomputable def inv3 (p : ℂ × ℝ) : ℂ × ℝ :=
  ((‖p.1‖ ^ 2 + p.2 ^ 2)⁻¹ • p.1, (‖p.1‖ ^ 2 + p.2 ^ 2)⁻¹ * p.2)

theorem inv3_eq (p : ℂ × ℝ) :
    inv3 p = toE3.symm (EuclideanGeometry.inversion 0 1 (toE3 p)) := by
  apply toE3.injective
  rw [ContinuousLinearEquiv.apply_symm_apply, EuclideanGeometry.inversion, dist_zero_right,
    div_pow, one_pow, norm_toE3_sq]
  simp only [vsub_eq_sub, sub_zero, vadd_eq_add, add_zero]
  ext i; fin_cases i <;>
    simp only [inv3, toE3_apply, Complex.real_smul, Complex.re_ofReal_mul, Complex.im_ofReal_mul] <;>
    simp

end QOU.HyperbolicVolume
