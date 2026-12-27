import QOU.Core.FiveTwoFourTetrahedra
import QOU.Transcendental.MassTheory.KnotComplementPoincare.FiveTwoRileyRoot
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeReBounds

/-!
# The shapes `θ, ε, ε, θ` have positive imaginary part

At Riley's root `u₀ = 1 − y`, with `y` the shape of the three tetrahedra, `ε = y² − y + 1` has imaginary
part `Im y · (2 Re y − 1)` and `θ = 1 − 1/y`.

Archimedean step: T3 ffShape_im_pos   the place `Re y > 1/2`, `Im y > 0` of the shape
-/

namespace QOU.Archimedean.FiveTwoFourTetrahedra

open MeasureTheory Set Matrix
open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.RileyParabolicRepresentation
open QOU.Core.RileyKnotGroups QOU.Core.RileyPoincareWords QOU.Core.FiveTwoFourTetrahedra
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.IdealPoincare QOU.Archimedean.KnotComplementPoincare
open QOU.Archimedean.KnotComplementVolume _root_.BlochWignerLobachevsky
open QOU.Knot.FiveTwoVolume

attribute [local instance] mobiusAction

/-- **All four tetrahedra are positively oriented.** -/
theorem ffShape_im_pos (i : Fin 4) : 0 < (ffShape u₀ i).im := by
  have he : 0 < (eps u₀).im := by
    have h1 := fiveTwoShape_im_pos
    have h2 := QOU.Knot.FiveTwoShapeBounds.fiveTwoShape_re_bounds.1
    have e : (eps u₀).im = fiveTwoShape.im * (2 * fiveTwoShape.re - 1) := by
      simp [eps, u₀, pow_two]; ring
    rw [e]; exact mul_pos h1 (by linarith)
  have ht : 0 < (theta u₀).im := by
    have e : theta u₀ = 1 - 1 / fiveTwoShape := by
      rw [eq_sub_iff_add_eq, ← eq_sub_iff_add_eq', div_eq_iff fiveTwoShape_ne_zero]
      have hy := fiveTwoShape_cubic
      simp only [theta, eps, u₀]
      linear_combination (-1 - fiveTwoShape ^ 2) * hy
    rw [e]; exact (tet_im_pos _ fiveTwoShape_im_pos).2
  fin_cases i
  exacts [ht, he, he, ht]

end QOU.Archimedean.FiveTwoFourTetrahedra
