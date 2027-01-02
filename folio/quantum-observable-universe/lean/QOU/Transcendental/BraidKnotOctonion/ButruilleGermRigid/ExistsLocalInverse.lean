import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.HomothetyInChart

/-!
# A local homothety of nearly Kähler 6-manifolds has a smooth local inverse

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.IsNKHomothetyNear.exists_localInverse`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

variable {N M : Type} [TopologicalSpace N] [ChartedSpace E6 N] [TopologicalSpace M]
  [ChartedSpace E6 M]

/-- **A local homothety of nearly Kähler 6-manifolds has a smooth local inverse.** -/
theorem IsNKHomothetyNear.exists_localInverse [IsManifold 𝓘(ℝ, E6) ∞ N]
    [IsManifold 𝓘(ℝ, E6) ∞ M] {SN : NKStructure N} {SM : NKStructure M} {c s : ℝ} (hc : 0 < c)
    {f : N → M} {y : N} (hf : IsNKHomothetyNear SN SM c s f y) :
    ∃ e : OpenPartialHomeomorph N M, y ∈ e.source ∧ Set.EqOn f e e.source ∧
      ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ e.symm (f y) := by
  have hx := mem_chart_source E6 (f y)
  have hys := mem_chart_source E6 y
  have hyy : (chartAt E6 y).symm (chartAt E6 y y) = y := (chartAt E6 y).left_inv hys
  obtain ⟨a1, a2⟩ := homothety_in_chart hf hx
  set F : E6 → E6 := chartAt E6 (f y) ∘ f ∘ (chartAt E6 y).symm with hF
  set a : E6 := chartAt E6 y y with ha
  have hFa : F a = chartAt E6 (f y) (f y) := congrArg (fun z => chartAt E6 (f y) (f z)) hyy
  have inj : Function.Injective (fderiv ℝ F a : E6 →ₗ[ℝ] E6) := by
    refine (injective_iff_map_eq_zero _).mpr fun v hv => ?_
    by_contra hne
    have h1 := a2.self_of_nhds v v
    rw [show fderiv ℝ F a v = 0 from hv, map_zero, metricAt_center] at h1
    exact (mul_pos hc (SN.g_pos y v hne)).ne h1
  let L : E6 ≃L[ℝ] E6 := (LinearEquiv.ofInjectiveEndo _ inj).toContinuousLinearEquiv
  have hL : HasStrictFDerivAt F (L : E6 →L[ℝ] E6) a :=
    a1.hasStrictFDerivAt (by simp)
  let φ := hL.toOpenPartialHomeomorph F
  have hφa : a ∈ φ.source := hL.mem_toOpenPartialHomeomorph_source
  have hφ (u : E6) : φ u = F u := rfl
  have hI : ContDiffAt ℝ ∞ φ.symm (F a) := φ.contDiffAt_symm (φ.map_source hφa)
    (f₀' := L) (by rw [← hφ, φ.left_inv hφa]; exact hL.hasFDerivAt)
    (by rw [← hφ, φ.left_inv hφa]; exact a1)
  obtain ⟨W, hW, hWo, hyW⟩ := mem_nhds_iff.mp
    (hf.self_of_nhds.1.continuousAt ((chartAt E6 (f y)).open_source.mem_nhds hx))
  let e := (((chartAt E6 y).trans φ).trans (chartAt E6 (f y)).symm).restrOpen W hWo
  refine ⟨e, ⟨⟨⟨hys, hφa⟩, ?_⟩, hyW⟩, ?_, ?_⟩
  · change F a ∈ (chartAt E6 (f y)).target
    rw [hFa]
    exact mem_chart_target E6 (f y)
  · rintro z ⟨⟨⟨h1, -⟩, -⟩, h2⟩
    change f z = (chartAt E6 (f y)).symm
      (chartAt E6 (f y) (f ((chartAt E6 y).symm (chartAt E6 y z))))
    rw [(chartAt E6 y).left_inv h1, (chartAt E6 (f y)).left_inv (hW h2)]
  · change ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞
      ((chartAt E6 y).symm ∘ φ.symm ∘ chartAt E6 (f y)) (f y)
    have h1 : ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ (chartAt E6 (f y)) (f y) :=
      contMDiffOn_chart.contMDiffAt ((chartAt E6 (f y)).open_source.mem_nhds hx)
    have h2 : ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ (φ.symm ∘ chartAt E6 (f y)) (f y) :=
      ContMDiffAt.comp _ (hFa ▸ hI).contMDiffAt h1
    refine ContMDiffAt.comp _ ?_ h2
    have h3 : (φ.symm ∘ chartAt E6 (f y)) (f y) = a := by
      change φ.symm (chartAt E6 (f y) (f y)) = a
      rw [← hFa, ← hφ, φ.left_inv hφa]
    rw [h3]
    exact contMDiffOn_chart_symm.contMDiffAt
      ((chartAt E6 y).open_target.mem_nhds (mem_chart_target E6 y))

end QOU.Eightfold.ButruilleNK
