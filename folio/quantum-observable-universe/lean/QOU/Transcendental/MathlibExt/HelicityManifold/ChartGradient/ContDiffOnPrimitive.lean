import QOU.Transcendental.MathlibExt.HelicityManifold.ChartGradient.HasFDerivWithinAtChart

/-!
# Gradients in a box are orthogonal to a curl: `contDiffOn_primitive`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `contDiffOn_primitive`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

variable [IsManifold I ∞ M]

/-- A function with a derivative of class `C¹` is of class `C²` in the charts. -/
lemma contDiffOn_primitive {g : M → ℝ} {θ : OneForm I M} (hθ : SmoothOne θ)
    (hg : ∀ x, HasMFDerivAt I 𝓘(ℝ, ℝ) g x (θ x)) (x₀ : M) :
    ContDiffOn ℝ 2 (fun u => g ((extChartAt I x₀).symm u)) (extChartAt I x₀).target := by
  have hU : UniqueDiffOn ℝ (extChartAt I x₀).target := by
    rw [extChartAt_target]
    exact uniqueDiffOn_box (I.continuous_symm.isOpen_preimage _ (chartAt H x₀).open_target)
  have hd := fun u hu => (hasFDerivWithinAt_chart hg x₀ (u := u) hu).mono
    (extChartAt_target_subset_range x₀)
  rw [show (2 : WithTop ℕ∞) = 1 + 1 by norm_num, contDiffOn_succ_iff_fderivWithin hU]
  refine ⟨fun u hu => (hd u hu).differentiableWithinAt, by simp, ?_⟩
  have h3 : ContDiffOn ℝ 1 (fun u => rowForm (coeffVec θ x₀ u)) (extChartAt I x₀).target :=
    ContDiffOn.sum fun i _ =>
      ((contDiffOn_piLp 2).1 (contDiffOn_coeffVec hθ x₀) i).smul contDiffOn_const
  exact h3.congr fun u hu => (hd u hu).fderivWithin (hU u hu)

end

end MathlibExt.HelicityManifold
