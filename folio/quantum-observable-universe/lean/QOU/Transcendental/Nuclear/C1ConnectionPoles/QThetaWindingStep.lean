import QOU.Transcendental.Nuclear.C1ConnectionPoles.WindingStep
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
# `C1ConnectionPoles`, step 3 of 11: `qTheta_winding_step`

Split from `QOU.Transcendental.Nuclear.C1ConnectionPoles` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qTheta_winding_step
-/

namespace QOU.QBeta.C1Poles

/-- **The winding number of `θ_P` rises by exactly one per period.**

    ∮_{|z| = pρ} θ'/θ dz  =  2πi  +  ∮_{|z| = ρ} θ'/θ dz,     p = P².

The only hypothesis beyond `ρ > 0` is that `θ_P` has no zero on `|z| = ρ` —
unavoidable, since otherwise the integrand is not defined there, and harmless,
since the radius is ours to choose.

The argument principle reads the left-hand side minus the right as *the number
of zeros, with multiplicity, in the annulus `ρ < |z| < pρ`*, hence exactly one;
`qTheta_neg_zpow_eq_zero` supplies that zero at `−p^k`, making it simple and the
only one, so the zero set is exactly `−p^ℤ` and the C1 pole divisor is exact
rather than `⊇`. That is `QOU/QBeta/C1ThetaZeroLocus.lean`, which consumes this
theorem: `qThetaC_eq_zero_iff` and `qThetaC_analyticOrderAt_neg_zpow`.

Checked numerically at our substrate in
`computations/qbeta/c3_w2_c1_theta_zero_count.py`. -/
theorem qTheta_winding_step (P : ℝ) (hP : 1 < P) (ρ : ℝ) (hρ : 0 < ρ)
    (hne : ∀ z : ℂ, ‖z‖ = ρ → qThetaC P z ≠ 0) :
    (∮ z in C((0:ℂ), P ^ 2 * ρ), deriv (qThetaC P) z / qThetaC P z)
      = 2 * Real.pi * Complex.I
        + ∮ z in C((0:ℂ), ρ), deriv (qThetaC P) z / qThetaC P z := by
  have hop : IsOpen ({(0:ℂ)}ᶜ) := isOpen_compl_singleton
  have hA : AnalyticOnNhd ℂ (qThetaC P) {(0:ℂ)}ᶜ :=
    (differentiableOn_qThetaC P hP).analyticOnNhd hop
  have hdD : DifferentiableOn ℂ (deriv (qThetaC P)) {(0:ℂ)}ᶜ :=
    (hA.deriv).differentiableOn
  have hsub : Metric.sphere (0:ℂ) ρ ⊆ {(0:ℂ)}ᶜ := by
    intro z hz
    simp only [Metric.mem_sphere, dist_zero_right] at hz
    simp only [Set.mem_compl_iff, Set.mem_singleton_iff]
    intro h
    rw [h] at hz
    simp only [norm_zero] at hz
    exact (ne_of_gt hρ) hz.symm
  have hnesph : ∀ z ∈ Metric.sphere (0:ℂ) ρ, qThetaC P z ≠ 0 := fun z hz =>
    hne z (by simpa [dist_zero_right] using hz)
  have hcont : ContinuousOn (fun z : ℂ => deriv (qThetaC P) z / qThetaC P z)
      (Metric.sphere (0:ℂ) ρ) :=
    ((hdD.continuousOn).mono hsub).div
      ((hA.differentiableOn.continuousOn).mono hsub) hnesph
  have hint : CircleIntegrable (fun z : ℂ => deriv (qThetaC P) z / qThetaC P z) 0 ρ :=
    hcont.circleIntegrable hρ.le
  have hcast : ((P ^ 2 : ℝ) : ℂ) = (P : ℂ) ^ (2:ℤ) := by
    rw [zpow_two]; push_cast; ring
  refine winding_step _ (P ^ 2) ρ hρ hint ?_
  intro z hz
  have hz0 : z ≠ 0 := by
    intro h; rw [h] at hz; simp at hz; exact (ne_of_gt hρ) hz.symm
  have h := logDeriv_qThetaC_functional_equation P hP z hz0 (hne z hz)
  rw [hcast]
  rw [← mul_div_assoc, h, one_div]

/-! ### The argument principle on an annulus

`qTheta_winding_step` above produces the contour identity; this section proves
the inference that consumes it, in the form Mathlib does not have — for a
function presented as `(∏ (·−a)^{m a})·u`. The *existence* of that presentation
for an analytic function is `CircleIntegralFinsetSum.exists_finset_factorisation`.

Everything below is `θ`-free and upstreamable. -/

section ArgumentPrinciple

open Metric

end ArgumentPrinciple
end QOU.QBeta.C1Poles
