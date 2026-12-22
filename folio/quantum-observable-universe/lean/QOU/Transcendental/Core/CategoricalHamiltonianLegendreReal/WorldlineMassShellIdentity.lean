import QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal.WorldlineLagrangianHasDerivAtMomentum
import QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal.WorldlineEnergyRest
import QOU.Core.CategoricalHamiltonianLegendre
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-!
# `CategoricalHamiltonianLegendreReal`, step 6 of 9: `worldline_mass_shell_identity`

Split from `QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 worldline_mass_shell_identity
-/

set_option autoImplicit false
namespace QOU.Core.CategoricalHamiltonianLegendre

/-- **Exact Relativistic Mass-Shell Identity (`E² - p² c_q² = (m_in c_q²)²`):**
Holds identically for every sub-lightcone velocity `|v| < c_q` (`1 < q`). -/
theorem worldline_mass_shell_identity (m_in q v : ℝ)
    (hq : 1 < q) (hv : |v| < lightconeSpeed q) :
    (worldlineEnergy m_in q v) ^ 2 - (worldlineMomentum m_in q v) ^ 2 * lightconeSpeed q ^ 2 =
      (m_in * lightconeSpeed q ^ 2) ^ 2 := by
  have hcone : 0 < lightconeSpeed q ^ 2 - v ^ 2 := lightcone_cone_interior_pos hq hv
  have hrt : Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ≠ 0 :=
    ne_of_gt (Real.sqrt_pos.mpr hcone)
  have hsq : Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ^ 2 = lightconeSpeed q ^ 2 - v ^ 2 :=
    Real.sq_sqrt (le_of_lt hcone)
  rw [worldlineEnergy_eq m_in q v hq hv]
  unfold worldlineMomentum
  have hfrac :
      (m_in * lightconeSpeed q ^ 3 / Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2)) ^ 2 -
        (m_in * lightconeSpeed q * v / Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2)) ^ 2 *
          lightconeSpeed q ^ 2 =
      m_in ^ 2 * lightconeSpeed q ^ 4 * (lightconeSpeed q ^ 2 - v ^ 2) /
        Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ^ 2 := by
    field_simp [hrt]
  rw [hfrac, hsq]
  have hcone_ne : lightconeSpeed q ^ 2 - v ^ 2 ≠ 0 := ne_of_gt hcone
  field_simp [hcone_ne]
end QOU.Core.CategoricalHamiltonianLegendre
