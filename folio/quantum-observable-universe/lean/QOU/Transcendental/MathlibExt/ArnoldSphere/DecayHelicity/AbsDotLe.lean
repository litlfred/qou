import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity.NrmSqLe
import QOU.Transcendental.MathlibExt.ArnoldSphere.DecayBounds
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# `DecayHelicity`, step 5 of 17: `abs_dot_le`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.DecayHelicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_dot_le
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere


lemma abs_dot_le (u v : E3) : |u ⬝ᵥ v| ≤ 3 * (‖u‖ * ‖v‖) := by
  rw [dotProduct]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  have : ∀ i ∈ Finset.univ, |u i * v i| ≤ ‖u‖ * ‖v‖ := fun i _ => by
    rw [abs_mul]
    exact mul_le_mul (norm_le_pi_norm u i) (norm_le_pi_norm v i) (abs_nonneg _) (norm_nonneg _)
  refine (Finset.sum_le_card_nsmul _ _ _ this).trans (by simp)

/-- The majorant of the cut-off densities. -/
noncomputable def majorant (p : E3 × E3) : ℝ :=
  AsymptoticLinking.ker (p.1 - p.2) * (h1 p.1 * h1 p.2 ^ 2 + h1 p.1 ^ 2 * h1 p.2)


end MathlibExt.ArnoldSphere
