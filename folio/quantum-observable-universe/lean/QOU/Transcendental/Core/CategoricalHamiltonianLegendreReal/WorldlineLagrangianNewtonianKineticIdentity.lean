import QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal.WorldlineLagrangianHasDerivAtMomentum
import QOU.Core.CategoricalHamiltonianLegendre
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-!
# `CategoricalHamiltonianLegendreReal`, step 2 of 9: `worldlineLagrangian_newtonian_kinetic_identity`

Split from `QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 worldlineLagrangian_newtonian_kinetic_identity
-/

set_option autoImplicit false
namespace QOU.Core.CategoricalHamiltonianLegendre

/-- **Exact Newtonian Kinetic Recovery Identity (`L(v) - L(0)`):**
`(L(v) - L(0)) * (√(c_q² - v²) + c_q) = m_in * c_q * v²`, confirming that as `v → 0`
(`√(c_q² - v²) + c_q → 2 c_q`), `L(v) - L(0) = (1/2) m_in v² + O(v⁴ / c_q²)`. -/
theorem worldlineLagrangian_newtonian_kinetic_identity (m_in q v : ℝ)
    (hq : 1 < q) (hv : |v| < lightconeSpeed q) :
    (worldlineLagrangian m_in q v - worldlineLagrangian m_in q 0) *
        (Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) + lightconeSpeed q) =
      m_in * lightconeSpeed q * v ^ 2 := by
  have hcq : 0 ≤ lightconeSpeed q := le_of_lt (lightconeSpeed_pos hq)
  have hcone : 0 ≤ lightconeSpeed q ^ 2 - v ^ 2 :=
    le_of_lt (lightcone_cone_interior_pos hq hv)
  unfold worldlineLagrangian
  have h0 : Real.sqrt (lightconeSpeed q ^ 2 - 0 ^ 2) = lightconeSpeed q := by
    simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, sub_zero,
      Real.sqrt_sq hcq]
  rw [h0]
  have hsq : Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) *
      Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) = lightconeSpeed q ^ 2 - v ^ 2 :=
    Real.mul_self_sqrt hcone
  linear_combination -m_in * lightconeSpeed q * hsq
end QOU.Core.CategoricalHamiltonianLegendre
