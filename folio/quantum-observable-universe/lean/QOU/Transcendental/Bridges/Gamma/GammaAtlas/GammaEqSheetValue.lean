import QOU.Transcendental.Bridges.Gamma.GammaAtlas.GammaAddNat
import QOU.Core.GammaAtlas
import QOU.Transcendental.Bridges.Gamma.GammaRat

/-!
# `GammaAtlas`, step 3 of 3: `gamma_eq_sheet_value`

Split from `QOU.Transcendental.Bridges.Gamma.GammaAtlas` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gamma_eq_sheet_value
-/


namespace QOU.Transcendental.Bridges.Gamma.GammaAtlas

open QOU.Core.GammaAtlas QOU.Core.GammaStep QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation Filter Finset


/-- **Bridge.** On every sheet of the Γ atlas, `Real.Gamma x` is the value of the
sheet's cut. -/
theorem gamma_eq_sheet_value (x : ℚ) (j : ℕ) (h : QOU.Core.GammaAtlas.dom j x) :
    Real.Gamma x = value (sheetStep x j h.1 h.2) := by
  rw [sheetStep, value_scaleStep, ← QOU.Transcendental.Bridges.Gamma.GammaRat.gamma_eq_value]
  have hc : ∀ i < j, (x : ℝ) + i ≠ 0 := by
    intro i hi h0
    apply h.2
    rw [c]
    exact prod_eq_zero (mem_range.mpr hi) (by exact_mod_cast h0)
  have hc' : (c j x : ℝ) ≠ 0 := by exact_mod_cast h.2
  push_cast
  rw [Gamma_add_nat (x : ℝ) j hc, c]
  push_cast
  rw [mul_div_cancel_left₀ _ (by simpa [c] using hc')]


end QOU.Transcendental.Bridges.Gamma.GammaAtlas
