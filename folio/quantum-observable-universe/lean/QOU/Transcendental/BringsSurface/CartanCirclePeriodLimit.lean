import QOU.Transcendental.BringsSurface.CartanOrderedProductLimit
import QOU.Transcendental.BringsSurface.CartanCirclePeriodLimit.IntegralCirclePullback
import QOU.Transcendental.BringsSurface.CirclePeriodResidue

/-!
# The Cartan multiplicative integral around a circle is the exponential of the residue sum

For a connection `f(z) dz · H` in one fixed direction `H`, with
`f = g + ∑ᵢ cᵢ (z - wᵢ)^(nᵢ)`, `g` holomorphic on the disc and every pole `wᵢ` inside the circle
`γ`, the ordered products around `γ` converge to `exp ((2πi ∑ residues) H)`. This is
`conj:mi-sw-abelianisation` for a circle `γ`, granted its Cartan hypothesis and with the
multiplicative integral read as the path-ordered one along `γ`. The Cartan hypothesis, and the
reduction of the surface-ordered integral to the path-ordered one, are not derived here.

Archimedean step: the limit of the ordered products around the circle.

## References
- [yekutieli2015] multiplicative integration as a limit of ordered products
- [leitner2026] brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

open Set Filter Topology NormedSpace Metric Complex
open QOU.Transcendental.LiftingDescent.AnalyticChenKZODE

namespace QOU.Transcendental.BringsSurface

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] [NormOneClass A]

/-- **The abelianised multiplicative integral around a circle.** -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
theorem tendsto_orderedProd_circle (H : A) {ι : Type*} (s : Finset ι) (c w : ι → ℂ) (n : ι → ℤ)
    {z₀ : ℂ} {r : ℝ} (hr : 0 < r) (hw : ∀ i ∈ s, w i ∈ ball z₀ r) {g : ℂ → ℂ}
    (hg : DiffContOnCl ℂ g (ball z₀ r)) :
    Tendsto (eulerOrderedProd fun t =>
        circlePullback (fun z => g z + ∑ i ∈ s, c i * (z - w i) ^ n i) z₀ r t • H) atTop
      (𝓝 (NormedSpace.exp ((2 * Real.pi * I * ∑ i ∈ s with n i = -1, c i) • H))) := by
  rw [← circleIntegral_principal_parts s c w n hr hw hg, ← integral_circlePullback]
  refine tendsto_orderedProd_cartan H (Continuous.continuousOn ?_)
  have hγ : Continuous fun t : ℝ => circleMap z₀ r (2 * Real.pi * t) :=
    (continuous_circleMap z₀ r).comp (continuous_const.mul continuous_id)
  have hsph : ∀ t : ℝ, circleMap z₀ r (2 * Real.pi * t) ∈ sphere z₀ r := fun t =>
    circleMap_mem_sphere z₀ hr.le _
  unfold circlePullback
  beta_reduce
  refine Continuous.fun_const_smul (Continuous.fun_smul ?_ (Continuous.fun_add ?_ ?_)) _
  · simp only [deriv_circleMap]
    exact ((continuous_circleMap 0 r).comp (continuous_const.mul continuous_id)).mul
      continuous_const
  · exact hg.continuousOn_ball.comp_continuous hγ fun t => sphere_subset_closedBall (hsph t)
  · refine continuous_finset_sum _ fun i hi => continuous_const.mul ?_
    refine (hγ.sub continuous_const).zpow₀ _ fun t => Or.inl (sub_ne_zero.mpr fun h => ?_)
    have h1 := mem_ball.mp (hw i hi)
    beta_reduce at h
    rw [← h, mem_sphere.mp (hsph t)] at h1
    exact lt_irrefl _ h1

end QOU.Transcendental.BringsSurface
