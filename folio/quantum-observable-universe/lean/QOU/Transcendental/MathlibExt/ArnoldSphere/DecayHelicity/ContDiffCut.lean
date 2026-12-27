import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity.AesmPairOf
import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# `DecayHelicity`, step 10 of 17: `contDiff_cut`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 contDiff_cut
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

section Cut
variable {A : E3 → E3} {C c : ℝ}

lemma contDiff_cut (hA : ContDiff ℝ 2 A) (r : ℝ) : ContDiff ℝ 2 (cut A r) :=
  (bump.contDiff.comp (contDiff_const.smul contDiff_id)).smul hA

end Cut

end MathlibExt.ArnoldSphere
