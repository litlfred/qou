import QOU.Transcendental.MathlibExt.KhesinClosed.SplitPaths.IsLoopLegLoop

/-!
# Closed orbits for a general system of paths: `isLoop_errLoop`

One step towards `split_paths`; see `SplitPaths.lean`.

Archimedean step: T1 the angle along a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]
variable {g : ℝ → M → M} {c : M → M → ℝ → M} {C C' : M → ℝ → M}
variable [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M] {μ : ThreeForm I M}
  (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
  (h0 : ∀ x, g 0 x = x) (hadd : ∀ s t x, g (s + t) x = g s (g t x))
  (hgs : ∀ p x, PiecewiseC1 I (orb g p x) 1) (hc : ∀ x y, IsPath I (c x y) x y)

omit [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M] in
include hc in
lemma isLoop_errLoop {m : M} (hC : ∀ x, IsPath I (C x) x m) (x' x : M) :
    IsLoop I (errLoop c C x' x) :=
  ⟨piecewiseC1_jn (hc _ _).2.2 (piecewiseC1_jn (hC _).2.2 (piecewiseC1_rev (hC _).2.2) (by
    rw [(hC _).2.1, rev, sub_zero, (hC _).2.1])) (by rw [jn_zero, (hC _).1, (hc _ _).2.1]),
      errLoop_closed (fun x y => (hc x y).1) (fun x => (hC x).1) _ _⟩

end

end MathlibExt.KhesinClosed
