import Mathlib.MeasureTheory.Integral.CircleIntegral
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import QOU.Transcendental.FormalGroups.GmPeriod
import QOU.Transcendental.FormalGroups.GmPeriod.InvEightPiEq
import QOU.GaussManin.TateCurveCusp
import QOU.Core.LegendreNodalFibre
import QOU.Core.PeriodPhaseAlgebra

/-!
# `PhiKohnoNormalisation`, step 1 of 3: `hasDerivAt_legendreXC`

Split from `QOU.Transcendental.MassTheory.PhiKohnoNormalisation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiKohnoNormalisation.lean`.

Archimedean step: T1 hasDerivAt_legendreXC
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace PhiKohnoNormalisation
section Analysis
open Complex Real
open QOU.Transcendental.FormalGroups.GmPeriod

/-- **`x′` is the derivative of `x`** (away from the pole `t = 1`). -/
theorem hasDerivAt_legendreXC (t : ℂ) (ht : t ≠ 1) :
    HasDerivAt legendreXC (legendreXDerivC t) t := by
  have h1 : (1 - t) ≠ 0 := sub_ne_zero.mpr (Ne.symm ht)
  have hN : HasDerivAt (fun s : ℂ => -4 * s) (-4 * 1) t := (hasDerivAt_id t).const_mul (-4)
  have hD : HasDerivAt (fun s : ℂ => (1 - s) ^ 2) (2 * (1 - t) ^ 1 * (0 - 1)) t :=
    ((hasDerivAt_const t (1 : ℂ)).sub (hasDerivAt_id t)).pow 2 |>.congr_deriv (by simp)
  have hq := hN.div hD (pow_ne_zero 2 h1)
  unfold legendreXC legendreXDerivC
  convert hq using 1
  field_simp
  ring

end Analysis
end PhiKohnoNormalisation
end QOU.Archimedean
