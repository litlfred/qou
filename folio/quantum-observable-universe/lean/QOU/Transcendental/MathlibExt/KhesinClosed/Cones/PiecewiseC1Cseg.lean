import QOU.Transcendental.MathlibExt.KhesinClosed.Cones.ContMDiffCseg

/-!
# Cones over spread points: `piecewiseC1_cseg`

One step towards `fam_cone`; see `Cones.lean`.

Archimedean step: T2 piecewiseC1_cseg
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

lemma piecewiseC1_cseg {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (p q : R3) :
    PiecewiseC1 I (cseg k p q) 1 := ⟨∅, fun _ _ _ _ _ _ => (contMDiff_cseg hk p q).contMDiffOn⟩

end

end

end MathlibExt.KhesinClosed
