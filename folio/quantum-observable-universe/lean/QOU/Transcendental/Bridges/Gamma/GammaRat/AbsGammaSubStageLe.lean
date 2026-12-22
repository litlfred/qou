import QOU.Transcendental.Bridges.Gamma.GammaRat
import QOU.Core.GammaStep
import QOU.Transcendental.Realisation.AgreeRealisation
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta

/-!
# `GammaRat`, step 2 of 3: `abs_Gamma_sub_stage_le`

Split from `QOU.Transcendental.Bridges.Gamma.GammaRat` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_Gamma_sub_stage_le
-/


namespace QOU.Transcendental.Bridges.Gamma.GammaRat

open QOU.Core.GammaStep QOU.Core.ArchimedeanStep QOU.Core.Atlas
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.AgreeRealisation Filter Finset Nat


/-- **Explicit error on `(0, 1]`.** For rational `0 < x = p/q ≤ 1`,
`|Γ(x) − sᵢ| ≤ 1/(i+1)`, where `sᵢ` is the Gauss product at `n = (i+1)^q`. -/
theorem abs_Gamma_sub_stage_le (x : ℚ) (p q : ℕ) (hx : 0 < x) (hx1 : x ≤ 1) (hq : 0 < q)
    (hqx : (q : ℚ) * x = p) (i : ℕ) :
    |Real.Gamma x - ((gammaStep x p q hx hq hqx).realStage i : ℝ)| ≤ 1 / ((i : ℝ) + 1) := by
  set S := gammaStep x p q hx hq hqx
  have hlim : Tendsto (fun j => |(S.realStage j : ℝ) - S.realStage i|) atTop
      (nhds |Real.Gamma x - (S.realStage i : ℝ)|) := by
    rw [gamma_eq_value x p q hx hq hqx]
    exact ((tendsto_realise S).sub_const _).abs
  refine le_of_tendsto hlim (eventually_atTop.mpr ⟨i, fun j hj => ?_⟩)
  have := gammaStep_tail_unit hx hx1 hq hqx hj
  have : |((S.realStage j - S.realStage i : ℚ) : ℝ)| ≤ ((1 / ((i : ℚ) + 1) : ℚ) : ℝ) := by
    exact_mod_cast this
  push_cast at this
  exact this


end QOU.Transcendental.Bridges.Gamma.GammaRat
