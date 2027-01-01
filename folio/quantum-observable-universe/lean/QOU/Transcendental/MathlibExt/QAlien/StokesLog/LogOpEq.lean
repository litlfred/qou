import QOU.Transcendental.MathlibExt.QAlien.StokesLog.PowFinrankEqZero

/-!
# Stokes operators and their logarithms: `logOp_eq`

A step of `StokesLog`.

Archimedean step: T1 logOp_eq
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

attribute [local instance] ratAlgebra

namespace QModule

variable {A B C : QModule}

/-- More terms of the series do not change the logarithm. -/
theorem logOp_eq {u : A.E →L[ℂ] A.E} (hu : Up A.σ A.σ 1 (u - 1)) {n : ℕ}
    (hn : Module.finrank ℂ A.E ≤ n) : A.logOp u = logU n u :=
  (logU_eq_of_le (pow_finrank_eq_zero hu) hn).symm

end QModule

end MathlibExt.QAlien
