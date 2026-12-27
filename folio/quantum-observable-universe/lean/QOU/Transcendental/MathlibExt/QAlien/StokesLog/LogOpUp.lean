import QOU.Transcendental.MathlibExt.QAlien.StokesLog.LogOpOne

/-!
# Stokes operators and their logarithms: `logOp_up`

A step of `StokesLog`.

Archimedean step: T1 logOp_up
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

attribute [local instance] ratAlgebra

namespace QModule

variable {A B C : QModule}

theorem logOp_up {u : A.E →L[ℂ] A.E} (hu : Up A.σ A.σ 1 (u - 1)) : Up A.σ A.σ 1 (A.logOp u) :=
  Up.sum fun j _ => (((hu.pow (j + 1)).mono (by push_cast; linarith)).smul
    (((-1 : ℚ) ^ j / (j + 1) : ℚ) : ℂ) : _)

end QModule

end MathlibExt.QAlien
