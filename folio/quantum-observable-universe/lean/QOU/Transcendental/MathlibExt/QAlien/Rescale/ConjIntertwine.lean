import QOU.Transcendental.MathlibExt.QAlien.Rescale.MatConj

/-!
# The summation and the rescaled holomorphic gauge transformation: `conj_intertwine`

A step of `Rescale`.

Archimedean step: T1 conj_intertwine
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

variable (A : QModule)

variable {A}

/-- Conjugation turns an intertwiner into an intertwiner of the rescaled equations. -/
theorem conj_intertwine {B : QModule} {q : ℂ} {Θ : ℂ → ℂ} (h : IsTheta q Θ) {c z : ℂ}
    (hc : c ≠ 0) (hz : z ≠ 0) (ho : OffSpiral q c z) {a : A.E →L[ℂ] A.E} {b : B.E →L[ℂ] B.E}
    {f g : A.E →L[ℂ] B.E} (hf : g.comp a = b.comp f) :
    ((B.σ.w (Θ (q * z / c))⁻¹).comp (g.comp (A.σ.w (Θ (q * z / c))))).comp
        (A.σ.w (z / c * Θ (z / c))⁻¹ * a * A.σ.w (Θ (z / c))) =
      (B.σ.w (z / c * Θ (z / c))⁻¹ * b * B.σ.w (Θ (z / c))).comp
        ((B.σ.w (Θ (z / c))⁻¹).comp (f.comp (A.σ.w (Θ (z / c))))) := by
  have ht := (h.ne_iff hc hz).2 ho
  have hs : z / c * Θ (z / c) ≠ 0 := mul_ne_zero (div_ne_zero hz hc) ht
  rw [mul_div_assoc, h.shift _ (div_ne_zero hz hc)]
  ext x
  simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.mul_apply,
    dg_dg _ (zpow_mul_inv_zpow hs), dg_dg _ (zpow_mul_inv_zpow ht)]
  exact congrArg _ (DFunLike.congr_fun hf _)

end QModule

end MathlibExt.QAlien
