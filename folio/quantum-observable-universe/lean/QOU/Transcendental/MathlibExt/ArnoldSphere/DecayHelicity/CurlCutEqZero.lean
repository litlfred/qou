import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity.CompactCut
import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# `DecayHelicity`, step 12 of 17: `curl_cut_eq_zero`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 curl_cut_eq_zero
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

section Cut
variable {A : E3 → E3} {C c : ℝ}

lemma curl_cut_eq_zero (hA : ContDiff ℝ 2 A) {r : ℝ} {x : E3} (hx : 2 < ‖r • x‖) :
    curl (cut A r) x = 0 := by
  have h : r • x ∉ tsupport (bump : E3 → ℝ) := by
    rw [bump.tsupport_eq, mem_closedBall_zero_iff]; exact not_le.2 hx
  have h0 : grad (bump : E3 → ℝ) (r • x) = 0 := by
    funext i
    rw [grad, fderiv_of_notMem_tsupport (𝕜 := ℝ) h]; rfl
  rw [curl_cut hA, image_eq_zero_of_notMem_tsupport h, h0]
  simp

end Cut

end MathlibExt.ArnoldSphere
