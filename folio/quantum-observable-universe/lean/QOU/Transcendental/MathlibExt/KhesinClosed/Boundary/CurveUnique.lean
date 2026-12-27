import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldFlow.IsCurveHasDerivAt
import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldFlow.IsCurveFlow
import Mathlib.Analysis.ODE.Gronwall

/-!
# Integral curves are unique, with or without boundary

`curve_eq_of_smooth`: two integral curves of a `C¹` field that agree at one time agree at all
times. Unlike `curve_eq`, no point need be interior. Near any point, in the chart at that point,
the field's coordinates are Lipschitz on a small closed ball cut by the model range, which is
convex and compact, and both curves stay in it for a while; Gronwall's inequality then gives
local agreement. `flow_add_of_smooth` is the group law of a flow.

Archimedean step: T2 Gronwall uniqueness
-/

set_option autoImplicit false
open Set Filter Topology
open scoped Manifold ContDiff NNReal
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The field's coordinates are Lipschitz on a small ball cut by the range, inside the target. -/
lemma exists_lipschitz_coord {ξ : Field I M} (hξ : SmoothField 1 ξ) (x₀ : M) {v : E3}
    (hv : v ∈ (extChartAt I x₀).target) : ∃ (ρ : ℝ) (C : ℝ≥0), 0 < ρ ∧
      Metric.closedBall v ρ ∩ range I ⊆ (extChartAt I x₀).target ∧
      LipschitzOnWith C (coord ξ x₀) (Metric.closedBall v ρ ∩ range I) := by
  set T := (extChartAt I x₀).target
  obtain ⟨r, hr, hrt⟩ := Metric.mem_nhdsWithin_iff.1
    (extChartAt_target_mem_nhdsWithin' (I := I) ((extChartAt I x₀).map_target hv))
  rw [(extChartAt I x₀).right_inv hv] at hrt
  set S := Metric.closedBall v (r / 2) ∩ range I
  have hST : S ⊆ T := fun u hu =>
    hrt ⟨Metric.closedBall_subset_ball (by linarith) hu.1, hu.2⟩
  have hd := (hξ x₀).continuousOn_fderivWithin (uniqueDiffOn_extChartAt_target x₀) le_rfl
  obtain ⟨D, hD⟩ := ((isCompact_closedBall v (r / 2)).inter_right I.isClosed_range)
    |>.exists_bound_of_continuousOn (hd.mono hST)
  refine ⟨r / 2, ⟨D, (norm_nonneg _).trans (hD v ⟨Metric.mem_closedBall_self (by linarith),
    extChartAt_target_subset_range x₀ hv⟩)⟩, by linarith, hST, ?_⟩
  refine Convex.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
    (f' := fderivWithin ℝ (coord ξ x₀) T) (fun u hu => ?_) (fun u hu => ?_)
    ((convex_closedBall v _).inter I.convex_range)
  · exact (((hξ x₀).differentiableOn le_rfl u (hST hu)).hasFDerivWithinAt).mono hST
  · rw [← NNReal.coe_le_coe, coe_nnnorm]; exact hD u hu

/-- **Integral curves are unique**, also through boundary points. -/
theorem curve_eq_of_smooth [T2Space M] {ξ : Field I M} (hξ : SmoothField 1 ξ) {c d : ℝ → M}
    (hc : IsCurve ξ c) (hd : IsCurve ξ d) {t₀ : ℝ} (h0 : c t₀ = d t₀) : c = d := by
  have hcl : IsClosed {t | c t = d t} := isClosed_eq hc.continuous hd.continuous
  have ho : IsOpen {t | c t = d t} := by
    rw [isOpen_iff_mem_nhds]
    intro t ht
    have ht' : c t = d t := ht
    set e := extChartAt I (c t)
    have hs : c t ∈ e.source := mem_extChartAt_source (c t)
    obtain ⟨ρ, C, hρ, -, hL⟩ := exists_lipschitz_coord hξ (c t) (e.map_source hs)
    have near : ∀ {a : ℝ → M}, IsCurve ξ a → a t = c t →
        ∀ᶠ s in 𝓝 t, HasDerivAt (fun s => e (a s)) (coord ξ (c t) (e (a s))) s ∧
          e (a s) ∈ Metric.closedBall (e (c t)) ρ ∩ range I := by
      intro a ha hat
      have hsrc : ∀ᶠ s in 𝓝 t, a s ∈ e.source :=
        ha.continuous.continuousAt.preimage_mem_nhds
          ((isOpen_extChartAt_source (c t)).mem_nhds (by rw [hat]; exact hs))
      have hcont : ContinuousAt (fun s => e (a s)) t :=
        (ha.hasDerivAt (by rw [hat]; exact hs)).continuousAt
      have hball : ∀ᶠ s in 𝓝 t, e (a s) ∈ Metric.closedBall (e (c t)) ρ :=
        hcont.preimage_mem_nhds (by rw [hat]; exact Metric.closedBall_mem_nhds _ hρ)
      filter_upwards [hsrc, hball] with s h1 h2
      exact ⟨ha.hasDerivAt h1, h2, extChartAt_target_subset_range (c t) (e.map_source h1)⟩
    have heq := ODE_solution_unique_of_eventually (v := fun _ => coord ξ (c t))
      (s := fun _ => Metric.closedBall (e (c t)) ρ ∩ range I) (K := C)
      (Eventually.of_forall fun _ => hL) (near hc rfl) (near hd ht'.symm) (by simp only [ht'])
    have hsc : ∀ᶠ s in 𝓝 t, c s ∈ e.source :=
      hc.continuous.continuousAt.preimage_mem_nhds ((isOpen_extChartAt_source (c t)).mem_nhds hs)
    have hsd : ∀ᶠ s in 𝓝 t, d s ∈ e.source :=
      hd.continuous.continuousAt.preimage_mem_nhds
        ((isOpen_extChartAt_source (c t)).mem_nhds (by rw [← ht']; exact hs))
    filter_upwards [heq, hsc, hsd] with s a b b'
    exact e.injOn b b' a
  have := IsClopen.eq_univ ⟨hcl, ho⟩ ⟨t₀, h0⟩
  funext t
  exact (this ▸ mem_univ t : t ∈ {t | c t = d t})

/-- **The group law of a flow**, also on a manifold with boundary. -/
theorem flow_add_of_smooth [T2Space M] {ξ : Field I M} (hξ : SmoothField 1 ξ) {g : ℝ → M → M}
    (hg : IsFlow ξ g) (s t : ℝ) (x : M) : g (s + t) x = g s (g t x) := by
  have h1 : IsCurve ξ fun r => g (r + t) x := fun r => by
    have h2 : HasMFDerivAt 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun r : ℝ => r + t) r (ContinuousLinearMap.id ℝ ℝ) :=
      ((hasFDerivAt_id r).add_const t).hasMFDerivAt
    exact (hg.deriv x (r + t)).comp r h2
  exact congrFun (curve_eq_of_smooth hξ h1 (isCurve_flow hg (g t x)) (t₀ := 0)
    (by simp [hg.zero])) s

end MathlibExt.KhesinClosed
