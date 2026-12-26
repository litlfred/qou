import QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal.WorldlineLagrangianHasDerivAtMomentum
import QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal.BraidRestEnergyEqHolonomyMassDivSqOfBoostEquiv
import QOU.Core.CategoricalHamiltonianLegendre
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-!
# `CategoricalHamiltonianLegendreReal`, step 8 of 9: `braidWorldline_mass_shell_of_boost_equiv`

Split from `QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 braidWorldline_mass_shell_of_boost_equiv
-/

set_option autoImplicit false
namespace QOU.Core.CategoricalHamiltonianLegendre

/-- **Conditional Braid Dispersion / Mass-Shell Relation (`§3b-cond`):**
Under `[BraidBoostInertialEquivalence]`, a braid class boosted to velocity `|v| < c_q` satisfies
`E(v)² - p(v)² c_q² = (𝔪(β) / (q - 1)²)²`. -/
theorem braidWorldline_mass_shell_of_boost_equiv
    {BraidClass : Type*} {inertialMass holonomyMass : BraidClass → ℝ}
    [hBoost : BraidBoostInertialEquivalence BraidClass inertialMass holonomyMass]
    (q v : ℝ) (hq : 1 < q) (hv : |v| < lightconeSpeed q) (β : BraidClass) :
    (worldlineEnergy (inertialMass β) q v) ^ 2 -
        (worldlineMomentum (inertialMass β) q v) ^ 2 * lightconeSpeed q ^ 2 =
      (holonomyMass β / (q - 1) ^ 2) ^ 2 := by
  rw [hBoost.inertial_eq_holonomy β, worldline_mass_shell_identity (holonomyMass β) q v hq hv]
  unfold lightconeSpeed
  rw [Ring.inverse_eq_inv']
  have hsub : q - 1 ≠ 0 := ne_of_gt (sub_pos.mpr hq)
  field_simp [hsub]

end QOU.Core.CategoricalHamiltonianLegendre
