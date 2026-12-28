import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.BraidsAndKnots.WignerSU4FromSpinIsospin

/-!
# Transcendental companion for `QOU.BraidsAndKnots.WignerSU4FromSpinIsospin`

Specialises the field-generic `WignerSU4FromSpinIsospin` carrier to `ℝ` with
`logInvW A := Real.log (1 / W A)` behind `QOU/Transcendental/` (bean `qou-dk7p`).

Archimedean step: T3 `wignerSU4_occupancy_via_plancherel_real`. The remaining 2 statement(s) of this file are one per module in the `WignerSU4FromSpinIsospinReal/` chain; import `QOU.Transcendental.BraidsAndKnots.WignerSU4FromSpinIsospinReal.WignerSU4FromSpinIsospinRealSatisfiable` for all of them.

-/

namespace QOU.BraidsAndKnots

/-- Archimedean `ℝ` specialisation of `WignerSU4FromSpinIsospin` with
`logInvW A = Real.log (1 / W A)`. -/
abbrev WignerSU4FromSpinIsospinReal
    (E_0 : ℝ) (W E_gate B_AME c : ℕ → ℝ) : Prop :=
  WignerSU4FromSpinIsospin E_0 (fun A => Real.log (1 / W A)) E_gate B_AME c

theorem wignerSU4_occupancy_via_plancherel_real
    (E_0 : ℝ) (W E_gate B_AME c : ℕ → ℝ)
    [h : WignerSU4FromSpinIsospinReal E_0 W E_gate B_AME c] (A : ℕ) :
    c A = B_AME A / (E_0 * Real.log (1 / W A)) :=
  @wignerSU4_occupancy_via_plancherel ℝ _ E_0 (fun A => Real.log (1 / W A)) E_gate B_AME c h A


end QOU.BraidsAndKnots
