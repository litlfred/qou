import QOU.Transcendental.MathlibExt.HelicityManifold.ChartGradient.UniqueDiffOnBox

/-!
# Gradients in a box are orthogonal to a curl: `continuousOn_dVec`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `continuousOn_dVec`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma continuousOn_dVec {α : OneForm I M} (hα : SmoothOne α) (x₀ : M) :
    ContinuousOn (dVec α x₀) (extChartAt I x₀).target := by
  have h1 : ∀ v w, ContinuousOn (fun u => fderivWithin ℝ (coeff1 α x₀ w) (range I) u v)
      (extChartAt I x₀).target := fun v w => by
    have hT : (extChartAt I x₀).target =
        (I.symm ⁻¹' (chartAt H x₀).target) ∩ range I := extChartAt_target I x₀
    have ho : IsOpen (I.symm ⁻¹' (chartAt H x₀).target) :=
      I.continuous_symm.isOpen_preimage _ (chartAt H x₀).open_target
    have hu : UniqueDiffOn ℝ (extChartAt I x₀).target := by rw [hT]; exact uniqueDiffOn_box ho
    refine (((hα x₀ w).continuousOn_fderivWithin hu le_rfl).clm_apply
      (continuousOn_const (c := v))).congr
      fun u hut => ?_
    have h2 : (extChartAt I x₀).target =ᶠ[𝓝 u] range I := by
      rw [hT] at hut ⊢
      filter_upwards [ho.mem_nhds hut.1] with w hw
      exact propext ⟨fun h => h.2, fun h => ⟨hw, h⟩⟩
    exact congrArg (fun L : E3 →L[ℝ] ℝ => L v) (fderivWithin_congr_set (𝕜 := ℝ) (f := coeff1 α x₀ w) h2).symm
  refine (PiLp.continuous_toLp 2 _).comp_continuousOn (continuousOn_pi.2 fun i => ?_)
  fin_cases i
  exacts [(h1 _ _).sub (h1 _ _), (h1 _ _).sub (h1 _ _), (h1 _ _).sub (h1 _ _)]

end

end MathlibExt.HelicityManifold
