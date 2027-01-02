import QOU.Transcendental.MathlibExt.HelicityManifold.ClosedBox
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions

/-!
# Partitions of unity in boxes: `smoothOne_mfderiv`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `smoothOne_mfderiv`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The derivative of a smooth function is a one-form of class `C¹`. -/
lemma smoothOne_mfderiv {g : M → ℝ} (hg : ContMDiff I 𝓘(ℝ, ℝ) 2 g) :
    SmoothOne (I := I) fun x => (mfderiv I 𝓘(ℝ, ℝ) g x : TangentSpace I x →L[ℝ] ℝ) := fun x₀ v => by
  have hd : ∀ x, HasMFDerivAt I 𝓘(ℝ, ℝ) g x (mfderiv I 𝓘(ℝ, ℝ) g x) := fun x =>
    ((hg x).mdifferentiableAt (by norm_num)).hasMFDerivAt
  have hU : UniqueDiffOn ℝ (extChartAt I x₀).target := by
    rw [extChartAt_target]
    exact uniqueDiffOn_box (I.continuous_symm.isOpen_preimage _ (chartAt H x₀).open_target)
  have h1 : ContDiffOn ℝ 2 (fun u => g ((extChartAt I x₀).symm u)) (extChartAt I x₀).target := by
    haveI : IsManifold I 2 M := IsManifold.of_le (n := ∞) two_le_infty
    exact contMDiffOn_iff_contDiffOn.1 (hg.comp_contMDiffOn (contMDiffOn_extChartAt_symm x₀))
  have h2 : ContDiffOn ℝ 1 (fun u => fderivWithin ℝ (fun u => g ((extChartAt I x₀).symm u))
      (extChartAt I x₀).target u v) (extChartAt I x₀).target :=
    (h1.fderivWithin hU (by norm_num)).clm_apply contDiffOn_const
  refine h2.congr fun u hu => ?_
  have h3 := (hasFDerivWithinAt_chart hd x₀ hu).mono (extChartAt_target_subset_range x₀)
  rw [h3.fderivWithin (hU u hu), rowForm_apply]
  exact form_chartVec (fun x => mfderiv I 𝓘(ℝ, ℝ) g x) x₀ u v

end

end MathlibExt.HelicityManifold
