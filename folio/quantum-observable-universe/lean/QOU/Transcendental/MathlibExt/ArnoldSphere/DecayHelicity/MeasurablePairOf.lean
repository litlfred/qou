import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity.IntegrableWeight
import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# `DecayHelicity`, step 8 of 17: `measurable_pairOf`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 measurable_pairOf
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere


lemma measurable_pairOf {J : E3 → E3} (hJ : Continuous J) :
    Measurable fun p : E3 × E3 => gauss p.1 p.2 (J p.1) (J p.2) := by
  have h : Measurable fun p : E3 × E3 => (p, (J p.1, J p.2)) :=
    measurable_id.prodMk ((hJ.measurable.comp measurable_fst).prodMk
      (hJ.measurable.comp measurable_snd))
  have h2 := measurable_gauss.comp h
  exact h2


end MathlibExt.ArnoldSphere
