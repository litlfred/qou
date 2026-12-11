import Mathlib.MeasureTheory.Integral.CircleIntegral
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import QOU.Transcendental.FormalGroups.GmPeriod
import QOU.GaussManin.TateCurveCusp
import QOU.Core.LegendreNodalFibre
import QOU.Core.PeriodPhaseAlgebra
import QOU.Transcendental.MassTheory.PhiKohnoNormalisation.HasDerivAtLegendreXC
import QOU.Transcendental.MassTheory.PhiKohnoNormalisation.LegendreFormEqOnCircle

/-!
# `legendrePeriod_eq`

One link of `QOU.Transcendental.MassTheory.PhiKohnoNormalisation`:
Φ, germ route: the Kohno form `dx/y` and `dq/q` have the same vanishing period, up to `1/√(−1)`.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T3 legendrePeriod_eq
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace PhiKohnoNormalisation

/-! ## Algebra: the Legendre nodal fibre is `G_m`, and `dx/y = ε⁻¹ dt/t` -/



/-! ## Analysis: the vanishing period of `dx/y` -/

section Analysis

open Complex Real
open QOU.Transcendental.FormalGroups.GmPeriod

/-- The vanishing period of the Kohno/Legendre `α = ½` form `dx/y` on the branch `ε`. -/
noncomputable def legendrePeriod (ε : ℂ) : ℂ :=
  ∮ z in C(0, 1 / 2), legendreXDerivC z / legendreYC ε z

/-- **`∮ dx/y = 2πi/ε`** (Clemens: `2πi` times the residue `1/√(−1)`). -/
theorem legendrePeriod_eq (ε : ℂ) (hε : ε ≠ 0) : legendrePeriod ε = 2 * π * I / ε := by
  have hc : legendrePeriod ε = ∮ z in C(0, 1 / 2), ε⁻¹ * z⁻¹ := by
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
