import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity.MeasurablePairOf
import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# `DecayHelicity`, step 9 of 17: `aesm_pairOf`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 aesm_pairOf
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere


lemma aesm_pairOf {J : E3 → E3} (hJ : Continuous J) :
    AEStronglyMeasurable (fun p : E3 × E3 => gauss p.1 p.2 (J p.1) (J p.2)) volume :=
  (measurable_pairOf hJ).aestronglyMeasurable

section Cut


variable {A : E3 → E3} {C c : ℝ}


end Cut

end MathlibExt.ArnoldSphere
