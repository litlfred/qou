/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.AnalyticAtChartMap
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.CoeffCentre
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.DerivChartNeZeroIff
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.ExistsFormExtension
import QOU.Transcendental.MathlibExt.CompactSurface.Differential.CoeffAnalytic

set_option autoImplicit false

/-!
# An invariant holomorphic form comes from the quotient

Let `q : X → Y` be a holomorphic map of compact Riemann surfaces, onto and not constant near any point. Let `ω` be a holomorphic form
on `X`. Suppose that any two points of a fibre of `q` are exchanged by a holomorphic map `h` with `q ∘ h = q` and `h^* ω = ω`. Then
`ω = q^* η` for a holomorphic form `η` on `Y`.

**Why.** Where `q` is not branched, `η` is `ω` divided by the derivative of `q`, and the invariance of `ω` shows that the choice of
the point in the fibre does not matter. At the other points `η` extends (`exists_form_extension`).

Archimedean step: T3 `exists_descent_form`
-/

open Filter Topology RiemannSurfaceQuotient

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace RiemannSurfaceField

variable {X Y : CompactRiemannSurface}

theorem exists_descent_form {q : X.X → Y.X} (hq : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) q) (hsurj : Function.Surjective q)
    (hc : ∀ p, ¬ ∀ᶠ z in 𝓝 (chartAt ℂ p p), chartMap q p z = chartMap q p (chartAt ℂ p p))
    {ω : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} (hω : ω ∈ holomorphicForms X)
    (hinv : ∀ p p', q p = q p' → ∃ h : X.X → X.X, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) h ∧ q ∘ h = q ∧ h p = p' ∧ pullback h ω = ω) :
    ∃ η ∈ holomorphicForms Y, pullback q η = ω := by
  choose s hs using hsurj
  let a : X.X → ℂ := fun p => (ω p : ℂ →L[ℂ] ℂ) (1 : ℂ)
  let η₀ : ∀ y : Y.X, TangentSpace 𝓘(ℂ) y →L[ℂ] ℂ := fun y => ((a (s y) / slope q (s y)) • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ)
  have lin : ∀ (T : ℂ →L[ℂ] ℂ) (c : ℂ), T c = T 1 * c := fun T c => by
    have := T.map_smul c 1
    rwa [smul_eq_mul, mul_one, smul_eq_mul, mul_comm] at this
  -- a map that preserves the fibres changes `ω` and the derivative of `q` by the same factor
  have hfac : ∀ p p', q p = q p' → ∃ c : ℂ, a p = a p' * c ∧ slope q p = slope q p' * c := fun p p' hpp => by
    obtain ⟨h, h1, h2, rfl, h4⟩ := hinv p p' hpp
    refine ⟨slope h p, ?_, ?_⟩
    · have h5 : (ω (h p) : ℂ →L[ℂ] ℂ) (slope h p) = a p :=
        congrArg (fun T : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ => (T p : ℂ →L[ℂ] ℂ) (1 : ℂ)) h4
      exact h5.symm.trans (lin _ _)
    · have h5 : mfderiv 𝓘(ℂ) 𝓘(ℂ) (q ∘ h) p = (mfderiv 𝓘(ℂ) 𝓘(ℂ) q (h p)).comp (mfderiv 𝓘(ℂ) 𝓘(ℂ) h p) :=
        mfderiv_comp p (hq _) (h1 p)
      rw [h2] at h5
      exact (congrArg (fun T : ℂ →L[ℂ] ℂ => T (1 : ℂ)) h5).trans (lin (mfderiv 𝓘(ℂ) 𝓘(ℂ) q (h p)) _)
  have hη₀ : ∀ p, slope q p ≠ 0 → pullback q η₀ p = ω p := fun p hp => by
    obtain ⟨c, h1, h2⟩ := hfac p (s (q p)) (hs _).symm
    refine ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) ?_
    show a (s (q p)) / slope q (s (q p)) * slope q p = a p
    have h3 : slope q (s (q p)) ≠ 0 := fun e => hp (by rw [h2, e, zero_mul])
    rw [h1, h2, ← mul_assoc, div_mul_cancel₀ _ h3]
  have htar : ∀ p : X.X, chartAt ℂ p p ∈ (chartAt ℂ p).target := fun p => (chartAt ℂ p).map_source (mem_chart_source ℂ p)
  have hinvp : ∀ p : X.X, (chartAt ℂ p).symm (chartAt ℂ p p) = p := fun p => (chartAt ℂ p).left_inv (mem_chart_source ℂ p)
  -- near a point the chart of `X` stays in the chart of `Y`
  have hnear : ∀ p : X.X, ∀ᶠ z in 𝓝 (chartAt ℂ p p), z ∈ (chartAt ℂ p).target ∧
      q ((chartAt ℂ p).symm z) ∈ (chartAt ℂ (q p)).source := fun p => by
    refine Eventually.and ((chartAt ℂ p).open_target.mem_nhds (htar p)) ?_
    have h1 : ContinuousAt (fun z => q ((chartAt ℂ p).symm z)) (chartAt ℂ p p) :=
      (hq _).continuousAt.comp ((chartAt ℂ p).continuousAt_symm (htar p))
    refine h1.eventually ((chartAt ℂ (q p)).open_source.mem_nhds ?_)
    show q ((chartAt ℂ p).symm (chartAt ℂ p p)) ∈ _
    rw [hinvp]; exact mem_chart_source ℂ _
  have hrel : ∀ p : X.X, ∀ᶠ z in 𝓝 (chartAt ℂ p p), deriv (chartMap q p) z ≠ 0 →
      coeff Y η₀ (q p) (chartMap q p z) * deriv (chartMap q p) z = coeff X ω p z := fun p => by
    filter_upwards [hnear p] with z hz hd
    refine (coeff_pullback hq η₀ hz.1 hz.2).2.symm.trans ?_
    have h1 := hη₀ _ ((deriv_chart_ne_zero_iff hq hz.1 hz.2).1 hd)
    exact congrArg (fun T : ℂ →L[ℂ] ℂ => T (mfderiv 𝓘(ℂ) 𝓘(ℂ) (chartAt ℂ p).symm z (1 : ℂ))) h1
  -- the extension at each point of `Y`
  have hext : ∀ y : Y.X, ∃ g : ℂ → ℂ, AnalyticAt ℂ g (chartAt ℂ y y) ∧ (∀ᶠ w in 𝓝[≠] (chartAt ℂ y y), coeff Y η₀ y w = g w) ∧
      g (chartAt ℂ y y) * slope q (s y) = a (s y) ∧ (slope q (s y) ≠ 0 → g (chartAt ℂ y y) = coeff Y η₀ y (chartAt ℂ y y)) := fun y => by
    obtain ⟨hQ, hQ0⟩ := analyticAt_chartMap hq (s y)
    obtain ⟨g, h1, h2, h3⟩ := exists_form_extension hQ (CompactSurface.coeff_analytic hω (s y) (htar _)) (hc _) (g := coeff Y η₀ (q (s y))) (by
      filter_upwards [eventually_deriv_ne_zero hQ (hc _), nhdsWithin_le_nhds (hrel (s y))] with z h4 h5 using h5 h4)
    have h6 := h3.self_of_nhds
    rw [coeff_centre] at h6
    have h7 := (hrel (s y)).self_of_nhds
    rw [coeff_centre] at h7
    have h8 : deriv (chartMap q (s y)) (chartAt ℂ (s y) (s y)) = slope q (s y) := by
      have h9 := (coeff_pullback hq (fun _ => ContinuousLinearMap.id ℂ ℂ) (hnear (s y)).self_of_nhds.1 (hnear (s y)).self_of_nhds.2).2
      have e : chartAt ℂ (q (s y)) (q ((chartAt ℂ (s y)).symm (chartAt ℂ (s y) (s y)))) = chartAt ℂ (q (s y)) (q (s y)) := by rw [hinvp]
      rw [coeff_centre, e, coeff_centre (X := Y) (fun _ => ContinuousLinearMap.id ℂ ℂ) (q (s y))] at h9
      have h10 : slope q (s y) = 1 * deriv (chartMap q (s y)) (chartAt ℂ (s y) (s y)) := h9
      rw [h10, one_mul]
    rw [hQ0, h8] at h6 h7
    rw [hQ0] at h1 h2
    rw [hs] at h1 h2 h6 h7
    exact ⟨g, h1, h2, h6, fun h => mul_right_cancel₀ h (h6.trans (h7 h).symm)⟩
  choose g hg1 hg2 hg3 hg4 using hext
  let η : ∀ y : Y.X, TangentSpace 𝓘(ℂ) y →L[ℂ] ℂ := fun y => (g y (chartAt ℂ y y) • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ)
  have hη1 : ∀ y, (η y : ℂ →L[ℂ] ℂ) (1 : ℂ) = g y (chartAt ℂ y y) := fun y => mul_one _
  have hηη : ∀ p, slope q p ≠ 0 → η (q p) = η₀ (q p) := fun p hp => by
    obtain ⟨c, -, h2⟩ := hfac p (s (q p)) (hs _).symm
    refine ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) ((hη1 _).trans ?_)
    rw [hg4 _ fun e => hp (by rw [h2, e, zero_mul]), coeff_centre]
    rfl
  -- the coefficient of `η` near each point is the extension
  have hcoeff : ∀ y : Y.X, coeff Y η y =ᶠ[𝓝 (chartAt ℂ y y)] g y := fun y => by
    obtain ⟨hQ, hQ0⟩ := analyticAt_chartMap hq (s y)
    have h1 : ∀ᶠ z in 𝓝 (chartAt ℂ (s y) (s y)), z ≠ chartAt ℂ (s y) (s y) → deriv (chartMap q (s y)) z ≠ 0 :=
      eventually_nhdsWithin_iff.1 (eventually_deriv_ne_zero hQ (hc _))
    have h2 := hQ.eventually_constant_or_nhds_le_map_nhds.resolve_left (hc _)
    have h3 : ∀ᶠ w in 𝓝 (chartMap q (s y) (chartAt ℂ (s y) (s y))), w ∈ chartMap q (s y) '' {z | (z ≠ chartAt ℂ (s y) (s y) →
        deriv (chartMap q (s y)) z ≠ 0) ∧ z ∈ (chartAt ℂ (s y)).target ∧ q ((chartAt ℂ (s y)).symm z) ∈ (chartAt ℂ (q (s y))).source} :=
      h2 (image_mem_map (h1.and (hnear (s y))))
    have e0 : chartAt ℂ (q (s y)) (q (s y)) = chartAt ℂ y y := by rw [hs]
    rw [hQ0, e0] at h3
    filter_upwards [h3, eventually_nhdsWithin_iff.1 (hg2 y)] with w h4 h5
    by_cases hw : w = chartAt ℂ y y
    · rw [hw, coeff_centre]; exact hη1 y
    · rw [← h5 hw]
      obtain ⟨z, ⟨h6, h7, h8⟩, rfl⟩ := h4
      have h9 : z ≠ chartAt ℂ (s y) (s y) := fun e => hw (by rw [e, hQ0, hs])
      have h10 := (deriv_chart_ne_zero_iff hq h7 h8).1 (h6 h9)
      have h11 : (chartAt ℂ y).symm (chartMap q (s y) z) = q ((chartAt ℂ (s y)).symm z) := by
        have e1 : chartAt ℂ y = chartAt ℂ (q (s y)) := by rw [hs]
        rw [e1]
        exact (chartAt ℂ (q (s y))).left_inv h8
      have h12 := hηη _ h10
      rw [← h11] at h12
      exact congrArg (fun T : ℂ →L[ℂ] ℂ => T (mfderiv 𝓘(ℂ) 𝓘(ℂ) (chartAt ℂ y).symm (chartMap q (s y) z) (1 : ℂ))) h12
  refine ⟨η, fun x₀ u hu => ?_, funext fun p => ?_⟩
  · refine DifferentiableAt.differentiableWithinAt ?_
    set y := (chartAt ℂ x₀).symm u with hy
    have hid : pullback (id : Y.X → Y.X) η = η := funext fun x => by
      refine ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) ?_
      show (η x : ℂ →L[ℂ] ℂ) (mfderiv 𝓘(ℂ) 𝓘(ℂ) (id : Y.X → Y.X) x (1 : ℂ)) = _
      rw [mfderiv_id]; rfl
    have h1 : ∀ᶠ z in 𝓝 u, z ∈ (chartAt ℂ x₀).target ∧ (chartAt ℂ x₀).symm z ∈ (chartAt ℂ y).source :=
      Eventually.and ((chartAt ℂ x₀).open_target.mem_nhds hu)
        (((chartAt ℂ x₀).continuousAt_symm hu).eventually ((chartAt ℂ y).open_source.mem_nhds (mem_chart_source ℂ y)))
    have hC : AnalyticAt ℂ (CompactSurface.change Y x₀ y) u :=
      Complex.analyticAt_iff_eventually_differentiableAt.2 (h1.mono fun z hz => CompactSurface.change_differentiableAt hz.1 hz.2)
    have h2 : coeff Y η x₀ =ᶠ[𝓝 u] fun z => g y (CompactSurface.change Y x₀ y z) * deriv (CompactSurface.change Y x₀ y) z := by
      filter_upwards [h1, hC.continuousAt.eventually (hcoeff y)] with z hz hz'
      have h3 := (coeff_pullback (q := (id : Y.X → Y.X)) mdifferentiable_id η hz.1 hz.2).2
      rw [hid] at h3
      exact h3.trans (congrArg (· * deriv (CompactSurface.change Y x₀ y) z) hz')
    refine DifferentiableAt.congr_of_eventuallyEq ?_ h2
    exact ((hg1 y).differentiableAt.comp u hC.differentiableAt).mul hC.deriv.differentiableAt
  · refine ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) ?_
    show g (q p) (chartAt ℂ (q p) (q p)) * slope q p = a p
    obtain ⟨c, h1, h2⟩ := hfac p (s (q p)) (hs _).symm
    rw [h1, h2, ← mul_assoc, hg3]

end RiemannSurfaceField
