import QOU.Transcendental.MassTheory.PhiKohnoNormalisation.LegendrePeriodEq

/-!
# `PhiKohnoNormalisation`: `∮ dx/y = ε⁻¹ · ∮_{|q|=1} dq/q`

Split from `QOU.Transcendental.MassTheory.PhiKohnoNormalisation` so that each module carries one
archimedean step (issue #12834, bean `qou-tnz0`).

Archimedean step: T3 legendrePeriod_eq_gm
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace PhiKohnoNormalisation
section Analysis
open Complex Real
open QOU.Transcendental.FormalGroups.GmPeriod

/-- **`∮ dx/y = ε⁻¹ · ∮_{|q|=1} dq/q`.** The two forms have the same period up to the factor
`1/√(−1)`. -/
theorem legendrePeriod_eq_gm (ε : ℂ) (hε : ε ≠ 0) :
    legendrePeriod ε = ε⁻¹ * ∮ z in C(0, 1), z⁻¹ := by
  rw [legendrePeriod_eq ε hε, gm_period]; field_simp

end Analysis
end PhiKohnoNormalisation
end QOU.Archimedean
