import QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal.WorldlineLagrangianHasDerivAtMomentum
import QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal.WorldlineLagrangianNewtonianKineticIdentity
import QOU.Core.CategoricalHamiltonianLegendre
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-!
# `CategoricalHamiltonianLegendreReal`, step 3 of 9: `worldlineEnergy_eq`

Split from `QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 worldlineEnergy_eq
-/

set_option autoImplicit false
namespace QOU.Core.CategoricalHamiltonianLegendre

/-- **Exact Worldline Legendre Transform (`E(v) = m_in c_q³ / √(c_q² - v²)`):**
Inside the causal cone (`1 < q`, `|v| < c_q`),
`worldlineEnergy m_in q v = m_in * lightconeSpeed q ^ 3 / Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2)`. -/
theorem worldlineEnergy_eq (m_in q v : ℝ) (hq : 1 < q) (hv : |v| < lightconeSpeed q) :
    worldlineEnergy m_in q v =
      m_in * lightconeSpeed q ^ 3 / Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) := by
  have hcone : 0 < lightconeSpeed q ^ 2 - v ^ 2 := lightcone_cone_interior_pos hq hv
  have hrt : Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ≠ 0 :=
    ne_of_gt (Real.sqrt_pos.mpr hcone)
  have hsq : Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ^ 2 = lightconeSpeed q ^ 2 - v ^ 2 :=
    Real.sq_sqrt (le_of_lt hcone)
  unfold worldlineEnergy worldlineMomentum worldlineLagrangian
  rw [eq_div_iff hrt]
  have hmul : (m_in * lightconeSpeed q * v / Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) * v -
      -m_in * lightconeSpeed q * Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2)) *
      Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) =
      m_in * lightconeSpeed q * v ^ 2 +
      m_in * lightconeSpeed q * Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ^ 2 := by
    field_simp [hrt]
    ring
  rw [hmul, hsq]
  ring
end QOU.Core.CategoricalHamiltonianLegendre
