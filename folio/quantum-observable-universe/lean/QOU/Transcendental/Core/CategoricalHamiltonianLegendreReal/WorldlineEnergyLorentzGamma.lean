import QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal.WorldlineLagrangianHasDerivAtMomentum
import QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal.WorldlineEnergyEq
import QOU.Core.CategoricalHamiltonianLegendre
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-!
# `CategoricalHamiltonianLegendreReal`, step 4 of 9: `worldlineEnergy_lorentz_gamma`

Split from `QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 worldlineEnergy_lorentz_gamma
-/

set_option autoImplicit false
namespace QOU.Core.CategoricalHamiltonianLegendre

/-- **Standard Lorentz-Factor Form (`E(v) = m_in c_q² / √(1 - v² / c_q²)`):** -/
theorem worldlineEnergy_lorentz_gamma (m_in q v : ℝ)
    (hq : 1 < q) (hv : |v| < lightconeSpeed q) :
    worldlineEnergy m_in q v =
      m_in * lightconeSpeed q ^ 2 / Real.sqrt (1 - v ^ 2 / lightconeSpeed q ^ 2) := by
  have hcq_pos : 0 < lightconeSpeed q := lightconeSpeed_pos hq
  have hcq_ne : lightconeSpeed q ≠ 0 := ne_of_gt hcq_pos
  have hcone : 0 < lightconeSpeed q ^ 2 - v ^ 2 := lightcone_cone_interior_pos hq hv
  have h1mv : 0 < 1 - v ^ 2 / lightconeSpeed q ^ 2 := by
    have hdiv : (lightconeSpeed q ^ 2 - v ^ 2) / lightconeSpeed q ^ 2 =
        1 - v ^ 2 / lightconeSpeed q ^ 2 := by
      field_simp [hcq_ne]
    rw [← hdiv]
    exact div_pos hcone (sq_pos_of_pos hcq_pos)
  have hsplit : lightconeSpeed q ^ 2 - v ^ 2 =
      lightconeSpeed q ^ 2 * (1 - v ^ 2 / lightconeSpeed q ^ 2) := by
    field_simp [hcq_ne]
  rw [worldlineEnergy_eq m_in q v hq hv, hsplit,
    Real.sqrt_mul (sq_nonneg (lightconeSpeed q)), Real.sqrt_sq (le_of_lt hcq_pos)]
  have hrt1 : Real.sqrt (1 - v ^ 2 / lightconeSpeed q ^ 2) ≠ 0 :=
    ne_of_gt (Real.sqrt_pos.mpr h1mv)
  field_simp [hcq_ne, hrt1]
end QOU.Core.CategoricalHamiltonianLegendre
