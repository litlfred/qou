import QOU.Transcendental.MathlibExt.QAlien.StokesLog.IsUnitOfUp

/-!
# Stokes operators and their logarithms: `mul_stokes`

A step of `StokesLog`.

Archimedean step: T1 mul_stokes
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

attribute [local instance] ratAlgebra

namespace QModule

variable {A B C : QModule}

theorem mul_stokes {F : A.E →L[ℂ] A.E} (F' : A.E →L[ℂ] A.E) (hF : Up A.σ A.σ 1 (F - 1)) :
    F * stokes F F' = F' := by
  rw [stokes, ← mul_assoc, Ring.mul_inverse_cancel _ (isUnit_of_up hF), one_mul]

end QModule

end MathlibExt.QAlien
