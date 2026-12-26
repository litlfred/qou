import QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal.WorldlineLagrangianHasDerivAtMomentum
import QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal.WorldlineEnergyLorentzGamma
import QOU.Core.CategoricalHamiltonianLegendre
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-!
# `CategoricalHamiltonianLegendreReal`, step 5 of 9: `worldlineEnergy_rest`

Split from `QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 worldlineEnergy_rest
-/

set_option autoImplicit false
namespace QOU.Core.CategoricalHamiltonianLegendre

/-- **Rest-Frame Mass–Energy Theorem (`v = 0`):**
At rest (`v = 0`), the Legendre energy equals `m_in * c_q² = m_in / (q - 1)²`. -/
theorem worldlineEnergy_rest (m_in q : ℝ) (hq : 1 < q) :
    worldlineEnergy m_in q 0 = m_in * lightconeSpeed q ^ 2 ∧
      worldlineEnergy m_in q 0 = m_in / (q - 1) ^ 2 := by
  have hcq_pos : 0 < lightconeSpeed q := lightconeSpeed_pos hq
  have hv0 : |(0 : ℝ)| < lightconeSpeed q := by simpa only [abs_zero] using hcq_pos
  have hrest : worldlineEnergy m_in q 0 = m_in * lightconeSpeed q ^ 2 := by
    rw [worldlineEnergy_lorentz_gamma m_in q 0 hq hv0]
    simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, zero_div, sub_zero,
      Real.sqrt_one, div_one]
  refine ⟨hrest, ?_⟩
  rw [hrest]
  unfold lightconeSpeed
  rw [Ring.inverse_eq_inv']
  have hsub : q - 1 ≠ 0 := ne_of_gt (sub_pos.mpr hq)
  field_simp [hsub]
end QOU.Core.CategoricalHamiltonianLegendre
