import QOU.Core.GammaAtlas
import QOU.Transcendental.Bridges.Gamma.GammaRat
import QOU.Transcendental.Bridges.Gamma.GammaRat.GammaAddOneOfCuts

/-!
# QOU.Transcendental.Bridges.Gamma.GammaAtlas — `Real.Gamma` names every sheet of the Γ atlas

Owner, 2026-12-04 (Carl, tnz1 thread, "Γ atlas with poles"; "Go" 22:59Z). This is the naming
bridge for `QOU.Core.GammaAtlas`. For every rational `x` off the poles
`0, −1, −2, …`, and every sheet `j` containing `x`, Mathlib's `Real.Gamma x` is the
value of the sheet's cut, `Γ(x + j)/(x(x+1)⋯(x+j−1))` (`gamma_eq_sheet_value`). So
the atlas, which is built and glued entirely on cuts, names `Real.Gamma` on all of
`ℚ ∖ {0, −1, −2, …}`. Only another bridge or the root imports this file.

Archimedean step: T2 gamma_eq_sheet_value

No `sorry`, no axiom, no empirical input.

Archimedean step: T3 `value_scaleStep`. The remaining 2 statement(s) of this file are one per module in the `GammaAtlas/` chain; import `QOU.Transcendental.Bridges.Gamma.GammaAtlas.GammaEqSheetValue` for all of them.

-/

namespace QOU.Transcendental.Bridges.Gamma.GammaAtlas

open QOU.Core.GammaAtlas QOU.Core.GammaStep QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation Filter Finset

/-- The value of a scaled step is the scaled value. -/
theorem value_scaleStep {R : Type*} [CommRing R] (S : AdelicStep R ℚ) (c : ℚ) (hc : c ≠ 0) :
    value (scaleStep S c hc) = value S / c := by
  have h1 := tendsto_realise (scaleStep S c hc)
  have h2 := (tendsto_realise S).div_const (c : ℝ)
  have : (fun n => ((scaleStep S c hc).realStage n : ℝ)) = fun n => (S.realStage n : ℝ) / c := by
    funext n; rw [scaleStep_realStage]; push_cast; rfl
  rw [this] at h1
  exact tendsto_nhds_unique h1 h2


end QOU.Transcendental.Bridges.Gamma.GammaAtlas
