import QOU.Transcendental.MathlibExt.KhesinClosed.Cones.NrmSegmentLe

/-!
# Cones over spread points: `contMDiff_cseg`

One step towards `fam_cone`; see `Cones.lean`.

Archimedean step: T2 contMDiff_cseg
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma contMDiff_cseg {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (p q : R3) :
    ContMDiff 𝓘(ℝ, ℝ) I 1 (cseg k p q) := by
  have h1 : ContDiff ℝ 1 fun t : ℝ => p + t • (q - p) := by fun_prop
  exact hk.smooth_symm.comp h1.contMDiff

end

end

end MathlibExt.KhesinClosed
