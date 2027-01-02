import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Analytic.IsolatedZeros
import QOU.Transcendental.BringsSurface.IdentityTheorem

/-!
# Fixed points of a holomorphic self-map of a Riemann surface are isolated

Let `M` be a connected Hausdorff complex manifold of dimension one, and `f : M → M` holomorphic
with `f ≠ id`. Every point of `M` has a punctured neighbourhood with no fixed point of `f`, and
when `M` is compact `f` has finitely many fixed points (`fixedPoints_isolated_finite`).

In a chart at a fixed point `p`, `f` reads as a holomorphic `g` near `φ(p)` with `g(φ p) = φ p`,
and `g - id` is analytic, so it either vanishes near `φ(p)` or has no other zero near it. In the
first case `f` is the identity near `p`, hence everywhere by the identity theorem
(`QOU.RiemannSurface.IdentityTheorem.eq_id_of_eventuallyEq_id`), which `f ≠ id` excludes. So
every fixed point is isolated, and a point that is not fixed has a neighbourhood of points that
are not fixed, by continuity. On a compact `M` the fixed points form a closed discrete set, hence
a finite one.

Archimedean step: T3 fixedPoints_isolated_finite
-/

set_option autoImplicit false

noncomputable section

namespace QOU.BringsSurface.IsolatedFixedPoints

open Set Filter Function
open scoped Manifold Topology

universe u

variable {M : Type u} [TopologicalSpace M] [ChartedSpace ℂ M] [IsManifold 𝓘(ℂ) 1 M]

/-- **Isolated fixed points.** A holomorphic self-map `f ≠ id` of a connected Hausdorff Riemann
surface has isolated fixed points, and finitely many when the surface is compact. -/
theorem fixedPoints_isolated_finite [T2Space M] [ConnectedSpace M] {f : M → M}
    (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f) (hne : f ≠ id) :
    (∀ p : M, Filter.Eventually (fun x => f x ≠ x) (𝓝[≠] p)) ∧
      (CompactSpace M → (fixedPoints f).Finite) := by
  have hfc : Continuous f := hf.continuous
  -- the local dichotomy at a fixed point, read in a chart
  have local_ : ∀ p : M, f p = p → (∀ᶠ x in 𝓝 p, f x = x) ∨ (∀ᶠ x in 𝓝 p, x ≠ p → f x ≠ x) := by
    intro p hp
    set e := extChartAt 𝓘(ℂ) p with he
    set g : ℂ → ℂ := e ∘ f ∘ e.symm with hg
    have hsrc : e.source ∈ 𝓝 p := extChartAt_source_mem_nhds p
    have htgt : e.target ∈ 𝓝 (e p) := extChartAt_target_mem_nhds p
    have hsymm : Tendsto e.symm (𝓝 (e p)) (𝓝 p) := by
      have h := continuousAt_extChartAt_symm (I := 𝓘(ℂ)) p
      rwa [ContinuousAt, extChartAt_to_inv] at h
    have hfsrc : ∀ᶠ y in 𝓝 (e p), f (e.symm y) ∈ e.source := by
      have h : Tendsto (f ∘ e.symm) (𝓝 (e p)) (𝓝 p) := by
        have := (hfc.tendsto p).comp hsymm
        rwa [hp] at this
      exact h hsrc
    have hdiff : ∀ᶠ y in 𝓝 (e p), DifferentiableAt ℂ g y := by
      filter_upwards [htgt, hfsrc] with y hyt hyf
      have hys : e.symm y ∈ (chartAt ℂ p).source := by
        rw [← extChartAt_source 𝓘(ℂ) p]; exact e.map_target hyt
      have hyf' : f (e.symm y) ∈ (chartAt ℂ p).source := by
        rwa [← extChartAt_source 𝓘(ℂ) p]
      have h := (mdifferentiableAt_iff_of_mem_source hys hyf').1 (hf (e.symm y))
      rw [modelWithCornersSelf_coe, range_id, differentiableWithinAt_univ,
        e.right_inv hyt] at h
      exact h.2
    have han : AnalyticAt ℂ (fun y => g y - y) (e p) :=
      (Complex.analyticAt_iff_eventually_differentiableAt.2 hdiff).sub analyticAt_id
    have he_t : Tendsto e (𝓝 p) (𝓝 (e p)) := continuousAt_extChartAt p
    -- near `p`, `g (e x) = e (f x)`
    have hgx : ∀ᶠ x in 𝓝 p, x ∈ e.source ∧ f x ∈ e.source ∧ g (e x) = e (f x) := by
      have hfx : ∀ᶠ x in 𝓝 p, f x ∈ e.source := by
        have h := hfc.tendsto p; rw [hp] at h; exact h hsrc
      filter_upwards [hsrc, hfx] with x hx hfx'
      exact ⟨hx, hfx', by simp only [hg, comp_apply, e.left_inv hx]⟩
    rcases han.eventually_eq_zero_or_eventually_ne_zero with h0 | h1
    · left
      filter_upwards [hgx, he_t h0] with x ⟨hx, hfx, hgx'⟩ hx0
      have h2 : e (f x) = e x := by rw [← hgx']; exact sub_eq_zero.1 hx0
      exact e.injOn hfx hx h2
    · right
      have h1' : ∀ᶠ y in 𝓝 (e p), y ≠ e p → g y - y ≠ 0 := eventually_nhdsWithin_iff.1 h1
      filter_upwards [hgx, he_t h1'] with x ⟨hx, hfx, hgx'⟩ hx1 hxp hfxx
      have hne' : e x ≠ e p := fun h => hxp (e.injOn hx (mem_extChartAt_source p) h)
      apply hx1 hne'
      rw [hgx', hfxx, sub_self]
  have hiso : ∀ p : M, ∀ᶠ x in 𝓝[≠] p, f x ≠ x := by
    intro p
    by_cases hfp : f p = p
    · rcases local_ p hfp with h | h
      · exact (hne (QOU.RiemannSurface.IdentityTheorem.eq_id_of_eventuallyEq_id hf h)).elim
      · exact eventually_nhdsWithin_iff.2 (h.mono fun x hx hxp => hx hxp)
    · exact nhdsWithin_le_nhds ((isOpen_ne_fun hfc continuous_id).mem_nhds hfp)
  refine ⟨hiso, fun _ => ?_⟩
  have hclosed : IsClosed (fixedPoints f) := isClosed_eq hfc continuous_id
  refine hclosed.isCompact.finite (isDiscrete_iff_discreteTopology.2 (discreteTopology_subtype_iff.2 fun p _ => ?_))
  rw [inf_principal_eq_bot]
  exact (hiso p).mono fun x hx hxf => hx hxf

end QOU.BringsSurface.IsolatedFixedPoints
