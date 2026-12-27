import QOU.Transcendental.MathlibExt.KhesinClosed.JoinPaths.AeMdifferentiableAtOfPiecewise

/-!
# Paths that move every small set into one place: `contMDiffOn_affine`

One step towards `exists_moves`; see `JoinPaths.lean`.

Archimedean step: T2 contMDiffOn_affine
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- A curve that is run through at another speed is piecewise `C¹`. -/
lemma contMDiffOn_affine {c : ℝ → M} {a b k d : ℝ} (hk : 0 < k)
    (h : ContMDiffOn 𝓘(ℝ, ℝ) I 1 c (Icc (k * a + d) (k * b + d))) :
    ContMDiffOn 𝓘(ℝ, ℝ) I 1 (fun s => c (k * s + d)) (Icc a b) := by
  have h2 : ContDiff ℝ 1 fun s : ℝ => k * s + d := by fun_prop
  refine h.comp h2.contMDiff.contMDiffOn fun s hs => ⟨?_, ?_⟩
  · have := mul_le_mul_of_nonneg_left hs.1 hk.le
    linarith
  · have := mul_le_mul_of_nonneg_left hs.2 hk.le
    linarith

end

end MathlibExt.KhesinClosed
