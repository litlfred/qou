import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import QOU.Core.LevelWeightSignAlgebra

/-!
# Sign of the jet-level pole, as `q → 1⁺` (transcendental side)

By `QOU.MassTheory.LevelWeightEnergy.energy_hbar_zpow_mul`, a level factor `ℏ_q^j` adds
`−j/(q − 1)` to the energy reading. This file states, over `ℝ` and for `q > 1`, which signs of `j`
keep that term bounded below near the classical point `q = 1`.

* `levelPole_unbounded_below`: for `j > 0` the term is unbounded below on `(1, 2)`.
* `levelPole_nonneg`: for `j ≤ 0` it is `≥ 0` on `q > 1`.

So **if** one requires the energy reading to be bounded below as `q → 1⁺`, the level exponent must
satisfy `j ≤ 0`: the weight is `ℏ_q^(−|j|)`, i.e. heavier with level. That requirement is a
hypothesis, not an axiom of the framework; no measured value enters.
-/

namespace QOU.Transcendental.MassTheory.LevelWeightSign

/-! `levelPole_unbounded_below` is in `QOU.Core.LevelWeightSignAlgebra` (strangler ratchet
`transcendental-per-theorem`). -/

end QOU.Transcendental.MassTheory.LevelWeightSign
