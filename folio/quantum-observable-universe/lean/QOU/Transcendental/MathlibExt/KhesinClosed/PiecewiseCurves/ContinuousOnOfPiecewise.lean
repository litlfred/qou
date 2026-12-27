import QOU.Transcendental.MathlibExt.KhesinClosed.PiecewiseCurves.ExistsIntervalCover

/-!
# Piecewise `C¹` curves as finitely many edges: `continuousOn_of_piecewise`

One step towards `exists_crossing_disc`; see `PiecewiseCurves.lean`.

Archimedean step: T1 continuousOn_of_piecewise
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma continuousOn_of_piecewise {b : ℝ → M} (hb : PiecewiseC1 I b 1) :
    ContinuousOn b (Icc 0 1) := by
  obtain ⟨F, hF, hF1, hF2⟩ := exists_interval_cover hb (P := fun u v => ContinuousOn b (Icc u v))
    fun t _ => ⟨1, one_pos, fun u v _ _ _ _ _ h => h.continuousOn⟩
  have h1 : ContinuousOn b (⋃ p ∈ F, Icc p.1 p.2) := by
    haveI := hF.to_subtype
    rw [biUnion_eq_iUnion]
    exact (locallyFinite_of_finite _).continuousOn_iUnion (fun _ => isClosed_Icc)
      fun p => (hF1 p p.2).2.2.2
  exact h1.mono fun t ht => by
    obtain ⟨p, hp, h⟩ := hF2 t ht
    exact mem_iUnion₂.2 ⟨p, hp, h⟩

end MathlibExt.KhesinClosed
