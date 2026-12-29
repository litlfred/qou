import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.InChart

/-!
# A map between charts that is a homothety there is a local homothety

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.isNKHomothetyNear_of_chart`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

variable {N M : Type} [TopologicalSpace N] [ChartedSpace E6 N] [TopologicalSpace M]
  [ChartedSpace E6 M]

/-- **A map between charts that is a homothety there is a local homothety.** -/
theorem isNKHomothetyNear_of_chart [IsManifold 𝓘(ℝ, E6) ∞ N] [IsManifold 𝓘(ℝ, E6) ∞ M]
    {SN : NKStructure N} {SM : NKStructure M} {c s : ℝ} {o z : N} {x : M}
    (hz : z ∈ (chartAt E6 o).source) {h : E6 → E6}
    (hh : ∀ᶠ u in 𝓝 (chartAt E6 o z), h u ∈ (chartAt E6 x).target ∧ ContDiffAt ℝ ∞ h u ∧
      (∀ v w, metricAt SM x (h u) (fderiv ℝ h u v) (fderiv ℝ h u w) = c * metricAt SN o u v w) ∧
      ∀ v, fderiv ℝ h u (endoAt SN o u v) = s • endoAt SM x (h u) (fderiv ℝ h u v)) :
    IsNKHomothetyNear SN SM c s ((chartAt E6 x).symm ∘ h ∘ chartAt E6 o) z := by
  filter_upwards [(chartAt E6 o).open_source.mem_nhds hz,
    ((chartAt E6 o).continuousAt hz).eventually hh] with y h1 h2
  obtain ⟨k1, k2, k3, k4⟩ := h2
  have c1 : ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ (chartAt E6 o) y :=
    contMDiffOn_chart.contMDiffAt ((chartAt E6 o).open_source.mem_nhds h1)
  have c2 : ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ (chartAt E6 x).symm (h (chartAt E6 o y)) :=
    contMDiffOn_chart_symm.contMDiffAt ((chartAt E6 x).open_target.mem_nhds k1)
  let D : E6 →L[ℝ] E6 := mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 o) y
  have d1 : HasMFDerivAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 o) y D :=
    ((mdiff_chart o).mdifferentiableAt h1).hasMFDerivAt
  have d2 := hasMFDerivAt_iff_hasFDerivAt.mpr (k2.differentiableAt (by simp)).hasFDerivAt
  have d3 : HasMFDerivAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x).symm (h (chartAt E6 o y))
      (dChartSymm x (h (chartAt E6 o y))) :=
    ((mdiff_chart x).mdifferentiableAt_symm k1).hasMFDerivAt
  have e (v : E6) : mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) ((chartAt E6 x).symm ∘ h ∘ chartAt E6 o) y v =
      dChartSymm x (h (chartAt E6 o y)) (fderiv ℝ h (chartAt E6 o y) (D v)) :=
    DFunLike.congr_fun (d3.comp y (d2.comp y d1)).mfderiv v
  have e1 (v : E6) : dChartSymm o (chartAt E6 o y) (D v) = v := dChartSymm_mfderiv h1 v
  have e2 (v : E6) : D (SN.J y v) = endoAt SN o (chartAt E6 o y) (D v) := by
    change _ = (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 o) ((chartAt E6 o).symm (chartAt E6 o y)) :
      E6 →L[ℝ] E6) (SN.J ((chartAt E6 o).symm (chartAt E6 o y))
        (dChartSymm o (chartAt E6 o y) (D v)))
    rw [(chartAt E6 o).left_inv h1, e1]
    rfl
  have e3 (w : E6) : dChartSymm x (h (chartAt E6 o y)) (endoAt SM x (h (chartAt E6 o y)) w) =
      SM.J ((chartAt E6 x).symm (h (chartAt E6 o y))) (dChartSymm x (h (chartAt E6 o y)) w) := by
    have := dChartSymm_mfderiv (x := x) ((chartAt E6 x).map_target k1)
      (SM.J ((chartAt E6 x).symm (h (chartAt E6 o y))) (dChartSymm x (h (chartAt E6 o y)) w))
    rwa [(chartAt E6 x).right_inv k1] at this
  refine ⟨ContMDiffAt.comp y c2 (ContMDiffAt.comp y k2.contMDiffAt c1), fun v w => ?_,
    fun v => ?_⟩
  · refine (congrArg₂ (fun a b : E6 => SM.g ((chartAt E6 x).symm (h (chartAt E6 o y))) a b)
      (e v) (e w)).trans ((k3 _ _).trans (congrArg (c * ·) ?_))
    change SN.g ((chartAt E6 o).symm (chartAt E6 o y)) (dChartSymm o _ _) (dChartSymm o _ _) = _
    rw [(chartAt E6 o).left_inv h1]
    exact congrArg₂ (fun a b : E6 => (SN.g y : E6 →L[ℝ] E6 →L[ℝ] ℝ) a b) (e1 v) (e1 w)
  · refine (e _).trans ?_
    rw [e2, k4, map_smul, e3]
    exact congrArg (fun a : E6 => s • SM.J ((chartAt E6 x).symm (h (chartAt E6 o y))) a) (e v).symm

end QOU.Eightfold.ButruilleNK
