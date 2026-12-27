import QOU.Transcendental.MathlibExt.KhesinClosed.Polygon.PiecewiseC1Congr

/-!
# Closed polygons and ladders with equal steps: `isLoop_poly`

One step towards `ladder_le`; see `Polygon.lean`.

Archimedean step: T1 the integer part of a real number
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
  MathlibExt.ArnoldSphere

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- **The closed polygon is a loop.** -/
lemma isLoop_poly {K : ℕ} (hK : 0 < K) {e : Fin K → ℝ → M} (hs : ∀ j, PiecewiseC1 I (e j) 1)
    (he : ∀ j : Fin K, e j 1 = e (wrap K hK (j + 1)) 0) : IsLoop I (poly hK e) := by
  refine ⟨piecewiseC1_of_pieces hK fun j hj => piecewiseC1_congr (hs ⟨j, hj⟩)
    (poly_piece hK he ⟨j, hj⟩), ?_⟩
  have h1 : ⌊(1 : ℝ) * K⌋₊ = K := by rw [one_mul, Nat.floor_natCast]
  have h2 : ⌊(0 : ℝ) * K⌋₊ = 0 := by rw [zero_mul, Nat.floor_zero]
  rw [poly, poly, h1, h2, wrap_self hK]
  congr 1; simp

end

end MathlibExt.KhesinClosed
