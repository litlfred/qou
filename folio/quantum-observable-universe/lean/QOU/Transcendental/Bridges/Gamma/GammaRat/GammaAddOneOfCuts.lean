import QOU.Transcendental.Bridges.Gamma.GammaRat.AbsGammaSubStageLe
import QOU.Core.GammaStep
import QOU.Transcendental.Realisation.AgreeRealisation
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta

/-!
# `GammaRat`, step 3 of 3: `Gamma_add_one_of_cuts`

Split from `QOU.Transcendental.Bridges.Gamma.GammaRat` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 Gamma_add_one_of_cuts
-/


namespace QOU.Transcendental.Bridges.Gamma.GammaRat

open QOU.Core.GammaStep QOU.Core.ArchimedeanStep QOU.Core.Atlas
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.AgreeRealisation Filter Finset Nat


/-- **The functional equation, transported from cuts.** For rational `x = p/q > 0`,
`Γ(x+1) = x·Γ(x)`, obtained from the cut statement `gammaStep_add_one_agree` and the
two bridges (not from Mathlib's `Real.Gamma_add_one`). -/
theorem Gamma_add_one_of_cuts (x : ℚ) (p q : ℕ) (hx : 0 < x) (hq : 0 < q)
    (hqx : (q : ℚ) * x = p) : Real.Gamma ((x : ℝ) + 1) = x * Real.Gamma x := by
  have hqx' : (q : ℚ) * (x + 1) = ((p + q : ℕ) : ℚ) := by push_cast; rw [mul_add, hqx]; ring
  have hx1 : (0 : ℚ) < x + 1 := by linarith
  have hA := gammaStep_add_one_agree hx hq hqx hqx'
  have h1 := tendsto_of_agree (gammaStep (x + 1) (p + q) q hx1 hq hqx') hA.symm
  have h2 := (tendsto_realise (gammaStep x p q hx hq hqx)).const_mul (x : ℝ)
  have h3 : (fun n => (((x * (gammaStep x p q hx hq hqx).realStage n : ℚ)) : ℝ)) =
      fun n => (x : ℝ) * ((gammaStep x p q hx hq hqx).realStage n : ℝ) := by
    funext n; push_cast; rfl
  rw [h3] at h1
  have h4 := tendsto_nhds_unique h1 h2
  rw [gamma_eq_value x p q hx hq hqx]
  have h5 := gamma_eq_value (x + 1) (p + q) q hx1 hq hqx'
  push_cast at h5
  rw [h5, h4]


end QOU.Transcendental.Bridges.Gamma.GammaRat
