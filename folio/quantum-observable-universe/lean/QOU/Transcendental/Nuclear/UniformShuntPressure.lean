import QOU.Transcendental.Nuclear.PressureRadiusGrowth
import QOU.Core.UniformShuntPressure

/-!
# A uniform shunt to ground shifts the pressure by a constant and moves nothing else: the archimedean step

The algebraic part of this module lives in `QOU.Core.UniformShuntPressure` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `shunt_quotient` (kept with it, because their statements or proofs are analytic or use it: `shuntEnergy`, `shuntRayleighSet`, `shuntRayleighSet_eq`, `lam0_shunt`, `shunt_quotient_sub`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 shunt_quotient

Archimedean step: T3 `shunt_quotient`. The remaining 3 statement(s) of this file are one per module in the `UniformShuntPressure/` chain; import `QOU.Transcendental.Nuclear.UniformShuntPressure.ShuntQuotientSub` for all of them.

-/

set_option linter.unusedSectionVars false

namespace QOU.Nuclear.UniformShuntPressure

open QOU.Nuclear.PressureRadiusGrowth

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Dirichlet energy plus a uniform shunt `c` to ground at every node. -/
def shuntEnergy (w : V → V → ℝ) (c : ℝ) (x : V → ℝ) : ℝ := energy w x + c * norm2 x

/-- Rayleigh quotients of the shunted network for amplitudes grounded off `S`. -/
def shuntRayleighSet (w : V → V → ℝ) (c : ℝ) (S : Finset V) : Set ℝ :=
  {r | ∃ x : V → ℝ, (∀ i, i ∉ S → x i = 0) ∧ x ≠ 0 ∧ r = shuntEnergy w c x / norm2 x}

theorem shunt_quotient (w : V → V → ℝ) (c : ℝ) {x : V → ℝ} (hx : x ≠ 0) :
    shuntEnergy w c x / norm2 x = energy w x / norm2 x + c := by
  have hN := (norm2_pos hx).ne'
  unfold shuntEnergy
  field_simp


end QOU.Nuclear.UniformShuntPressure
