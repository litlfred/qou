import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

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
brane substitution `ℏ_q = (q−1)/q`.

Below the data is bundled as fields of `AcousticHorizonContext`; the
Mach-criterion equivalence and the brane Hawking-temperature identity are
**proved** from the definitions (not assumed via a decoy `impl_*`
implication). Synchronised with the chapter sibling
`fluid-dynamics/acoustic-horizon-conditions.lean` (bean `qou-klr1`).

## References
- [leitner2026] §Fluid dynamics / Acoustic horizon conditions,
  prop:acoustic-horizon-conditions

Base ring (§7c): the quantities live in any ordered commutative ring `K`, with every
denominator cleared (each one is positive); no statement
needs `ℝ` (the real realisation is behind the cut).
-/

namespace QOU.FluidDynamics

/-- Acoustic-horizon data on a surface `Σ`: flow speed `|v|`, sound speed
    `c_s`, Mach number `ℳ`, surface gravity `κ_H`, Hawking temperature
    `T_H`, the substrate `q`, the brane `ℏ_q`, and the load-bearing
    relations. -/
class AcousticHorizonContext (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] where
  /-- Flow speed `|v|` on `Σ`. -/
  vAbs : K
  /-- Local sound speed `c_s > 0`. -/
  cs : K
  cs_pos : 0 < cs
  /-- Mach number `ℳ = |v| / c_s`, stated as `ℳ · c_s = |v|`. -/
  mach : K
  mach_def : mach * cs = vAbs
  /-- Gradient `∇(ℳ²)` of the squared Mach number on `Σ`. -/
  gradMachSq : K
  /-- Effective energy density `T₀₀` (energy-condition quantity). -/
  T00 : K
  /-- Surface gravity `κ_H` and Hawking temperature `T_H`. -/
  kappaH : K
  TH : K
  /-- Substrate parameter `q > 1` and brane quantum of action `ℏ_q`. -/
  q : K
  q_gt_one : 1 < q
  hbar : K
  hbar_brane : hbar * q = q - 1
  /-- `π` as an opaque positive constant (no analysis import needed). -/
  piConst : K
  piConst_pos : 0 < piConst
  /-- **Horizon criterion.** On `Σ` the flow is transonic: `|v| = c_s`. -/
  transonic : vAbs = cs
  /-- **Non-degeneracy.** `∇(ℳ²) ≠ 0` on `Σ` (smooth hypersurface). -/
  nondegenerate : gradMachSq ≠ 0
  /-- **Energy condition.** The effective energy density is non-negative. -/
  energy_condition : 0 ≤ T00
  /-- **Hawking temperature.** `T_H = ℏ_q κ_H / (2π c_s)`, stated as
      `T_H · 2π c_s = ℏ_q κ_H`. -/
  hawking : TH * (2 * piConst * cs) = hbar * kappaH

/-- **Acoustic horizon criterion — equivalence** ([`prop:acoustic-horizon-conditions`]).

    A horizon forms *exactly* where the Mach number reaches unity:
    `|v| = c_s ⟺ ℳ = 1`. Both directions are proved from the definition
    `ℳ · c_s = |v|` and `c_s ≠ 0` (cancel `c_s`), so the Lean statement
    matches the md's `⟺` criterion (md item (1)) rather than one direction. -/
-- Ref: [leitner2026] prop:acoustic-horizon-conditions
theorem acoustic_horizon_criterion_iff {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [ctx : AcousticHorizonContext K] :
    ctx.vAbs = ctx.cs ↔ ctx.mach = 1 := by
  rw [← ctx.mach_def]
  constructor
  · intro h
    have h' : ctx.mach * ctx.cs = 1 * ctx.cs := by rw [one_mul]; exact h
    exact mul_right_cancel₀ (ne_of_gt ctx.cs_pos) h'
  · intro h
    rw [h, one_mul]

/-- **Acoustic horizon criterion** ([`prop:acoustic-horizon-conditions`]).

    On the horizon surface `Σ` the flow is transonic (`|v| = c_s`), so the
    Mach number reaches unity; proved from `acoustic_horizon_criterion_iff`
    and `ctx.transonic`. -/
-- Ref: [leitner2026] prop:acoustic-horizon-conditions
theorem acoustic_horizon_conditions {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [ctx : AcousticHorizonContext K] :
    ctx.mach = 1 :=
  (acoustic_horizon_criterion_iff).mp ctx.transonic

/-- **Non-degeneracy + energy condition** hold on the horizon surface.
    **Assumed, not derived here:** bundles `ctx.nondegenerate` and
    `ctx.energy_condition` from `[AcousticHorizonContext]`. -/
-- Ref: [leitner2026] prop:acoustic-horizon-conditions
theorem acoustic_horizon_regularity {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [ctx : AcousticHorizonContext K] :
    ctx.gradMachSq ≠ 0 ∧ 0 ≤ ctx.T00 := by
  exact ⟨ctx.nondegenerate, ctx.energy_condition⟩

/-- **Brane Hawking temperature.** Substituting `ℏ_q = (q−1)/q` into
    `T_H = ℏ_q κ_H / (2π c_s)` gives `T_H = (q−1)/(2π q) · κ_H / c_s`, stated with
    the positive denominator cleared: `T_H · 2π q c_s = (q−1) κ_H`. -/
-- Ref: [leitner2026] prop:acoustic-horizon-conditions
theorem acoustic_horizon_hawking_temperature {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [ctx : AcousticHorizonContext K] :
    ctx.TH * (2 * ctx.piConst * ctx.q * ctx.cs) = (ctx.q - 1) * ctx.kappaH := by
  linear_combination ctx.q * ctx.hawking + ctx.kappaH * ctx.hbar_brane

end QOU.FluidDynamics
