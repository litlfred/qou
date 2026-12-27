import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity.ContDiffCut
import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# `DecayHelicity`, step 11 of 17: `compact_cut`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 compact_cut
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

section Cut
variable {A : E3 → E3} {C c : ℝ}

lemma compact_cut {r : ℝ} (hr : 0 < r) : HasCompactSupport (cut A r) := by
  have h : HasCompactSupport fun x : E3 => bump (r • x) :=
    bump.hasCompactSupport.comp_homeomorph (Homeomorph.smulOfNeZero r hr.ne')
  exact h.smul_right

end Cut

end MathlibExt.ArnoldSphere
