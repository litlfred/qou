import QOU.Transcendental.MathlibExt.QAlien.Rescale.GrConj

/-!
# The summation and the rescaled holomorphic gauge transformation: `mat_conj`

A step of `Rescale`.

Archimedean step: T1 mat_conj
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

variable (A : QModule)

variable {A}

/-- The rescaled matrix is `A₀(c) + W(z)`. -/
theorem mat_conj {q : ℂ} {Θ : ℂ → ℂ} (h : IsTheta q Θ) {c z : ℂ} (hc : c ≠ 0) (hz : z ≠ 0)
    (ho : OffSpiral q c z) :
    A.σ.w (z / c * Θ (z / c))⁻¹ * A.mat z * A.σ.w (Θ (z / c)) = A.gr c + A.W Θ c z := by
  have hw : A.σ.w (z / c * Θ (z / c))⁻¹ = A.σ.w (z / c)⁻¹ * A.σ.w (Θ (z / c))⁻¹ := by
    rw [dg_mul, w]; simp only [mul_inv, mul_zpow]
  rw [mat, mul_add, add_mul, gr_conj h hc hz ho, W,
    ((A.U_up z).mono (by norm_num)).low_eq ((h.ne_iff hc hz).2 ho), hw]
  simp only [← ContinuousLinearMap.mul_def, mul_assoc]

end QModule

end MathlibExt.QAlien
