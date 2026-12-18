import QOU.Transcendental.MassTheory.PhiKohnoNormalisation.HasDerivAtLegendreXC

/-!
# `PhiKohnoNormalisation`, step 2 of 3: `legendreForm_eq_on_circle`

Split from `QOU.Transcendental.MassTheory.PhiKohnoNormalisation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiKohnoNormalisation.lean`.

Archimedean step: T3 legendreForm_eq_on_circle
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace PhiKohnoNormalisation
section Analysis
open Complex Real
open QOU.Transcendental.FormalGroups.GmPeriod

/-- **Pointwise on the vanishing cycle:** on `|t| = ½`, `x′(t)/y(t) = ε⁻¹ · t⁻¹`. -/
theorem legendreForm_eq_on_circle (ε : ℂ) (hε : ε ≠ 0) (z : ℂ)
    (hz : z ∈ Metric.sphere (0 : ℂ) (1 / 2)) :
    legendreXDerivC z / legendreYC ε z = ε⁻¹ * z⁻¹ := by
  have hn : ‖z‖ = 1 / 2 := by simpa using hz
  have hz0 : z ≠ 0 := by rintro rfl; norm_num at hn
  have hz1 : (1 : ℂ) - z ≠ 0 := by
    intro h; have : z = 1 := by linear_combination -h
    rw [this] at hn; norm_num at hn
  have hz2 : (1 : ℂ) + z ≠ 0 := by
    intro h; have : z = -1 := by linear_combination h
    rw [this] at hn; norm_num at hn
  unfold legendreXDerivC legendreYC
  field_simp

end Analysis
end PhiKohnoNormalisation
end QOU.Archimedean
