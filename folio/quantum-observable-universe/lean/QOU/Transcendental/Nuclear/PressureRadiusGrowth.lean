import Mathlib.Tactic
import QOU.Core.PressureRadiusGrowth

/-!
# Growth of the quantum-pressure radius with the number of sites: the archimedean step

The algebraic part of this module lives in `QOU.Core.PressureRadiusGrowth` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `energy_nonneg` (kept with it, because their statements or proofs are analytic or use it: `energy`, `rayleighSet`, `lam0`, `bddBelow_rayleighSet`, `rayleighSet_mono`, `energy_ind`, `mem_rayleighSet_ind`, `lam0_anti`, `lam0_le_boundary`, `card_div_boundary_le_inv_lam0`, `PressureCellRadius`, `radius_mono`, …). Every declaration whose statement and proof are algebraic lives in Core.

This file is split into a chain under `PressureRadiusGrowth/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

set_option linter.unusedSectionVars false

namespace QOU.Nuclear.PressureRadiusGrowth

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]

/-! `energy`, `rayleighSet` and their finite-sum facts (`energy_nonneg`, `bddBelow_rayleighSet`,
`rayleighSet_mono`, `energy_ind`, `mem_rayleighSet_ind`) are in `QOU.Core.PressureRadiusGrowth`;
only the infimum `lam0` is here. -/

/-- Lowest grounded mode `λ₀(S)` (the constant quantum pressure of the ground amplitude). -/
noncomputable def lam0 (w : V → V → ℝ) (S : Finset V) : ℝ := sInf (rayleighSet w S)

/-- **Conjecture (no instance).** The absolute Coulomb radius of the site set is one bond length
times the pressure radius, and one bond is the cell of two divisor steps, `ℓ = q²·λ̄_π`. -/
class PressureCellRadius (V : Type*) [Fintype V] [DecidableEq V] where
  w : V → V → ℝ
  w_nonneg : ∀ i j, 0 ≤ w i j
  q : ℝ
  lpi : ℝ
  lpi_pos : 0 < lpi
  radius : Finset V → ℝ
  radius_eq : ∀ S, radius S = q ^ 2 * lpi / Real.sqrt (lam0 w S)
end QOU.Nuclear.PressureRadiusGrowth
