import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity.ContDiffCurl
import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# `DecayHelicity`, step 4 of 17: `nrm_sq_le`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 nrm_sq_le
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere


lemma nrm_sq_le (x : E3) : nrm x ^ 2 ≤ 3 * ‖x‖ ^ 2 := by
  rw [nrm_sq, dotProduct, Fin.sum_univ_three]
  have h : ∀ i, x i * x i ≤ ‖x‖ ^ 2 := fun i => by
    have h1 := norm_le_pi_norm x i
    rw [Real.norm_eq_abs] at h1
    have := pow_le_pow_left₀ (abs_nonneg _) h1 2
    rwa [sq_abs, pow_two] at this
  linarith [h 0, h 1, h 2]


end MathlibExt.ArnoldSphere
