import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity.IntegrableMajorant
import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# `DecayHelicity`, step 7 of 17: `integrable_weight`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integrable_weight
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere


lemma integrable_weight : Integrable fun x => h1 x ^ 2 := by
  refine ⟨(continuous_h1.pow 2).aestronglyMeasurable, ?_⟩
  unfold HasFiniteIntegral
  refine lt_of_eq_of_lt (lintegral_congr fun x => ?_) lintegral_weight_lt
  exact Real.enorm_eq_ofReal (by positivity)


end MathlibExt.ArnoldSphere
