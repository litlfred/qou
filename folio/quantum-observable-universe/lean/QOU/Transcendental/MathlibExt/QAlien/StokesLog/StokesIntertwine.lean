import QOU.Transcendental.MathlibExt.QAlien.StokesLog.StokesUp

/-!
# Stokes operators and their logarithms: `stokes_intertwine`

A step of `StokesLog`.

Archimedean step: T1 stokes_intertwine
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

attribute [local instance] ratAlgebra

namespace QModule

variable {A B C : QModule}

theorem stokes_intertwine {F F' : A.E →L[ℂ] A.E} {H H' : B.E →L[ℂ] B.E}
    (hF : Up A.σ A.σ 1 (F - 1)) (hH : Up B.σ B.σ 1 (H - 1)) {f f₀ : A.E →L[ℂ] B.E}
    (h : H.comp f₀ = f.comp F) (h' : H'.comp f₀ = f.comp F') :
    (stokes H H').comp f₀ = f₀.comp (stokes F F') := by
  have h1 : H.comp ((stokes H H').comp f₀) = H.comp (f₀.comp (stokes F F')) := by
    have h2 : H.comp (stokes H H') = H' := mul_stokes H' hH
    have h3 : F.comp (stokes F F') = F' := mul_stokes F' hF
    rw [← ContinuousLinearMap.comp_assoc, h2, h', ← ContinuousLinearMap.comp_assoc, h,
      ContinuousLinearMap.comp_assoc, h3]
  ext x
  have h4 : Ring.inverse H * H = 1 := Ring.inverse_mul_cancel H (isUnit_of_up hH)
  generalize (Ring.inverse H : B.E →L[ℂ] B.E) = I at h4
  have h2 := congrArg I (DFunLike.congr_fun h1 x)
  have h3 : ∀ y, I (H y) = y := fun y => DFunLike.congr_fun h4 y
  simpa only [ContinuousLinearMap.comp_apply, h3] using h2

end QModule

end MathlibExt.QAlien
