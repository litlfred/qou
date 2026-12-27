import QOU.Transcendental.MathlibExt.KhesinClosed.Wind.InSPiece

/-!
# The linking number with a loop, as an additive function of curves: `InS.mono`

One step towards `exists_wind`; see `Wind.lean`.

Archimedean step: T1 InS.mono
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

omit [ChartedSpace H M] in
lemma InS.mono {S T : Set M} {e : ℝ → M} (h : InS S e) (hST : S ⊆ T) : InS T e :=
  ⟨h.1, fun t ht => hST (h.2 t ht)⟩

end MathlibExt.KhesinClosed
