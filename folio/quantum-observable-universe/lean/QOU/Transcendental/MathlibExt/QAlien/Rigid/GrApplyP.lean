import QOU.Transcendental.MathlibExt.QAlien.Defs
import QOU.Transcendental.MathlibExt.QDiffSummation.HasSumLaurent
import QOU.Transcendental.MathlibExt.QDiffSummation.LaurentCoeffScale
import QOU.Transcendental.MathlibExt.QDiffSummation.LaurentCoeffComp


/-!
# There is no strictly triangular intertwiner of the rescaled graded modules: `gr_apply_P`

A step of `Rigid`.

Archimedean step: T1 gr_apply_P
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

variable {A B : QModule}

/-- `A₀(c)` preserves the slopes. -/
theorem gr_apply_P (c : ℂ) (μ : ℤ) (x : A.E) : A.σ.P μ (A.gr c x) = A.gr c (A.σ.P μ x) := by
  simp only [gr, ContinuousLinearMap.mul_apply]
  rw [P_dg, ← A.G_comm, dg_P]

end QModule

end MathlibExt.QAlien
