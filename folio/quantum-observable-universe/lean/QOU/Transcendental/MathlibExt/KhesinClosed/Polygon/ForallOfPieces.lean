import QOU.Transcendental.MathlibExt.KhesinClosed.Polygon.IsLoopPoly

/-!
# Closed polygons and ladders with equal steps: `forall_of_pieces`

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

omit [MetricSpace M] [ChartedSpace H M] in
/-- A property of all points of the pieces holds for all points. -/
lemma forall_of_pieces {K : ℕ} (hK : 0 < K) {b : ℝ → M} {p : M → Prop}
    (h : ∀ j < K, ∀ s ∈ Icc (0 : ℝ) 1, p (piece b (grid K j) (grid K (j + 1)) s)) :
    ∀ s ∈ Icc (0 : ℝ) 1, p (b s) := fun s hs => by
  have key : ∀ j < K, grid K j ≤ s → s ≤ grid K (j + 1) → p (b s) := fun j hj h1 h2 => by
    have hw : 0 < grid K (j + 1) - grid K j := sub_pos.2 (grid_lt hK hj)
    have h3 := h j hj ((s - grid K j) / (grid K (j + 1) - grid K j))
      ⟨div_nonneg (by linarith) hw.le, (div_le_one hw).2 (by linarith)⟩
    rwa [piece, div_mul_cancel₀ _ hw.ne', add_sub_cancel] at h3
  rcases hs.2.lt_or_eq with h4 | rfl
  · obtain ⟨j, hj, h1, h2⟩ := exists_step hK hs.1 h4
    exact key j hj h1 h2.le
  · obtain ⟨n, rfl⟩ : ∃ n, K = n + 1 := ⟨K - 1, by omega⟩
    exact key n (by omega) (grid_mem _).2 (grid_self hK).ge

end

end MathlibExt.KhesinClosed
