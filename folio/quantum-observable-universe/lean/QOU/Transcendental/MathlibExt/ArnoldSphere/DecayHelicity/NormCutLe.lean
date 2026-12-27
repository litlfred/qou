import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity.CurlCutEq
import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# `DecayHelicity`, step 14 of 17: `norm_cut_le`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_cut_le
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

section Cut
variable {A : E3 → E3} {C c : ℝ}

lemma norm_cut_le (r : ℝ) (x : E3) : ‖cut A r x‖ ≤ ‖A x‖ := by
  rw [cut, norm_smul, Real.norm_eq_abs, abs_of_nonneg bump.nonneg]
  exact mul_le_of_le_one_left (norm_nonneg _) bump.le_one

variable (hA : ContDiff ℝ 2 A) (hC : 0 ≤ C) (bA : ∀ x, ‖A x‖ ≤ C * h1 x)
  (bJ : ∀ x, ‖curl A x‖ ≤ C * h1 x ^ 2)

include hA hC bA bJ


end Cut

end MathlibExt.ArnoldSphere
