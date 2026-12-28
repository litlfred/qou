import QOU.Transcendental.MathlibExt.FormPrimitive.ExistsLift
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Complex.Convex
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# A function that is locally constant modulo a group near a puncture

A punctured disc is connected: it is the image of a half-plane under `z ↦ c + exp z`. So a function on a
surface that is locally constant modulo a group on a punctured neighbourhood of a point is constant modulo the
group near that point.

Archimedean step: T2 `exists_eventually_sub_mem`
-/

set_option autoImplicit false
open Filter Topology
open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem exists_eventually_sub_mem {Λ : AddSubgroup ℂ} {g : X → ℂ} {p : X}
    (h : ∀ᶠ q in 𝓝[≠] p, ∀ᶠ x in 𝓝 q, g x - g q ∈ Λ) : ∃ c, ∀ᶠ x in 𝓝[≠] p, g x - c ∈ Λ := by
  set e := chartAt ℂ p with he
  have hp : p ∈ e.source := mem_chart_source ℂ p
  have hs : Tendsto e.symm (𝓝 (e p)) (𝓝 p) := by
    have := (e.continuousAt_symm (e.map_source hp)).tendsto
    rwa [e.left_inv hp] at this
  rw [eventually_nhdsWithin_iff] at h
  obtain ⟨r, hr, hb⟩ := Metric.eventually_nhds_iff_ball.1
    ((hs.eventually h).and (e.open_target.mem_nhds (e.map_source hp)))
  let H := {z : ℂ // z.re < Real.log r}
  haveI : PreconnectedSpace H :=
    isPreconnected_iff_preconnectedSpace.1 (convex_halfSpace_re_lt (Real.log r)).isPreconnected
  have hball : ∀ z : H, e p + Complex.exp z.1 ∈ Metric.ball (e p) r := fun z => by
    rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, Complex.norm_exp]
    exact (Real.lt_log_iff_exp_lt hr).1 z.2
  let γ : H → X := fun z => e.symm (e p + Complex.exp z.1)
  have hγ : Continuous γ := continuous_iff_continuousAt.2 fun z =>
    (e.continuousAt_symm (hb _ (hball z)).2).comp (f := fun z : H => e p + Complex.exp z.1)
      (by fun_prop)
  have hγp : ∀ z, γ z ≠ p := fun z h0 => by
    have h1 := congrArg e h0
    simp only [γ, e.right_inv (hb _ (hball z)).2] at h1
    exact Complex.exp_ne_zero z.1 (by linear_combination h1)
  have hc : IsLocallyConstant fun z : H => ((g (γ z) : ℂ) : ℂ ⧸ Λ) :=
    (IsLocallyConstant.iff_eventually_eq _).2 fun z => by
      filter_upwards [hγ.continuousAt.eventually ((hb _ (hball z)).1 (hγp z))] with w hw
      rw [eq_comm, QuotientAddGroup.eq]
      rwa [neg_add_eq_sub]
  let z₀ : H := ⟨((Real.log r - 1 : ℝ) : ℂ), by simp⟩
  refine ⟨g (γ z₀), ?_⟩
  rw [eventually_nhdsWithin_iff]
  filter_upwards [e.open_source.mem_nhds hp,
    (e.continuousAt hp).eventually (Metric.ball_mem_nhds (e p) hr)] with x hx hx1 hxp
  have h0 : e x - e p ≠ 0 := sub_ne_zero.2 fun h0 => hxp (e.injOn hx hp h0)
  have h1 : (Complex.log (e x - e p)).re < Real.log r := by
    rw [Complex.log_re]
    refine Real.log_lt_log (norm_pos_iff.2 h0) ?_
    rwa [← dist_eq_norm]
  have h2 := hc.apply_eq_of_preconnectedSpace z₀ ⟨_, h1⟩
  rw [QuotientAddGroup.eq, neg_add_eq_sub] at h2
  have h3 : γ ⟨_, h1⟩ = x := by
    simp only [γ]
    rw [Complex.exp_log h0, add_sub_cancel, e.left_inv hx]
  rwa [h3] at h2

end MathlibExt.FormPrimitive
