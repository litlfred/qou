import QOU.Transcendental.Nuclear.C1ConnectionPoles
import Mathlib.Tactic
import Mathlib.Topology.Algebra.InfiniteSum.Ring
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.MeasureTheory.Integral.CircleIntegral
import QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum.AnalyticOrderAtEqOfFinsetFactorisation
import QOU.Core.ZPowAnnulusMajorant
import QOU.Core.QThetaPairing

/-!
# `C1ConnectionPoles`, step 2 of 11: `winding_step`

Split from `QOU.Transcendental.Nuclear.C1ConnectionPoles` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 winding_step
-/

namespace QOU.QBeta.C1Poles

/-- **A `1/w` in the integrand is a `2πi` in the integral.**

Abstracted away from `θ_P`: any `g` that is circle-integrable on `|z| = R` and
satisfies `a·g(a z) = 1/z + g(z)` on that circle has
`∮_{|z| = aR} g = 2πi + ∮_{|z| = R} g`. The `2πi` is
`circleIntegral.integral_sub_center_inv`; the hypothesis `hstep` is exactly
what the logarithmic-derivative functional equation supplies. -/
theorem winding_step (g : ℂ → ℂ) (a R : ℝ) (hR : 0 < R)
    (hint : CircleIntegrable g 0 R)
    (hstep : ∀ z : ℂ, ‖z‖ = R → (a : ℂ) * g ((a : ℂ) * z) = z⁻¹ + g z) :
    (∮ z in C((0:ℂ), a * R), g z)
      = 2 * Real.pi * Complex.I + ∮ z in C((0:ℂ), R), g z := by
  rw [circleIntegral_scale]
  have hRne : R ≠ 0 := ne_of_gt hR
  have hcongr : (∮ z in C((0:ℂ), R), (a : ℂ) * g ((a : ℂ) * z))
      = ∮ z in C((0:ℂ), R), (z⁻¹ + g z) := by
    refine circleIntegral.integral_congr hR.le fun z hz => ?_
    exact hstep z (by simpa [Complex.dist_eq] using hz)
  rw [hcongr]
  have h0 : (0:ℂ) ∉ Metric.sphere (0:ℂ) |R| := by
    simp only [Metric.mem_sphere, dist_self]
    exact fun h => hRne (abs_eq_zero.mp h.symm)
  have hinv : CircleIntegrable (fun z : ℂ => z⁻¹) 0 R := by
    simpa using
      (circleIntegrable_sub_zpow_iff (c := (0:ℂ)) (w := (0:ℂ)) (R := R) (n := -1)).2
        (Or.inr (Or.inr h0))
  rw [circleIntegral.integral_add hinv hint]
  congr 1
  simpa using circleIntegral.integral_sub_center_inv (0:ℂ) hRne

end QOU.QBeta.C1Poles
