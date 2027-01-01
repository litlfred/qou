import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.OfAut
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.InChart
import QOU.Transcendental.MathlibExt.InvariantFrames.ConnectionNatural
import QOU.Transcendental.MathlibExt.InvariantFrames.ExistsConnection

/-!
# The geometry of a nearly Kähler 6-manifold in a chart

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap`. The metric and the
almost complex structure are smooth on the whole chart, by comparison with the chart at each point.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.exists_chartGeometry`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.InvariantFrames

/-- **The metric and the almost complex structure are smooth on each chart.** -/
theorem exists_chartGeometry {M : Type} [TopologicalSpace M] [ChartedSpace E6 M]
    [IsManifold 𝓘(ℝ, E6) ∞ M] (S : NKStructure M) (x : M) :
    ∃ Γ, Geometry (chartAt E6 x).target (metricAt S x) (endoAt S x) Γ := by
  have hT := (chartAt E6 x).open_target
  have pos : ∀ u ∈ (chartAt E6 x).target, ∀ v, v ≠ 0 → 0 < metricAt S x u v v := by
    intro u hu v h
    refine S.g_pos _ _ fun h2 => h ?_
    have h3 := DFunLike.congr_fun ((mdiff_chart x).comp_symm_deriv hu) v
    refine h3.symm.trans ?_
    exact (congrArg (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) ((chartAt E6 x).symm u) :
      E6 →L[ℝ] E6) h2).trans (map_zero _)
  -- the two charts at a point
  have key (u₀ : E6) (hu : u₀ ∈ (chartAt E6 x).target) :
      ContDiffAt ℝ ∞ (metricAt S x) u₀ ∧ ContDiffAt ℝ ∞ (endoAt S x) u₀ := by
    let z := (chartAt E6 x).symm u₀
    have hz : z ∈ (chartAt E6 x).source := (chartAt E6 x).map_target hu
    have hzu : chartAt E6 x z = u₀ := (chartAt E6 x).right_inv hu
    have hid : IsNKHomothetyNear S S 1 1 id z := isNKHomothetyNear_iff.mpr
      ⟨contMDiff_id, fun x v w => by rw [mfderiv_id]; rfl, fun x v => by rw [mfderiv_id]; rfl⟩ z
    have h1 := hid.in_chart (y := x) (x := z) hz (mem_chart_source E6 z)
    rw [hzu] at h1
    have h0 : inChart x z id u₀ = chartAt E6 z z := rfl
    set τ := inChart x z id with hτ
    have sm := h1.self_of_nhds.2.2.1
    have c1 : ContDiffAt ℝ ∞ (fun u => fderiv ℝ τ u) u₀ := sm.fderiv_right (m := ∞) (by simp)
    have inj : ∀ᶠ u in 𝓝 u₀, (fderiv ℝ τ u).IsInvertible := by
      filter_upwards [h1] with u h2
      obtain ⟨k1, -, -, k2, -⟩ := h2
      have h3 : Function.Injective (fderiv ℝ τ u).toLinearMap := by
        refine (injective_iff_map_eq_zero _).mpr fun v hv => ?_
        by_contra h
        have h4 := pos u k1 v h
        have h5 : fderiv ℝ τ u v = 0 := hv
        rw [← one_mul (metricAt S x u v v), ← k2, h5, map_zero] at h4
        exact lt_irrefl _ h4
      exact ⟨(LinearEquiv.ofInjectiveEndo _ h3).toContinuousLinearEquiv,
        ContinuousLinearMap.ext fun _ => rfl⟩
    constructor
    · have h2 : ContDiffAt ℝ ∞ (fun u => metricAt S z (τ u)) u₀ :=
        ContDiffAt.comp (g := metricAt S z) (f := τ) u₀
          (by rw [h0]; exact contDiffAt_metricAt S z) sm
      refine contDiffAt_clm_of_apply fun v => contDiffAt_clm_of_apply fun w => ?_
      refine ((h2.clm_apply (c1.clm_apply (contDiffAt_const (c := v)))).clm_apply
        (c1.clm_apply (contDiffAt_const (c := w)))).congr_of_eventuallyEq ?_
      filter_upwards [h1] with u h3
      exact ((h3.2.2.2.1 v w).trans (one_mul _)).symm
    · have h2 : ContDiffAt ℝ ∞ (fun u => endoAt S z (τ u)) u₀ :=
        ContDiffAt.comp (g := endoAt S z) (f := τ) u₀
          (by rw [h0]; exact contDiffAt_endoAt S z) sm
      have h3 : ContDiffAt ℝ ∞ (fun u => (fderiv ℝ τ u).inverse) u₀ := by
        obtain ⟨e, he⟩ := inj.self_of_nhds
        have := contDiffAt_map_inverse (𝕜 := ℝ) (n := ∞) e
        rw [he] at this
        exact ContDiffAt.comp u₀ this c1
      refine contDiffAt_clm_of_apply fun v => ?_
      refine (h3.clm_apply (h2.clm_apply (c1.clm_apply
        (contDiffAt_const (c := v))))).congr_of_eventuallyEq ?_
      filter_upwards [h1, inj] with u h4 h5
      obtain ⟨e, he⟩ := h5
      have h6 := h4.2.2.2.2.1 v
      rw [one_smul] at h6
      rw [← h6, ← he, ContinuousLinearMap.inverse_equiv]
      exact (e.symm_apply_apply _).symm
  have hg : ContDiffOn ℝ ∞ (metricAt S x) (chartAt E6 x).target :=
    fun u hu => (key u hu).1.contDiffWithinAt
  obtain ⟨Γ, h1, h2⟩ := exists_connection hT hg (fun u _ => metricAt_symm S x u) pos
  exact ⟨Γ, hT, hg, fun u hu => (key u hu).2.contDiffWithinAt, h1, fun u _ => metricAt_symm S x u,
    pos, fun u hu => (h2 u hu).1, fun u hu => (h2 u hu).2⟩

end QOU.Eightfold.ButruilleNK
