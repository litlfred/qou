import QOU.Transcendental.MassTheory.PhiKohnoNormalisation.LegendreFormEqOnCircle

/-!
# `PhiKohnoNormalisation`: `legendrePeriod` and `∮ dx/y = 2πi/ε`

Split from `QOU.Transcendental.MassTheory.PhiKohnoNormalisation` so that each module carries one
archimedean step (issue #12834, bean `qou-tnz0`).

Archimedean step: T3 legendrePeriod_eq
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace PhiKohnoNormalisation
section Analysis
open Complex Real
open QOU.Transcendental.FormalGroups.GmPeriod

/-- The vanishing period of the Kohno/Legendre `α = ½` form `dx/y` on the branch `ε`,
written in its definitional circle-integral form (`∮ z in C(0, 1 / 2), ...`). -/
noncomputable def legendrePeriod (ε : ℂ) : ℂ :=
  ∫ θ : ℝ in (0 : ℝ)..2 * π,
    deriv (circleMap 0 (1 / 2)) θ •
      (legendreXDerivC (circleMap 0 (1 / 2) θ) / legendreYC ε (circleMap 0 (1 / 2) θ))

/-- **`∮ dx/y = 2πi/ε`** (Clemens: `2πi` times the residue `1/√(−1)`). -/
theorem legendrePeriod_eq (ε : ℂ) (hε : ε ≠ 0) : legendrePeriod ε = 2 * π * I / ε := by
  have hc : legendrePeriod ε = ∮ z in C(0, 1 / 2), ε⁻¹ * z⁻¹ := by
    change (∮ z in C(0, 1 / 2), legendreXDerivC z / legendreYC ε z) = _
    apply circleIntegral.integral_congr (by norm_num)
    intro z hz
    exact legendreForm_eq_on_circle ε hε z hz
  have h0 := circleIntegral.integral_sub_inv_of_mem_ball (c := 0) (w := 0) (R := 1 / 2)
    (by simp)
  simp only [sub_zero] at h0
  rw [hc, circleIntegral.integral_const_mul, h0]
  field_simp

end Analysis
end PhiKohnoNormalisation
end QOU.Archimedean
