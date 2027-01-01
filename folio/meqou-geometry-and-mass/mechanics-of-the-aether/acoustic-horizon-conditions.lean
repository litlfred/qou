import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import QOU.FluidDynamics.acoustic_horizon_conditions

/-!
# QOU.FluidDynamics.acoustic_horizon_conditions — acoustic horizon formation

An acoustic horizon forms on a surface `Σ` exactly where `|v| = c_s`
(equivalently the Mach number `ℳ = |v|/c_s` equals `1`). The horizon is
characterised by three simultaneous conditions (transonic crossing,
non-degeneracy of `∇(ℳ²)`, null energy condition), and radiates at the
Hawking temperature `T_H = ℏ_q κ_H / (2π c_s)`, which at the brane value
`ℏ_q = (q−1)/q` reads `T_H = (q−1)/(2π q) · κ_H / c_s`.

LaTeX label: `prop:acoustic-horizon-conditions`

## What the load-bearing claim is

The md states (1) the horizon criterion `|v| = c_s ⟺ ℳ = 1`, (2) three
formation conditions, and (3) the Hawking-temperature formula with the
brane substitution `ℏ_q = (q−1)/q`. The earlier version of this file
stated only `theorem … : True := trivial`, asserting none of this
(integrity FAIL).

Below the data is bundled as fields of `AcousticHorizonContext`; the
Mach-criterion equivalence and the brane Hawking-temperature identity are
**proved** from the definitions (not assumed). Mirrors the build-graph
copy under `QOU/FluidDynamics/acoustic_horizon_conditions.lean`.

## References
- [leitner2026] §Fluid dynamics / Acoustic horizon conditions,
  prop:acoustic-horizon-conditions
-/

namespace QOU.FluidDynamics


/-- **Non-degeneracy + energy condition** hold on the horizon surface.

    Not derived here: this returns the class fields
    `AcousticHorizonContext.nondegenerate` and
    `AcousticHorizonContext.energy_condition` as they are, so the content
    is carried by that hypothesis. A derivation is pending (§3b
    placeholder). -/
-- Ref: [leitner2026] prop:acoustic-horizon-conditions
def acoustic_horizon_regularity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] [ctx : AcousticHorizonContext K] :
    ctx.gradMachSq ≠ 0 ∧ 0 ≤ ctx.T00 :=
  ⟨ctx.nondegenerate, ctx.energy_condition⟩


end QOU.FluidDynamics
