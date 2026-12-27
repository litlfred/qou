import QOU.Transcendental.MathlibExt.KhesinClosed.Polygon.PiecewiseC1OfPieces

/-!
# Closed polygons and ladders with equal steps: `poly_piece`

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

/-- The polygon with the edges `e j`. -/
def poly {K : ℕ} (hK : 0 < K) (e : Fin K → ℝ → M) (t : ℝ) : M :=
  e (wrap K hK ⌊t * K⌋₊) (t * K - ⌊t * K⌋₊)

omit [MetricSpace M] [ChartedSpace H M] in
lemma poly_piece {K : ℕ} (hK : 0 < K) {e : Fin K → ℝ → M}
    (he : ∀ j : Fin K, e j 1 = e (wrap K hK (j + 1)) 0) (j : Fin K) :
    ∀ s ∈ Icc (0 : ℝ) 1, piece (poly hK e) (grid K j) (grid K (j + 1)) s = e j s := fun s hs => by
  have hKr : (0 : ℝ) < K := Nat.cast_pos.2 hK
  have h1 : (grid K j + s * (grid K (j + 1) - grid K j)) * K = j + s := by
    rw [grid_step hK j.2, grid_of_le hK j.2.le]; field_simp
  rw [piece, poly, h1]
  rcases hs.2.lt_or_eq with h | rfl
  · have h2 : ⌊(j : ℝ) + s⌋₊ = j := by
      rw [Nat.floor_eq_iff (add_nonneg (Nat.cast_nonneg _) hs.1)]
      exact ⟨by linarith [hs.1], by linarith⟩
    rw [h2, wrap_of_lt hK j.2, add_sub_cancel_left]
  · have h2 : ⌊(j : ℝ) + 1⌋₊ = j + 1 := by
      have : ((j : ℝ) + 1) = ((j + 1 : ℕ) : ℝ) := by push_cast; rfl
      rw [this, Nat.floor_natCast]
    rw [h2, he j]; congr 1; push_cast; ring

end

end MathlibExt.KhesinClosed
