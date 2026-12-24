import QOU.Transcendental.Zeta.CarlsonReduction.DifferentiableOnZetaCarlson

/-!
# `CarlsonReduction`, step 6 of 11: `continuousOn_zetaCarlson`

Split from `QOU.Transcendental.Zeta.CarlsonReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CarlsonReduction.lean`.

Archimedean step: T3 continuousOn_zetaCarlson
-/

namespace QOU.Transcendental.Zeta.CarlsonReduction
open Complex Filter Topology

theorem continuousOn_zetaCarlson : ContinuousOn zetaCarlson {z | 0 ≤ z.re} :=
  fun z hz => (differentiableAt_zetaCarlson (fun h => by
    have : (0 : ℝ) ≤ z.re := hz
    rw [h] at this; norm_num at this)).continuousAt.continuousWithinAt

end QOU.Transcendental.Zeta.CarlsonReduction
