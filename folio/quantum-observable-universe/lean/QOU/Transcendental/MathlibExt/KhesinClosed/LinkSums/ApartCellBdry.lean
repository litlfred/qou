import QOU.Transcendental.MathlibExt.KhesinClosed.LinkSums.IsFillIsLoop

/-!
# The linking number is additive: `apart_cellBdry`

One step towards `link_fill_left`; see `LinkSums.lean`.

Archimedean step: T2 apart_cellBdry
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [SimplyConnectedSpace M]

section

variable (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {μ : ThreeForm I M}
  (hμ : IsVolumeForm μ)
include hI hμ

omit [MetricSpace M] [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [SimplyConnectedSpace M]
  hI hμ in
lemma apart_cellBdry {ι : Type} {e : ι → Fin 4 → ℝ → M} {q : ι} {a : ℝ → M}
    (h : ∀ i, Apart a (e q i)) : Apart a (cellBdry e q) := fun s hs t ht => by
  have h1 : ∀ i, ∀ t ∈ Icc (0 : ℝ) 1, e q i t ∈ {x | a s ≠ x} := fun i t ht => h i s hs t ht
  exact bdry_mem (h1 0) (h1 1) (h1 2) (h1 3) t ht

end

end MathlibExt.KhesinClosed
