import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.WindingNoConstCurve

/-!
# Crossing numbers and winding numbers add up over edges: `windingNo_congr`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 windingNo_congr
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

section wind

variable [T2Space M] {k : OpenPartialHomeomorph M R3} (hk : k.target = univ) {a : ℝ} {η : ℝ → R3}
  (hη : GaussLinking.ClosedCurve a η) {e e' : ℝ → M}
include hk hη

lemma windingNo_congr (he : ContinuousOn e (Icc 0 1))
    (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc 0 a, e s ≠ k.symm (η t))
    (hee : ∀ t ∈ Icc (0 : ℝ) 1, e' t = e t) : windingNo k a η e' 1 = windingNo k a η e 1 :=
  windingNo_of_isVar ((isVar_windingNo hk hη he hd).congr fun s hs => by rw [hee s hs])

end wind

end MathlibExt.KhesinClosed
