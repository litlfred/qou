import QOU.Transcendental.MathlibExt.QAlien.StokesLog.MulStokes

/-!
# Stokes operators and their logarithms: `stokes_unique`

A step of `StokesLog`.

Archimedean step: T1 stokes_unique
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

attribute [local instance] ratAlgebra

namespace QModule

variable {A B C : QModule}

theorem stokes_unique {F F' u : A.E →L[ℂ] A.E} (hF : Up A.σ A.σ 1 (F - 1)) (h : F * u = F') :
    stokes F F' = u := by
  rw [stokes, ← h, ← mul_assoc, Ring.inverse_mul_cancel _ (isUnit_of_up hF), one_mul]

end QModule

end MathlibExt.QAlien
