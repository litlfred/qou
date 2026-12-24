import QOU.Transcendental.Nuclear.FlavourCellUnitPole.CellTendstoZeroOfContinuous
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Tactic
import QOU.Core.FlavourCellUnitPole

/-!
# The `q = 1` value of the flavour cell is the pole of its energy unit, not a count

Thread "Close the n–p splitting and beta-decay gaps" (2026-12-04). Probe and preregistration:
`computations/probes/np_strong_unit/`. Behind the transcendental boundary because it uses
`Real.log` and a limit.

The one-body flavour cell is `δ = 2·U(q)·log q` (`NucleusFlavourTerm`: the exponent 2 is forced
and one β step costs exactly one `δ`, so the flip count is 1). Write any energy unit with a simple
pole at `q = 1` as `U(q) = m / ((q − 1)·g(q))`, with `g` continuous at 1 and `g 1 ≠ 0`.

* `log_div_sub_one_tendsto`: `log q / (q − 1) → 1` as `q → 1`.
* `cell_tendsto_two_div`: `2·U(q)·log q → 2m / g(1)`. So the "`q = 1` count" of the cell is
  `2 / g(1)`, a property of the unit.
* `cell_tendsto_E0`: the U-1 unit `E₀ = m/(q(q − 1))` (`g = q`) gives `2m`.
* `cell_tendsto_classUnit`: the U-1 class unit adopted 2026-12-04, `m/f` with
  `f = q²(q² − 1)/(q⁴ + 1) = (q − 1)·q²(q + 1)/(q⁴ + 1)` (`g(1) = 1`), gives `2m`.
* `cell_tendsto_closure`: the electron-closure unit `m/((q − 1)·q⁵(q + 1)/(q² + 1)²)`
  (`g(1) = 1/2`, a post-hoc Reading of the E₀ thread) gives `4m`.
* `cell_tendsto_zero_of_continuous`: a unit without a pole (continuous at 1) gives `0`.

No physical value enters. Which unit is the right one is open (U-1 is a Reading).

This file is split into a chain under `FlavourCellUnitPole/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
