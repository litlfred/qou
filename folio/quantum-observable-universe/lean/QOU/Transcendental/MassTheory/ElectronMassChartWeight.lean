/-
# The mass formula's own rule fixes the electron's weight: `w_e = q ∂_q log τ_e → 3`

Thread "Derive the electron's categorical weight", second part (2026-11-27). Algebraic half:
`QOU.Observations.ElectronMassChartWeight`. Builds on #9692
(`QOU.Transcendental.MuonCarrierHeckeObstruction`) and #9718
(`QOU.Transcendental.MassTheory.ElectronCategoricalEnergy`). Audit:
`docs/audits/2026-11-27-electron-categorical-weight.md` §7.

**Which additive reading the mass formula uses.** #9718 shows that among functions of the trace
*value*, additivity forces `c·log`. The mass formula is not a value function: the muon's weight
`G = q ∂_q log P` (#9692) is a derivative. Derivatives of `log` are additive too
(`energyReading_mul`, Leibniz). So the additive local readings are `(q ∂_q)^k log Z`, and `k`
is fixed by the pole order:

* `hbar_pole_raise`: `q ∂_q ℏ_q⁻ⁿ = −n q⁻¹ ℏ_q^{−(n+1)}`. Each `q ∂_q` raises the pole at
  `q = 1` by exactly one.
* The quantum dilogarithm has `log P ~ −Li₂/ℏ_q` (pole order 1, #9692 §10.2). The mass
  formula's carrier is `Vol/ℏ_q²` (order 2). So `k = 1`: the weight is the energy reading.

**The electron, by the same rule.** `electron_energy_reading`: for `q > 0`,
`q·τ_e'(q)/τ_e(q) = w_e(q) = 3 + 4q²(q²−1)/((q⁴+1)(q²+1))`, and `w_e(1) = 3`. This replaces the
hand-placed weight `1` of the unit `m_e/ℏ_q²`. With CAL-1 the derived mass-chart unit is
`m_e/w_e(q)`.

**n–p cell in this chart.** `np_cell_energy_reading`: for `ε_n = q⁻²·ε_p` (the K-weights
`q^{∓1}` of `SpectatorEnergyMap`), the readings differ by exactly `−2`, for every differentiable
`ε_p`. So the cell is `2/w_e(q)` electron masses, `2/3` at `q = 1`.

Consequence, stated in the audit and not used here: at the current q₀ the derived chart gives
`m_μ/m_e = W_μ/w_e = 64.69`, which is #9692's "Vol/3". CAL-2 defines q₀ through the carrier
with the hand-placed weight, so adopting `w_e` would re-solve q₀. That is an owner decision.
No measured value enters.
-/
import QOU.Transcendental.MassTheory.ElectronMassChartWeight.HasDerivAtInvSqMul
import QOU.Observations.ElectronMassChartWeight
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!

This file is split into a chain under `ElectronMassChartWeight/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/

namespace QOU.Transcendental.MassTheory.ElectronMassChartWeight

open QOU.Observations.ElectronWeightAdditivity QOU.Observations.ElectronMassChartWeight

/-- **Leibniz: the energy reading is additive on products.** -/
theorem energyReading_mul (q f g f' g' : ℝ) (hf : f ≠ 0) (hg : g ≠ 0) :
    q * (f' * g + f * g') / (f * g) = q * f' / f + q * g' / g := by
  field_simp

/-- **n–p cell in the mass chart.** If `ε_n = q⁻²·ε_p` near `q`, the energy readings differ by
exactly `−2`, whatever `ε_p` is. -/
theorem np_cell_energy_reading (q e e' : ℝ) (hq : q ≠ 0) (he : e ≠ 0) :
    q * (-(2 * q⁻¹ ^ 3) * e + q⁻¹ ^ 2 * e') / (q⁻¹ ^ 2 * e) - q * e' / e = -2 := by
  field_simp
  ring
end QOU.Transcendental.MassTheory.ElectronMassChartWeight
