import QOU.Transcendental.BringsSurface.CartanOrderedProductLimit
import QOU.Transcendental.BringsSurface.CirclePeriodResidue

/-!
# The Cartan multiplicative integral around a circle is the exponential of the residue sum

For a connection `f(z) dz · H` in one fixed direction `H`, with
`f = g + ∑ᵢ cᵢ (z - wᵢ)^(nᵢ)`, `g` holomorphic on the disc and every pole `wᵢ` inside the circle
`γ`, the ordered products around `γ` converge to `exp ((2πi ∑ residues) H)`. This is
`conj:mi-sw-abelianisation` for a circle `γ`, granted its Cartan hypothesis and with the
multiplicative integral read as the path-ordered one along `γ`. The Cartan hypothesis, and the
reduction of the surface-ordered integral to the path-ordered one, are not derived here.

Archimedean step: the circle integral as an integral over `[0, 1]`.

## References
- [yekutieli2015] multiplicative integration as a limit of ordered products
- [leitner2026] brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

open Set Filter Topology NormedSpace Metric Complex
open QOU.Transcendental.LiftingDescent.AnalyticChenKZODE

namespace QOU.Transcendental.BringsSurface

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] [NormOneClass A]

/-- The pull-back of `f(z) dz` to `[0, 1]` along the circle, `t ↦ z₀ + r e^{2πit}`. -/
noncomputable def circlePullback (f : ℂ → ℂ) (z₀ : ℂ) (r : ℝ) (t : ℝ) : ℂ :=
  (2 * Real.pi : ℝ) • (deriv (circleMap z₀ r) (2 * Real.pi * t) •
    f (circleMap z₀ r (2 * Real.pi * t)))

lemma integral_circlePullback (f : ℂ → ℂ) (z₀ : ℂ) (r : ℝ) :
    ∫ t in (0 : ℝ)..1, circlePullback f z₀ r t = ∮ z in C(z₀, r), f z := by
  have h := intervalIntegral.smul_integral_comp_mul_left (a := 0) (b := 1)
    (fun θ => deriv (circleMap z₀ r) θ • f (circleMap z₀ r θ)) (2 * Real.pi)
  rw [mul_zero, mul_one] at h
  exact (intervalIntegral.integral_smul _ _).trans h

/-- **The abelianised multiplicative integral around a circle.** -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
theorem tendsto_orderedProd_circle (H : A) {ι : Type*} (s : Finset ι) (c w : ι → ℂ) (n : ι → ℤ)
    {z₀ : ℂ} {r : ℝ} (hr : 0 < r) (hw : ∀ i ∈ s, w i ∈ ball z₀ r) {g : ℂ → ℂ}
    (hg : DiffContOnCl ℂ g (ball z₀ r)) :
    Tendsto (eulerOrderedProd fun t =>
        circlePullback (fun z => g z + ∑ i ∈ s, c i * (z - w i) ^ n i) z₀ r t • H) atTop
      (𝓝 (exp ℂ ((2 * Real.pi * I * ∑ i ∈ s with n i = -1, c i) • H))) := by
  rw [← circleIntegral_principal_parts s c w n hr hw hg, ← integral_circlePullback]
  refine tendsto_orderedProd_cartan H (Continuous.continuousOn ?_)
  have hγ : Continuous fun t : ℝ => circleMap z₀ r (2 * Real.pi * t) :=
    (continuous_circleMap z₀ r).comp (continuous_const.mul continuous_id)
  have hsph : ∀ t : ℝ, circleMap z₀ r (2 * Real.pi * t) ∈ sphere z₀ r := fun t =>
    circleMap_mem_sphere z₀ hr.le _
  refine continuous_const.smul (Continuous.smul ?_ (Continuous.add ?_ ?_))
  · simp only [deriv_circleMap]
    exact ((continuous_circleMap 0 r).comp (continuous_const.mul continuous_id)).mul
      continuous_const
  · exact hg.continuousOn_ball.comp_continuous hγ fun t => sphere_subset_closedBall (hsph t)
  · refine continuous_finset_sum _ fun i hi => continuous_const.mul ?_
    refine (hγ.sub continuous_const).zpow₀ _ fun t => Or.inl (sub_ne_zero.mpr fun h => ?_)
    have h1 := mem_ball.mp (hw i hi)
    rw [← h, mem_sphere.mp (hsph t)] at h1
    exact lt_irrefl _ h1

end QOU.Transcendental.BringsSurface
