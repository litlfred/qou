import QOU.Transcendental.MathlibExt.KhesinClosed.LadderSum
import QOU.Transcendental.MathlibExt.KhesinClosed.Rungs
import MathlibExt.CurvePieces.Grid

/-!
# The mean linking number of two families of loops: `OffFam.piece`

One step towards `link_families`; see `TwoFamilies.lean`.

Archimedean step: T1 OffFam.piece
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν : Measure M} {Q : Type*}
  {m : M}

omit [ChartedSpace H M] in
lemma OffFam.piece {e : Q → M → ℝ → M} (h : OffFam ν m e) {u v : ℝ} (hu : 0 ≤ u) (huv : u ≤ v)
    (hv : v ≤ 1) : OffFam ν m fun q y => piece (e q y) u v := by
  have h1 : ∀ s ∈ Icc (0 : ℝ) 1, u + s * (v - u) ∈ Icc (0 : ℝ) 1 := fun s hs => by
    have := piece_mem huv hs
    exact ⟨hu.trans this.1, this.2.trans hv⟩
  obtain ⟨U, hU, c, hc, h2⟩ := h.off
  exact ⟨⟨U, hU, c, hc, fun q t ht => h2 q _ (h1 t ht)⟩, fun q t ht => h.meas q _ (h1 t ht),
    fun q y => (h.cont q y).comp (by fun_prop) h1⟩

end

end MathlibExt.KhesinClosed
