import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.HomothetyInChart

/-!
# A local homothety of nearly Kähler 6-manifolds in any two charts

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap`. The charts are any
charts that contain the point and its image.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.IsNKHomothetyNear.in_chart`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

variable {N M : Type} [TopologicalSpace N] [ChartedSpace E6 N] [TopologicalSpace M]
  [ChartedSpace E6 M]

/-- The map `f` in the charts at `y` and `x`. -/
noncomputable def inChart (y : N) (x : M) (f : N → M) : E6 → E6 :=
  chartAt E6 x ∘ f ∘ (chartAt E6 y).symm

/-- **A local homothety in any two charts**, with its action on the metric and on `J`. -/
theorem IsNKHomothetyNear.in_chart [IsManifold 𝓘(ℝ, E6) ∞ N] [IsManifold 𝓘(ℝ, E6) ∞ M]
    {SN : NKStructure N} {SM : NKStructure M} {c s : ℝ} {f : N → M} {y z : N} {x : M}
    (hf : IsNKHomothetyNear SN SM c s f z) (hz : z ∈ (chartAt E6 y).source)
    (hx : f z ∈ (chartAt E6 x).source) :
    ∀ᶠ u in 𝓝 (chartAt E6 y z), u ∈ (chartAt E6 y).target ∧
      f ((chartAt E6 y).symm u) ∈ (chartAt E6 x).source ∧
      ContDiffAt ℝ ∞ (inChart y x f) u ∧
      (∀ v w, metricAt SM x (inChart y x f u) (fderiv ℝ (inChart y x f) u v)
        (fderiv ℝ (inChart y x f) u w) = c * metricAt SN y u v w) ∧
      (∀ v, fderiv ℝ (inChart y x f) u (endoAt SN y u v) =
        s • endoAt SM x (inChart y x f u) (fderiv ℝ (inChart y x f) u v)) ∧
      ∀ v, dChartSymm x (inChart y x f u) (fderiv ℝ (inChart y x f) u v) =
        mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f ((chartAt E6 y).symm u) (dChartSymm y u v) := by
  have hzt := (chartAt E6 y).map_source hz
  have ht : Tendsto (chartAt E6 y).symm (𝓝 (chartAt E6 y z)) (𝓝 z) := by
    simpa only [(chartAt E6 y).left_inv hz] using ((chartAt E6 y).symm.continuousAt hzt).tendsto
  filter_upwards [(chartAt E6 y).open_target.mem_nhds hzt, ht.eventually hf,
    ht.eventually (hf.self_of_nhds.1.continuousAt.eventually_mem
      ((chartAt E6 x).open_source.mem_nhds hx))] with u h1 h2 h3
  obtain ⟨k1, k2, k3⟩ := h2
  have hs : ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ (chartAt E6 y).symm u :=
    contMDiffOn_chart_symm.contMDiffAt ((chartAt E6 y).open_target.mem_nhds h1)
  have hc : ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ (chartAt E6 x) (f ((chartAt E6 y).symm u)) :=
    contMDiffOn_chart.contMDiffAt ((chartAt E6 x).open_source.mem_nhds h3)
  have d1 : HasMFDerivAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 y).symm u (dChartSymm y u) :=
    ((mdiff_chart y).mdifferentiableAt_symm h1).hasMFDerivAt
  have d2 := (k1.mdifferentiableAt (by simp)).hasMFDerivAt
  have d3 := ((mdiff_chart x).mdifferentiableAt h3).hasMFDerivAt
  have key : ∀ A B C : E6 →L[ℝ] E6, HasFDerivAt (inChart y x f) (A.comp (B.comp C)) u →
      fderiv ℝ (inChart y x f) u = A.comp (B.comp C) := fun _ _ _ h => h.fderiv
  have d4 := key _ _ _ (hasMFDerivAt_iff_hasFDerivAt.mp (d3.comp u (d2.comp u d1)))
  have e (v : E6) : dChartSymm x (inChart y x f u) (fderiv ℝ (inChart y x f) u v) =
      mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f ((chartAt E6 y).symm u) (dChartSymm y u v) := by
    rw [d4]
    exact dChartSymm_mfderiv h3 _
  have e0 : (chartAt E6 x).symm (inChart y x f u) = f ((chartAt E6 y).symm u) :=
    (chartAt E6 x).left_inv h3
  have e1 (v : E6) : dChartSymm y u (endoAt SN y u v) =
      SN.J ((chartAt E6 y).symm u) (dChartSymm y u v) := by
    have := dChartSymm_mfderiv (x := y) ((chartAt E6 y).map_target h1)
      (SN.J ((chartAt E6 y).symm u) (dChartSymm y u v))
    rwa [(chartAt E6 y).right_inv h1] at this
  refine ⟨h1, h3, (ContMDiffAt.comp u hc (ContMDiffAt.comp u k1 hs)).contDiffAt,
    fun v w => ?_, fun v => ?_, e⟩
  · change SM.g ((chartAt E6 x).symm (inChart y x f u)) (dChartSymm x _ _) (dChartSymm x _ _) = _
    rw [e0, e, e]
    exact k2 _ _
  · have e2 : fderiv ℝ (inChart y x f) u (endoAt SN y u v) =
        (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) (f ((chartAt E6 y).symm u)) : E6 →L[ℝ] E6)
          (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f ((chartAt E6 y).symm u)
            (dChartSymm y u (endoAt SN y u v))) := by rw [d4]; rfl
    have e3 : endoAt SM x (inChart y x f u) (fderiv ℝ (inChart y x f) u v) =
        (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) ((chartAt E6 x).symm (inChart y x f u)) :
          E6 →L[ℝ] E6) (SM.J ((chartAt E6 x).symm (inChart y x f u)) (dChartSymm x (inChart y x f u)
            (fderiv ℝ (inChart y x f) u v))) := rfl
    rw [e2, e1, e3, e0, e]
    refine (congrArg _ (k3 _)).trans ?_
    exact map_smul (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) (f ((chartAt E6 y).symm u)) :
      E6 →L[ℝ] E6) s _

end QOU.Eightfold.ButruilleNK
