import QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal.WorldlineLagrangianHasDerivAtMomentum
import QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal.WorldlineMassShellIdentity
import QOU.Core.CategoricalHamiltonianLegendre
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-!
# `CategoricalHamiltonianLegendreReal`, step 7 of 9: `braidRestEnergy_eq_holonomyMass_div_sq_of_boost_equiv`

Split from `QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 braidRestEnergy_eq_holonomyMass_div_sq_of_boost_equiv
-/

set_option autoImplicit false
namespace QOU.Core.CategoricalHamiltonianLegendre

/-- Rest-frame worldline Legendre energy of a braid class `β` carrying kinematic inertia `inertialMass β`. -/
noncomputable def braidRestEnergy {BraidClass : Type*}
    (inertialMass : BraidClass → ℝ) (q : ℝ) (β : BraidClass) : ℝ :=
  worldlineEnergy (inertialMass β) q 0

/-- **Conditional Braid Rest-Energy Theorem (`prop:mass-energy`, `§3b-cond`):**
Combining the unconditional worldline Legendre rest theorem (`worldlineEnergy_rest`) with
`[BraidBoostInertialEquivalence]` yields `𝔈(β) = 𝔪(β) · c_q² = 𝔪(β) / (q - 1)²`. -/
theorem braidRestEnergy_eq_holonomyMass_div_sq_of_boost_equiv
    {BraidClass : Type*} {inertialMass holonomyMass : BraidClass → ℝ}
    [hBoost : BraidBoostInertialEquivalence BraidClass inertialMass holonomyMass]
    (q : ℝ) (hq : 1 < q) (β : BraidClass) :
    braidRestEnergy inertialMass q β = holonomyMass β * lightconeSpeed q ^ 2 ∧
      braidRestEnergy inertialMass q β = holonomyMass β / (q - 1) ^ 2 := by
  unfold braidRestEnergy
  rw [hBoost.inertial_eq_holonomy β]
  exact worldlineEnergy_rest (holonomyMass β) q hq
end QOU.Core.CategoricalHamiltonianLegendre
