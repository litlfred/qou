import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound.AbsFlatSubLe

/-!
# A bound for the winding number: `flat_eq`

One step towards `windingNo_bound`; see `WindingBound.lean`.

Archimedean step: T2 flat_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

lemma flat_eq {x y : ℝ} (h : ∀ u ∈ uIcc x y, 0 ≤ Real.cos u) : flat y = flat x := by
  rw [← sub_eq_zero, flat_sub]
  refine intervalIntegral.integral_zero_ae (Eventually.of_forall fun u hu => ?_)
  exact flatDens_eq_zero (h u (uIoc_subset_uIcc hu))

end MathlibExt.KhesinClosed
