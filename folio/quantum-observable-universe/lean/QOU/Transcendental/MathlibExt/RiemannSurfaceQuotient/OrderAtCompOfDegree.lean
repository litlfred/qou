/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.CoordFunComp
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.NotConst
import Mathlib.Analysis.Meromorphic.Order

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `orderAt_comp_of_degree`

Archimedean step: T3 `orderAt_comp_of_degree`
-/

open Filter Topology RiemannSurfaceField

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]
  [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] {π : X → Y}

/-- The orders of `f ∘ π` at `p`, if `π` has the degree `e` at `p`. -/
theorem orderAt_comp_of_degree (hπ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π) {p : X} (hp : Tendsto π (𝓝[≠] p) (𝓝[≠] (π p))) {e : ℕ} (he : 0 < e)
    {v : ℂ → ℂ} (hv : AnalyticAt ℂ v (chartAt ℂ p p)) (hv0 : v (chartAt ℂ p p) ≠ 0)
    (hev : ∀ᶠ z in 𝓝 (chartAt ℂ p p), chartMap π p z - chartMap π p (chartAt ℂ p p) = (z - chartAt ℂ p p) ^ e * v z)
    {f : Y → ℂ} (hf : MeroAt f (π p)) : orderAt (f ∘ π) p = e * orderAt f (π p) := by
  have ha := (analyticAt_chartMap hπ p).1
  have hc := (analyticAt_chartMap hπ p).2
  have hcomp : orderAt (f ∘ π) p = meromorphicOrderAt (coordFun (π p) f ∘ chartMap π p) (chartAt ℂ p p) :=
    (meromorphicOrderAt_congr ((coordFun_comp hπ.continuous f p).filter_mono nhdsWithin_le_nhds)).symm
  have hf' : MeromorphicAt (coordFun (π p) f) (chartMap π p (chartAt ℂ p p)) := by rw [hc]; exact hf
  have hm : MeromorphicAt (coordFun (π p) f ∘ chartMap π p) (chartAt ℂ p p) := hf'.comp_analyticAt ha
  have hpt : Tendsto (chartMap π p) (𝓝[≠] (chartAt ℂ p p)) (𝓝[≠] (chartMap π p (chartAt ℂ p p))) :=
    tendsto_nhdsWithin_iff.2 ⟨ha.continuousAt.tendsto.mono_left nhdsWithin_le_nhds,
      (((ha.sub analyticAt_const).eventually_eq_zero_or_eventually_ne_zero (f := fun w => chartMap π p w - chartMap π p (chartAt ℂ p p))).resolve_left
        fun h => not_const hπ hp (h.mono fun w hw => sub_eq_zero.1 hw)).mono fun w hw => sub_ne_zero.1 hw⟩
  rw [hcomp, orderAt, ← hc]
  rcases eq_or_ne (meromorphicOrderAt (coordFun (π p) f) (chartMap π p (chartAt ℂ p p))) ⊤ with h | h
  · rw [h, WithTop.mul_top (by rw [Ne, ← WithTop.coe_zero]; exact fun h1 => he.ne' (by exact_mod_cast h1))]
    exact meromorphicOrderAt_eq_top_iff.2 (hpt.eventually (meromorphicOrderAt_eq_top_iff.1 h))
  · obtain ⟨m, hm'⟩ := WithTop.ne_top_iff_exists.1 h
    obtain ⟨u, hu, hu0, heu⟩ := (meromorphicOrderAt_eq_int_iff hf').1 hm'.symm
    rw [← hm']
    refine (meromorphicOrderAt_eq_int_iff (n := e * m) hm).2 ⟨fun w => v w ^ m * u (chartMap π p w), ?_, ?_, ?_⟩
    · exact (hv.zpow hv0).mul (hu.comp ha)
    · exact mul_ne_zero (zpow_ne_zero _ hv0) hu0
    · filter_upwards [hpt.eventually heu, nhdsWithin_le_nhds hev] with w h1 h2
      rw [Function.comp_apply, h1, h2, smul_eq_mul, smul_eq_mul, mul_zpow, zpow_mul, zpow_natCast]
      exact mul_assoc _ _ _

end RiemannSurfaceQuotient
