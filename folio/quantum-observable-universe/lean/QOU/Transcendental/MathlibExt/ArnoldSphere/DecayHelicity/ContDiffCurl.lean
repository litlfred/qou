import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity.DivCurl
import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# `DecayHelicity`, step 3 of 17: `contDiff_curl`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 contDiff_curl
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere


/-- `curl` of a `C²` field is of class `C¹`. -/
lemma contDiff_curl {B : E3 → E3} (hB : ContDiff ℝ 2 B) : ContDiff ℝ 1 (curl B) := by
  have hBd : Differentiable ℝ B := hB.differentiable (by norm_num)
  have hD : ContDiff ℝ 1 (fderiv ℝ B) := hB.fderiv_right (by norm_num)
  have hk : ∀ i k : Fin 3, ContDiff ℝ 1 fun z => fderiv ℝ B z (e i) k := fun i k =>
    contDiff_pi.1 (hD.clm_apply contDiff_const) k
  rw [show curl B = _ from funext fun z => curl_eq_classical (hBd z)]
  refine contDiff_pi.2 fun k => ?_
  fin_cases k
  · exact (hk 1 2).sub (hk 2 1)
  · exact (hk 2 0).sub (hk 0 2)
  · exact (hk 0 1).sub (hk 1 0)


end MathlibExt.ArnoldSphere
