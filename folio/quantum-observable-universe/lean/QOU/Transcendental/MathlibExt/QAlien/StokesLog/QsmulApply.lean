import QOU.Transcendental.MathlibExt.QAlien.StokesLog.LogOpEq

/-!
# Stokes operators and their logarithms: `qsmul_apply`

A step of `StokesLog`.

Archimedean step: T1 qsmul_apply
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

attribute [local instance] ratAlgebra

namespace QModule

variable {A B C : QModule}

theorem qsmul_apply {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (r : ℚ) (X : E →L[ℂ] E)
    (x : E) : (r • X) x = (r : ℂ) • X x := rfl

end QModule

end MathlibExt.QAlien
