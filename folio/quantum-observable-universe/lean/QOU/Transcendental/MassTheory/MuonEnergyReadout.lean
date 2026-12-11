/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Inv

/-!
# QOU.Transcendental.MassTheory.MuonEnergyReadout — the archimedean step of the energy readout

Archimedean step: T3 energyReadout_eq   calculus step: `Q − ħQ' = −ħ²(Q/ħ)'`

The algebraic readout `Q − ħ·Q'` on polynomials, with the formal derivative, is
`QOU.MassTheory.MuonQuantumVolume.energyReadoutPoly`; its exact cancellation of the linear term
is proved there over any commutative ring. This module holds only the one archimedean
statement: for a real function `Q` differentiable at `ħ ≠ 0`, the readout is
`−ħ²·∂_ħ(Q/ħ)`. No measured value appears.
-/

namespace QOU.Transcendental.MassTheory.MuonEnergyReadout

/-- The energy readout `Q(ħ) − ħ·Q'(ħ)` of a real function. -/
noncomputable def energyReadout (Q : ℝ → ℝ) (h : ℝ) : ℝ := Q h - h * deriv Q h

/-- `Q − ħ·Q' = −ħ²·(Q/ħ)'` at `ħ ≠ 0`, for `Q` differentiable at `ħ`. -/
theorem energyReadout_eq {Q : ℝ → ℝ} {h : ℝ} (hQ : DifferentiableAt ℝ Q h) (hh : h ≠ 0) :
    energyReadout Q h = -h ^ 2 * deriv (fun t => Q t / t) h := by
  have hd : HasDerivAt (fun t => Q t / t) ((deriv Q h * h - Q h * 1) / h ^ 2) h :=
    HasDerivAt.div hQ.hasDerivAt (hasDerivAt_id' h) hh
  rw [HasDerivAt.deriv hd, energyReadout, neg_mul, mul_div_cancel₀ _ (pow_ne_zero 2 hh)]
  ring

end QOU.Transcendental.MassTheory.MuonEnergyReadout
