import QOU.Transcendental.Nuclear.C1ConnectionPoles.LogDerivProdPowSubMul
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
# `C1ConnectionPoles`, step 10 of 11: `argumentPrinciple_annulus_filter`

Split from `QOU.Transcendental.Nuclear.C1ConnectionPoles` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 argumentPrinciple_annulus_filter
-/

namespace QOU.QBeta.C1Poles
section ArgumentPrinciple
open Metric

/-- **The argument principle on an annulus, `Finset`-indexed**, with the factors
allowed to sit anywhere off the two contours.

For `F = (∏ a ∈ S, (·−a)^{m a})·u` with `u` analytic and non-vanishing on a
neighbourhood of the closed annulus, the winding difference counts *exactly the
factors between the two circles*, with multiplicity. A factor inside the inner
circle contributes `2πi` to both integrals and cancels; one outside the outer
circle contributes to neither.

The weaker hypothesis is what the θ instantiation needs. A factorisation
obtained from `MeromorphicOn.extract_zeros_poles` is analytic on an *open* set,
which must therefore be strictly larger than the closed contour annulus — so its
zero set can spill into the two collars, and demanding `r < ‖a‖ < R` for every
`a ∈ S` would be a hypothesis one cannot discharge without first proving the
collars zero-free. Counting with a filter removes the need entirely. -/
theorem argumentPrinciple_annulus_filter (u : ℂ → ℂ) (S : Finset ℂ) (m : ℂ → ℕ)
    {A : Set ℂ} (r R : ℝ) (hr : 0 < r) (hrR : r < R)
    (hAopen : IsOpen A) (hAsub : Metric.closedBall (0:ℂ) R \ Metric.ball (0:ℂ) r ⊆ A)
    (hu : AnalyticOnNhd ℂ u A) (hune : ∀ z ∈ A, u z ≠ 0)
    (hS : ∀ a ∈ S, ‖a‖ ≠ r ∧ ‖a‖ ≠ R) :
    (∮ z in C((0:ℂ), R), deriv (fun w => (∏ a ∈ S, (w - a) ^ (m a)) * u w) z
        / ((∏ a ∈ S, (z - a) ^ (m a)) * u z))
      - (∮ z in C((0:ℂ), r), deriv (fun w => (∏ a ∈ S, (w - a) ^ (m a)) * u w) z
        / ((∏ a ∈ S, (z - a) ^ (m a)) * u z))
      = (∑ a ∈ S.filter (fun a => r < ‖a‖ ∧ ‖a‖ < R), (m a : ℂ))
          * (2 * Real.pi * Complex.I) := by
  set F : ℂ → ℂ := fun w => (∏ a ∈ S, (w - a) ^ (m a)) * u w with hF
  set L : ℂ → ℂ := fun z => deriv u z / u z with hL
  have hR0 : (0:ℝ) < R := lt_trans hr hrR
  have hdu : DifferentiableOn ℂ (deriv u) A := (hu.deriv).differentiableOn
  have hLcont : ContinuousOn L A :=
    (hdu.continuousOn).div (hu.differentiableOn.continuousOn) hune
  have hsphR : Metric.sphere (0:ℂ) R ⊆ A := by
    refine subset_trans ?_ hAsub
    intro z hz
    simp only [Metric.mem_sphere, Complex.dist_eq, sub_zero] at hz
    exact ⟨by simp [Complex.dist_eq, hz], by simp [Complex.dist_eq, hz]; linarith⟩
  have hsphr : Metric.sphere (0:ℂ) r ⊆ A := by
    refine subset_trans ?_ hAsub
    intro z hz
    simp only [Metric.mem_sphere, Complex.dist_eq, sub_zero] at hz
    exact ⟨by simp [Complex.dist_eq, hz]; linarith, by simp [Complex.dist_eq, hz]⟩
  -- pointwise split on each sphere
  have hsplit : ∀ ρ : ℝ, Metric.sphere (0:ℂ) ρ ⊆ A → (∀ a ∈ S, ρ ≠ ‖a‖) →
      ∀ z ∈ Metric.sphere (0:ℂ) ρ,
        deriv F z / F z = (∑ a ∈ S, (m a : ℂ) * (z - a)⁻¹) + L z := by
    intro ρ hρA hρa z hz
    have hzA : z ∈ A := hρA hz
    have hza : ∀ a ∈ S, z ≠ a := by
      intro a ha h
      simp only [Metric.mem_sphere, Complex.dist_eq, sub_zero] at hz
      exact hρa a ha (h ▸ hz).symm
    have hud : DifferentiableAt ℂ u z := (hu z hzA).differentiableAt
    have := logDeriv_prod_pow_sub_mul u S m z hza hud (hune z hzA)
    rwa [logDeriv_apply, logDeriv_apply] at this
  -- integrability of each piece
  have hLint : ∀ ρ : ℝ, 0 ≤ ρ → Metric.sphere (0:ℂ) ρ ⊆ A → CircleIntegrable L 0 ρ :=
    fun ρ hρ hρA => (hLcont.mono hρA).circleIntegrable hρ
  have hIint : ∀ ρ : ℝ, 0 ≤ ρ → ∀ a ∈ S, ρ ≠ ‖a‖ →
      CircleIntegrable (fun z : ℂ => (m a : ℂ) * (z - a)⁻¹) 0 ρ := by
    intro ρ hρ0 a _ hρa
    have h0 : a ∉ Metric.sphere (0:ℂ) |ρ| := by
      simp only [Metric.mem_sphere, Complex.dist_eq, sub_zero]
      intro h
      rw [abs_of_nonneg hρ0] at h
      exact hρa h.symm
    have := (circleIntegrable_sub_zpow_iff (c := (0:ℂ)) (w := a) (R := ρ) (n := -1)).2
      (Or.inr (Or.inr h0))
    simpa [CircleIntegrable] using this.const_mul (m a : ℂ)
  have hRne : ∀ a ∈ S, R ≠ ‖a‖ := fun a ha => ((hS a ha).2).symm
  have hrne : ∀ a ∈ S, r ≠ ‖a‖ := fun a ha => ((hS a ha).1).symm
  have hbig : ∀ ρ : ℝ, 0 ≤ ρ → Metric.sphere (0:ℂ) ρ ⊆ A → (∀ a ∈ S, ρ ≠ ‖a‖) →
      (∮ z in C((0:ℂ), ρ), deriv F z / F z)
        = (∑ a ∈ S, (m a : ℂ) * (∮ z in C((0:ℂ), ρ), (z - a)⁻¹))
          + ∮ z in C((0:ℂ), ρ), L z := by
    intro ρ hρ0 hρA hρa
    have hfun : (∑ a ∈ S, fun z : ℂ => (m a : ℂ) * (z - a)⁻¹)
        = fun z : ℂ => ∑ a ∈ S, (m a : ℂ) * (z - a)⁻¹ := by
      funext z; simp [Finset.sum_apply]
    have hint1 : CircleIntegrable (fun z : ℂ => ∑ a ∈ S, (m a : ℂ) * (z - a)⁻¹) 0 ρ :=
      hfun ▸ CircleIntegrable.sum S (fun a ha => hIint ρ hρ0 a ha (hρa a ha))
    rw [circleIntegral.integral_congr hρ0 (hsplit ρ hρA hρa),
        circleIntegral.integral_add hint1 (hLint ρ hρ0 hρA),
        CircleIntegralFinsetSum.integral_fun_sum (fun a ha => hIint ρ hρ0 a ha (hρa a ha))]
    congr 1
    exact Finset.sum_congr rfl fun a _ => circleIntegral.integral_const_mul _ _ _ _
  rw [hbig R hR0.le hsphR hRne, hbig r hr.le hsphr hrne]
  -- the `u'/u` integrals cancel by the annulus Cauchy theorem
  have hcancel : (∮ z in C((0:ℂ), R), L z) = ∮ z in C((0:ℂ), r), L z := by
    refine Complex.circleIntegral_eq_of_differentiable_on_annulus_off_countable
      hr hrR.le Set.countable_empty (hLcont.mono hAsub) ?_
    intro z hz
    have hzA : z ∈ A := hAsub ⟨Metric.ball_subset_closedBall hz.1.1,
      fun h => hz.1.2 (Metric.ball_subset_closedBall h)⟩
    exact ((hdu z hzA).differentiableAt (hAopen.mem_nhds hzA)).div
      ((hu z hzA).differentiableAt) (hune z hzA)
  rw [hcancel, add_sub_add_right_eq_sub, ← Finset.sum_sub_distrib,
      Finset.sum_filter, Finset.sum_mul]
  -- term by term: `2πi − 2πi` inside, `2πi − 0` between, `0 − 0` outside
  refine Finset.sum_congr rfl fun a ha => ?_
  rcases lt_trichotomy ‖a‖ r with h | h | h
  · rw [QOU.QBeta.C1Poles.integral_inv_sub_inside a R (by linarith),
        QOU.QBeta.C1Poles.integral_inv_sub_inside a r h,
        if_neg (by rintro ⟨h', -⟩; linarith)]
    ring
  · exact absurd h (hS a ha).1
  · rcases lt_trichotomy ‖a‖ R with h2 | h2 | h2
    · rw [QOU.QBeta.C1Poles.integral_inv_sub_inside a R h2,
          QOU.QBeta.C1Poles.integral_inv_sub_outside a r hr.le h, if_pos ⟨h, h2⟩]
      ring
    · exact absurd h2 (hS a ha).2
    · rw [QOU.QBeta.C1Poles.integral_inv_sub_outside a R (by linarith) h2,
          QOU.QBeta.C1Poles.integral_inv_sub_outside a r hr.le h,
          if_neg (by rintro ⟨-, h'⟩; linarith)]
      ring

end ArgumentPrinciple
end QOU.QBeta.C1Poles
