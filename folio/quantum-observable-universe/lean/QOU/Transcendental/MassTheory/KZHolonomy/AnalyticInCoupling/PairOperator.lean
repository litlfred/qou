import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import Mathlib.Analysis.Normed.Operator.Prod

/-!
# The operator of a linear equation together with its variation

Archimedean step: T1 pairOp_continuousOn
-/

set_option autoImplicit false

open Set Filter Topology
namespace KZHolonomy

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The operator `(u, v) ↦ (L u, L v + L' u)`. -/
noncomputable def pairOp (L L' : E →L[ℝ] E) : (E × E) →L[ℝ] (E × E) :=
  (L.comp (ContinuousLinearMap.fst ℝ E E)).prod
    (L.comp (ContinuousLinearMap.snd ℝ E E) + L'.comp (ContinuousLinearMap.fst ℝ E E))

theorem pairOp_continuousOn {L L' : ℝ → E →L[ℝ] E} {s : Set ℝ} (hL : ContinuousOn L s)
    (hL' : ContinuousOn L' s) : ContinuousOn (fun t => pairOp (L t) (L' t)) s :=
  (ContinuousLinearMap.prodₗᵢ ℝ).continuous.comp_continuousOn
    ((hL.clm_comp continuousOn_const).prodMk
      ((hL.clm_comp continuousOn_const).add (hL'.clm_comp continuousOn_const)))

end KZHolonomy
