import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.MetricAtCenter
import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.MetricAtSymm

/-!
# A local homothety of nearly Kähler 6-manifolds in charts

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.homothety_in_chart`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

variable {N M : Type} [TopologicalSpace N] [ChartedSpace E6 N] [TopologicalSpace M]
  [ChartedSpace E6 M]

/-- Near the point `y`, the map `f` is smooth, multiplies the metric by `c`, and carries `J` to
`s J`. -/
def IsNKHomothetyNear (SN : NKStructure N) (SM : NKStructure M) (c s : ℝ) (f : N → M) (y : N) :
    Prop :=
  ∀ᶠ z in 𝓝 y, ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ f z ∧
    (∀ v w, SM.g (f z) (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f z v) (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f z w) =
      c * SN.g z v w) ∧
    ∀ v, mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f z (SN.J z v) =
      (s • SM.J (f z) (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f z v) : E6)

/-- **A local homothety in charts.** The chart of the target is any chart that contains the image
of the point. -/
theorem homothety_in_chart [IsManifold 𝓘(ℝ, E6) ∞ N] [IsManifold 𝓘(ℝ, E6) ∞ M]
    {SN : NKStructure N} {SM : NKStructure M} {c s : ℝ} {f : N → M} {y : N} {x : M}
    (hf : IsNKHomothetyNear SN SM c s f y) (hx : f y ∈ (chartAt E6 x).source) :
    ContDiffAt ℝ ∞ (chartAt E6 x ∘ f ∘ (chartAt E6 y).symm) (chartAt E6 y y) ∧
      ∀ᶠ u in 𝓝 (chartAt E6 y y), ∀ v w,
        metricAt SM x ((chartAt E6 x ∘ f ∘ (chartAt E6 y).symm) u)
          (fderiv ℝ (chartAt E6 x ∘ f ∘ (chartAt E6 y).symm) u v)
          (fderiv ℝ (chartAt E6 x ∘ f ∘ (chartAt E6 y).symm) u w) = c * metricAt SN y u v w := by
  have hyt := mem_chart_target E6 y
  have hsy : ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ (chartAt E6 y).symm (chartAt E6 y y) :=
    contMDiffOn_chart_symm.contMDiffAt ((chartAt E6 y).open_target.mem_nhds hyt)
  have hyy : (chartAt E6 y).symm (chartAt E6 y y) = y :=
    (chartAt E6 y).left_inv (mem_chart_source E6 y)
  constructor
  · have h1 : ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ (f ∘ (chartAt E6 y).symm) (chartAt E6 y y) :=
      ContMDiffAt.comp _ (by rw [hyy]; exact hf.self_of_nhds.1) hsy
    have h2 : ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ (chartAt E6 x) (f y) :=
      contMDiffOn_chart.contMDiffAt ((chartAt E6 x).open_source.mem_nhds hx)
    exact (ContMDiffAt.comp _ (by simp only [Function.comp_apply, hyy]; exact h2) h1).contDiffAt
  · have ht : Tendsto (chartAt E6 y).symm (𝓝 (chartAt E6 y y)) (𝓝 y) := by
      simpa only [hyy] using hsy.continuousAt.tendsto
    filter_upwards [(chartAt E6 y).open_target.mem_nhds hyt, ht.eventually hf,
      ht.eventually (hf.self_of_nhds.1.continuousAt.eventually_mem
        ((chartAt E6 x).open_source.mem_nhds hx))] with u h1 h2 h3 v w
    obtain ⟨k1, k2, -⟩ := h2
    have d1 : HasMFDerivAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 y).symm u (dChartSymm y u) :=
      ((mdiff_chart y).mdifferentiableAt_symm h1).hasMFDerivAt
    have d2 := (k1.mdifferentiableAt (by simp)).hasMFDerivAt
    have d3 := ((mdiff_chart x).mdifferentiableAt h3).hasMFDerivAt
    have key : ∀ A B C : E6 →L[ℝ] E6, HasFDerivAt (chartAt E6 x ∘ f ∘ (chartAt E6 y).symm)
        (A.comp (B.comp C)) u →
        fderiv ℝ (chartAt E6 x ∘ f ∘ (chartAt E6 y).symm) u = A.comp (B.comp C) :=
      fun _ _ _ h => h.fderiv
    have d4 := key _ _ _ (hasMFDerivAt_iff_hasFDerivAt.mp (d3.comp u (d2.comp u d1)))
    have e (v : E6) : dChartSymm x ((chartAt E6 x ∘ f ∘ (chartAt E6 y).symm) u)
        (fderiv ℝ (chartAt E6 x ∘ f ∘ (chartAt E6 y).symm) u v) =
        mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f ((chartAt E6 y).symm u) (dChartSymm y u v) := by
      rw [d4]
      exact dChartSymm_mfderiv h3 _
    change SM.g ((chartAt E6 x).symm (chartAt E6 x (f ((chartAt E6 y).symm u)))) _ _ = _
    rw [(chartAt E6 x).left_inv h3]
    change SM.g _ (dChartSymm x _ _) (dChartSymm x _ _) = _
    rw [e, e]
    exact k2 _ _

end QOU.Eightfold.ButruilleNK
