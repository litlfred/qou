import QOU.Transcendental.MathlibExt.KhesinClosed.DiscCrossings.IsVarCrossing

/-!
# A step towards the next modules: `continuousOn_disc_circleMap`

One step towards `windingNo_eq_crossings`; see `DiscCrossings.lean`.

Archimedean step: T2 continuousOn_disc_circleMap
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [TopologicalSpace M] [T2Space M]
variable {k : OpenPartialHomeomorph M E3} (hk : k.target = univ) {a : ℝ} {η : ℝ → E3}
  (hη : ClosedCurve a η) {G : ℂ → M} (hG : ContinuousOn G (Metric.closedBall 0 1))
  (hC : ContDiffOn ℝ 1 (fun z => k (G z)) (Metric.ball 0 1 ∩ G ⁻¹' k.source))
  {X : Finset (ℂ × ℝ)} (hX : CrossesAt k G a η X)
include hk hη hG hC hX

omit hC in
lemma continuousOn_disc_circleMap : ContinuousOn (fun w => circleMap k a η (G w))
    (Metric.closedBall 0 1 \ ((X.image Prod.fst : Finset ℂ) : Set ℂ)) := by
  refine (continuousOn_circleMap_single hk hη).comp (hG.mono diff_subset) fun w hw t ht h => ?_
  exact hw.2 (Finset.mem_coe.2 (Finset.mem_image.2 ⟨(w, t), (hX.mem w hw.1 t ht).1 h, rfl⟩))

end MathlibExt.KhesinClosed
