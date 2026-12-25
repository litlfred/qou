import QOU.Transcendental.MathlibExt.ConeGrowth.NormIteratedFDerivWithinBilinearLe

/-!
# The growth of the cone operator, step 4 of 8: `norm_curryLeft_apply_le`

The overview is in `QOU.Transcendental.MathlibExt.ConeGrowth`.

Archimedean step: T3 `Poincare.norm_curryLeft_apply_le`
-/

namespace MathlibExt.Poincare

open MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

theorem norm_curryLeft_apply_le (f : E [⋀^Fin (n + 1)]→L[ℝ] F) (e : E) :
    ‖f.curryLeft e‖ ≤ ‖f‖ * ‖e‖ := by
  rw [← ContinuousAlternatingMap.norm_curryLeft f]
  exact f.curryLeft.le_opNorm e

end MathlibExt.Poincare
