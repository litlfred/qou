import Mathlib.MeasureTheory.Integral.CircleIntegral
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import QOU.Transcendental.FormalGroups.GmPeriod
import QOU.GaussManin.TateCurveCusp
import QOU.Core.LegendreNodalFibre
import QOU.Core.PeriodPhaseAlgebra
import QOU.Transcendental.MassTheory.PhiKohnoNormalisation.HasDerivAtLegendreXC

/-!
# `legendreForm_eq_on_circle`

One link of `QOU.Transcendental.MassTheory.PhiKohnoNormalisation`:
Φ, germ route: the Kohno form `dx/y` and `dq/q` have the same vanishing period, up to `1/√(−1)`.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T3 legendreForm_eq_on_circle
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace PhiKohnoNormalisation

/-! ## Algebra: the Legendre nodal fibre is `G_m`, and `dx/y = ε⁻¹ dt/t` -/



/-! ## Analysis: the vanishing period of `dx/y` -/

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
