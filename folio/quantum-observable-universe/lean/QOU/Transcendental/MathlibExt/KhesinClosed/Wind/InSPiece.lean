import QOU.Transcendental.MathlibExt.KhesinClosed.Wind.InSJn

/-!
# The linking number with a loop, as an additive function of curves: `InS.piece`

One step towards `exists_wind`; see `Wind.lean`.

Archimedean step: T1 InS.piece
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

omit [ChartedSpace H M] in
lemma InS.piece {S : Set M} {e : ℝ → M} (h : InS S e) {u v : ℝ} (hu : 0 ≤ u) (huv : u ≤ v)
    (hv : v ≤ 1) : InS S (piece e u v) := by
  have h1 : ∀ s ∈ Icc (0 : ℝ) 1, u + s * (v - u) ∈ Icc (0 : ℝ) 1 := fun s hs => by
    have := piece_mem huv hs
    exact ⟨hu.trans this.1, this.2.trans hv⟩
  exact ⟨h.1.comp (by fun_prop) h1, fun s hs => h.2 _ (h1 s hs)⟩

end MathlibExt.KhesinClosed
