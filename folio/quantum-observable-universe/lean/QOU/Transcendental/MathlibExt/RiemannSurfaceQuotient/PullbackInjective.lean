/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.AnalyticAtChartMap
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.CoeffCentre
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.CoeffPullback
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.EventuallyDerivNeZero
import QOU.Transcendental.MathlibExt.CompactSurface.Differential.CoeffAnalytic

set_option autoImplicit false

/-!
# The pullback of forms by a surjective map is injective

**Why.** If `q^* η = 0`, then the coefficient of `η` is zero at the images of all points near `p` where `q` is not branched. These
images fill a punctured neighbourhood of `q p`, and the coefficient is continuous.

Archimedean step: T3 `pullback_injective`
-/

open Filter Topology RiemannSurfaceQuotient

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace RiemannSurfaceField

variable {X Y : CompactRiemannSurface}

theorem pullback_injective {q : X.X → Y.X} (hq : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) q) (hsurj : Function.Surjective q)
    (hc : ∀ p, ¬ ∀ᶠ z in 𝓝 (chartAt ℂ p p), chartMap q p z = chartMap q p (chartAt ℂ p p))
    {η : ∀ y : Y.X, TangentSpace 𝓘(ℂ) y →L[ℂ] ℂ} (hη : η ∈ holomorphicForms Y) (h : pullback q η = 0) : η = 0 := by
  funext y
  obtain ⟨p, rfl⟩ := hsurj y
  obtain ⟨hQ, hQ0⟩ := analyticAt_chartMap hq p
  have ht : chartAt ℂ p p ∈ (chartAt ℂ p).target := (chartAt ℂ p).map_source (mem_chart_source ℂ p)
  have hp : (chartAt ℂ p).symm (chartAt ℂ p p) = p := (chartAt ℂ p).left_inv (mem_chart_source ℂ p)
  have h1 : ∀ᶠ z in 𝓝 (chartAt ℂ p p), z ∈ (chartAt ℂ p).target ∧ q ((chartAt ℂ p).symm z) ∈ (chartAt ℂ (q p)).source := by
    refine Eventually.and ((chartAt ℂ p).open_target.mem_nhds ht) ?_
    have h2 : ContinuousAt (fun z => q ((chartAt ℂ p).symm z)) (chartAt ℂ p p) :=
      (hq _).continuousAt.comp ((chartAt ℂ p).continuousAt_symm ht)
    refine h2.eventually ((chartAt ℂ (q p)).open_source.mem_nhds ?_)
    show q ((chartAt ℂ p).symm (chartAt ℂ p p)) ∈ _
    rw [hp]; exact mem_chart_source ℂ _
  have ha := CompactSurface.coeff_analytic hη (q p) ((chartAt ℂ (q p)).map_source (mem_chart_source ℂ (q p)))
  -- the coefficient of `η` after `q` is zero near `p`
  have h2 : ∀ᶠ z in 𝓝 (chartAt ℂ p p), coeff Y η (q p) (chartMap q p z) = 0 := by
    rw [← hQ0] at ha
    refine ((ha.comp hQ).frequently_eq_iff_eventually_eq analyticAt_const).1 (Eventually.frequently ?_)
    filter_upwards [eventually_deriv_ne_zero hQ (hc p), nhdsWithin_le_nhds h1] with z hz hz'
    have h3 := (coeff_pullback hq η hz'.1 hz'.2).2
    rw [h] at h3
    exact (mul_eq_zero.1 h3.symm).resolve_right hz
  have h3 := h2.self_of_nhds
  rw [hQ0, coeff_centre] at h3
  exact ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) h3

end RiemannSurfaceField
