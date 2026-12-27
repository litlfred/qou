import QOU.Transcendental.MathlibExt.QAlien.StokesLog.QsmulApply

/-!
# Stokes operators and their logarithms: `logOp_one`

A step of `StokesLog`.

Archimedean step: T1 logOp_one
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

attribute [local instance] ratAlgebra

namespace QModule

variable {A B C : QModule}

theorem logOp_one : A.logOp 1 = 0 := logU_one _

end QModule

end MathlibExt.QAlien
