import QOU.Transcendental.Nuclear.C1ConnectionPoles.LogDerivPowSubMul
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
# `C1ConnectionPoles`, step 7 of 11: `argumentPrinciple_annulus_single`

Split from `QOU.Transcendental.Nuclear.C1ConnectionPoles` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 argumentPrinciple_annulus_single
-/

namespace QOU.QBeta.C1Poles
section ArgumentPrinciple
open Metric

/-- **Argument principle on an annulus, for a single zero of known order.**

If `f = (· − a)^m · u` with `u` analytic and non-vanishing on an open `A`
containing the closed annulus `r ≤ ‖z‖ ≤ R`, and the zero `a` lies strictly
inside the annulus, then the winding difference is exactly `m`:

    ∮_{|z|=R} f'/f  −  ∮_{|z|=r} f'/f  =  m · 2πi.

The `u'/u` part cancels by the annulus Cauchy theorem; the `m/(z−a)` part
contributes `2πi` on the outer circle (Cauchy) and `0` on the inner (holomorphic
in the disc). -/
theorem argumentPrinciple_annulus_single (u : ℂ → ℂ) (a : ℂ) (m : ℕ) {A : Set ℂ}
    (r R : ℝ) (hr : 0 < r) (hrR : r < R)
    (hAopen : IsOpen A) (hAsub : closedBall (0:ℂ) R \ ball (0:ℂ) r ⊆ A)
    (hu : AnalyticOnNhd ℂ u A) (hune : ∀ z ∈ A, u z ≠ 0)
    (har : r < ‖a‖) (haR : ‖a‖ < R) :
    (∮ z in C((0:ℂ), R), deriv (fun w => (w - a) ^ m * u w) z
        / ((fun w => (w - a) ^ m * u w) z))
      - (∮ z in C((0:ℂ), r), deriv (fun w => (w - a) ^ m * u w) z
        / ((fun w => (w - a) ^ m * u w) z))
      = (m : ℂ) * (2 * Real.pi * Complex.I) := by
  set f : ℂ → ℂ := fun w => (w - a) ^ m * u w with hf
  set L : ℂ → ℂ := fun z => deriv u z / u z with hL
  have hR0 : (0:ℝ) < R := lt_trans hr hrR
  -- `u'/u` is continuous on `A`
  have hdu : DifferentiableOn ℂ (deriv u) A := (hu.deriv).differentiableOn
  have hLcont : ContinuousOn L A :=
    (hdu.continuousOn).div (hu.differentiableOn.continuousOn) hune
  -- the two spheres sit in `A`
  have hsphR : sphere (0:ℂ) R ⊆ A := by
    refine subset_trans ?_ hAsub
    intro z hz
    simp only [mem_sphere, Complex.dist_eq, sub_zero] at hz
    exact ⟨by simp [Complex.dist_eq, hz], by simp [Complex.dist_eq, hz]; linarith⟩
  have hsphr : sphere (0:ℂ) r ⊆ A := by
    refine subset_trans ?_ hAsub
    intro z hz
    simp only [mem_sphere, Complex.dist_eq, sub_zero] at hz
    exact ⟨by simp [Complex.dist_eq, hz]; linarith, by simp [Complex.dist_eq, hz]⟩
  -- pointwise: `f'/f = m/(z−a) + u'/u` on each sphere
  have hsplit : ∀ ρ : ℝ, sphere (0:ℂ) ρ ⊆ A → ρ ≠ ‖a‖ →
      ∀ z ∈ sphere (0:ℂ) ρ, deriv f z / f z = (m : ℂ) * (z - a)⁻¹ + L z := by
    intro ρ hρA hρa z hz
    have hzA : z ∈ A := hρA hz
    have hza : z ≠ a := by
      intro h; subst h
      simp only [mem_sphere, Complex.dist_eq, sub_zero] at hz
      exact hρa hz.symm
    have hud : DifferentiableAt ℂ u z := (hu z hzA).differentiableAt
    have := logDeriv_pow_sub_mul u a m z hza hud (hune z hzA)
    rwa [logDeriv_apply, logDeriv_apply] at this
  -- integrability
  have hLint : ∀ ρ : ℝ, 0 ≤ ρ → sphere (0:ℂ) ρ ⊆ A → CircleIntegrable L 0 ρ :=
    fun ρ hρ hρA => (hLcont.mono hρA).circleIntegrable hρ
  have hIint : ∀ ρ : ℝ, 0 ≤ ρ → ρ ≠ ‖a‖ →
      CircleIntegrable (fun z : ℂ => (m : ℂ) * (z - a)⁻¹) 0 ρ := by
    intro ρ hρ0 hρa
    have h0 : a ∉ sphere (0:ℂ) |ρ| := by
      simp only [mem_sphere, Complex.dist_eq, sub_zero]
      intro h
      rw [abs_of_nonneg hρ0] at h
      exact hρa h.symm
    have := (circleIntegrable_sub_zpow_iff (c := (0:ℂ)) (w := a) (R := ρ) (n := -1)).2
      (Or.inr (Or.inr h0))
    (have hsf := this.const_mul (m : ℂ); simp at hsf ⊢; exact hsf)
  -- assemble
  have hRne : R ≠ ‖a‖ := by linarith
  have hrne : r ≠ ‖a‖ := by linarith
  have hbig : ∀ ρ : ℝ, 0 ≤ ρ → sphere (0:ℂ) ρ ⊆ A → ρ ≠ ‖a‖ →
      (∮ z in C((0:ℂ), ρ), deriv f z / f z)
        = (m : ℂ) * (∮ z in C((0:ℂ), ρ), (z - a)⁻¹) + ∮ z in C((0:ℂ), ρ), L z := by
    intro ρ hρ0 hρA hρa
    rw [circleIntegral.integral_congr hρ0 (hsplit ρ hρA hρa),
        circleIntegral.integral_add (hIint ρ hρ0 hρa) (hLint ρ hρ0 hρA),
        circleIntegral.integral_const_mul]
  rw [hbig R hR0.le hsphR hRne, hbig r hr.le hsphr hrne,
      integral_inv_sub_inside a R haR, integral_inv_sub_outside a r hr.le har]
  -- the `u'/u` circle integrals agree, by the annulus Cauchy theorem
  have hcancel : (∮ z in C((0:ℂ), R), L z) = ∮ z in C((0:ℂ), r), L z := by
    refine Complex.circleIntegral_eq_of_differentiable_on_annulus_off_countable
      hr hrR.le Set.countable_empty (hLcont.mono hAsub) ?_
    intro z hz
    have hzA : z ∈ A := hAsub ⟨ball_subset_closedBall hz.1.1,
      fun h => hz.1.2 (ball_subset_closedBall h)⟩
    exact ((hdu z hzA).differentiableAt (hAopen.mem_nhds hzA)).div
      ((hu z hzA).differentiableAt) (hune z hzA)
  rw [hcancel]
  ring

end ArgumentPrinciple
end QOU.QBeta.C1Poles
