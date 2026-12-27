import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity.CurlCutEqZero
import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# `DecayHelicity`, step 13 of 17: `curl_cut_eq`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 curl_cut_eq
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

section Cut
variable {A : E3 → E3} {C c : ℝ}

lemma curl_cut_eq (hA : ContDiff ℝ 2 A) {r : ℝ} {x : E3} (hx : ‖r • x‖ < 1) :
    curl (cut A r) x = curl A x := by
  have hm : r • x ∈ Metric.ball (0 : E3) bump.rIn := by rwa [mem_ball_zero_iff]
  have h := bump.eventuallyEq_one_of_mem_ball hm
  have h0 : grad (bump : E3 → ℝ) (r • x) = 0 := by
    funext i
    rw [grad, h.fderiv_eq]
    simp
  rw [curl_cut hA, h0, h.self_of_nhds]
  simp

end Cut

end MathlibExt.ArnoldSphere
