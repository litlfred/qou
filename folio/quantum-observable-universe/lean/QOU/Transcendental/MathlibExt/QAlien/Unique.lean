import QOU.Transcendental.MathlibExt.QAlien.Unique.IsRescaledUnique

/-!
# Uniqueness of strictly triangular solutions

Archimedean step: T1 IsSummation.unique
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

variable {A B : QModule}

/-- The summation in a nonresonant direction is unique off the spiral. -/
theorem IsSummation.unique {q : ℂ} {Θ : ℂ → ℂ} (h : IsTheta q Θ) {c : ℂ} (hc : c ≠ 0)
    (hr : NonResonant q c A A) {F F' : ℂ → A.E →L[ℂ] A.E} (hF : A.IsSummation q c F)
    (hF' : A.IsSummation q c F') {z : ℂ} (hz : z ≠ 0) (ho : OffSpiral q c z) : F z = F' z := by
  obtain ⟨X, hX, hXe⟩ := hF.rescaled h hc
  obtain ⟨X', hX', hXe'⟩ := hF'.rescaled h hc
  have ht := (h.ne_iff hc hz).2 ho
  have h1 := (hXe z hz ho).symm.trans ((hX.unique h.q_ne hc hr hX' hz).trans (hXe' z hz ho))
  ext x
  have h2 := congrArg (A.σ.w (Θ (z / c))) (DFunLike.congr_fun h1 (A.σ.w (Θ (z / c))⁻¹ x))
  simpa only [ContinuousLinearMap.comp_apply, dg_dg _ (zpow_mul_inv_zpow ht)] using h2

end QModule

end MathlibExt.QAlien
