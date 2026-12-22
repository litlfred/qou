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

/-- `Γ(x + j) = c_j(x) Γ(x)` away from the poles. -/
theorem Gamma_add_nat (x : ℝ) (j : ℕ) (hc : ∀ i < j, x + i ≠ 0) :
    Real.Gamma (x + j) = (∏ i ∈ range j, (x + i)) * Real.Gamma x := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [prod_range_succ, Nat.cast_succ, ← add_assoc,
      Real.Gamma_add_one (hc j (Nat.lt_succ_self j)), ih fun i hi => hc i (by omega)]
    ring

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
