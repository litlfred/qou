import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Algebra.Order.Field
import QOU.Core.BindingMassRung

/-!
# BindingMassRung: the archimedean step

The algebraic part of this module lives in `QOU.Core.BindingMassRung` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `bindingOverMass_tendsto_zero` (kept with it, because their statements or proofs are analytic or use it: `bindingOverMass_eq`, `massMultiplier_pole_residue`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 bindingOverMass_tendsto_zero
-/
namespace QOU.Mass.BindingMassRung

open Filter Topology

/-- **Binding/mass is exactly `(M/lw)·ℏ_q²`.** The ratio is a pure order-`ℏ_q²` quantity — the
rigorous form of "binding sits one ℏ_q² rung below mass." -/
theorem bindingOverMass_eq (M lw hbar : ℝ) (hlw : lw ≠ 0) :
    bindingOverMass M lw hbar = (M / lw) * hbar ^ 2 := by
  unfold bindingOverMass massMultiplier
  field_simp

/-- **The mass multiplier is an order-2 pole with residue `lw`:** weighting by `ℏ_q²` recovers
exactly the O(1) linking weight. Since `lw ≠ 0`, the pole is genuine (rest mass diverges as
`ℏ_q → 0`). -/
theorem massMultiplier_pole_residue (lw hbar : ℝ) (hb : hbar ≠ 0) :
    hbar ^ 2 * massMultiplier lw hbar = lw := by
  unfold massMultiplier
  field_simp

/-- **Binding/mass → 0 as `ℏ_q → 0`** (classical point): nuclear binding is a quantum correction
that vanishes classically, while rest mass (the pole above) diverges there. -/
theorem bindingOverMass_tendsto_zero (M lw : ℝ) (hlw : lw ≠ 0) :
    Tendsto (fun hbar => bindingOverMass M lw hbar) (𝓝 0) (𝓝 0) := by
  have h : (fun hbar => bindingOverMass M lw hbar) = fun hbar => (M / lw) * hbar ^ 2 := by
    funext hbar; exact bindingOverMass_eq M lw hbar hlw
  rw [h]
  have : Tendsto (fun hbar : ℝ => (M / lw) * hbar ^ 2) (𝓝 0) (𝓝 ((M / lw) * 0 ^ 2)) :=
    (tendsto_const_nhds.mul ((continuous_pow 2).tendsto 0))
  simpa using this

end QOU.Mass.BindingMassRung
