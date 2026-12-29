import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound.FlatSub

/-!
# A bound for the winding number: `abs_flat_sub_le`

One step towards `windingNo_bound`; see `WindingBound.lean`.

Archimedean step: T2 abs_flat_sub_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

lemma abs_flat_sub_le (x y : ℝ) : |flat y - flat x| ≤ 4 * |y - x| := by
  rw [flat_sub]
  exact intervalIntegral.norm_integral_le_of_norm_le_const fun u _ => by
    rw [Real.norm_of_nonneg (flatDens_mem u).1]; exact (flatDens_mem u).2

end MathlibExt.KhesinClosed
