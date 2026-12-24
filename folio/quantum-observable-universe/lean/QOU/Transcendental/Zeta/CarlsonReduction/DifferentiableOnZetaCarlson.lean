import QOU.Transcendental.Zeta.CarlsonReduction.DifferentiableAtZetaCarlson

/-!
# `CarlsonReduction`, step 5 of 11: `differentiableOn_zetaCarlson`

Split from `QOU.Transcendental.Zeta.CarlsonReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CarlsonReduction.lean`.

Archimedean step: T3 differentiableOn_zetaCarlson
-/

namespace QOU.Transcendental.Zeta.CarlsonReduction
open Complex Filter Topology

theorem differentiableOn_zetaCarlson : DifferentiableOn ℂ zetaCarlson {z | 0 < z.re} :=
  fun z hz => (differentiableAt_zetaCarlson (fun h => by
    have : (0 : ℝ) < z.re := hz
    rw [h] at this; norm_num at this)).differentiableWithinAt

end QOU.Transcendental.Zeta.CarlsonReduction
