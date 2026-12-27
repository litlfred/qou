import QOU.Transcendental.MathlibExt.KhesinClosed.Wind

/-!
# Two loops joined by a ladder: `ladder_ends`

One step towards `ladder_sum`; see `LadderSum.lean`.

Archimedean step: T1 ladder_ends
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [CompactSpace M] [IsManifold I ∞ M]
  [SimplyConnectedSpace M]

/-- The four edges of the cell `j` of a ladder. -/
noncomputable def ladder {Y : Type*} (b b' : ℝ → Y) (t : ℕ → ℝ) (r : ℕ → ℝ → Y) (j : ℕ) :
    Fin 4 → ℝ → Y :=
  ![piece b (t j) (t (j + 1)), r (j + 1), piece b' (t j) (t (j + 1)), r j]

omit [MetricSpace M] [ChartedSpace H M] [CompactSpace M] [SimplyConnectedSpace M] in
lemma ladder_ends {b b' : ℝ → M} {t : ℕ → ℝ} {r : ℕ → ℝ → M} {j : ℕ}
    (h0 : r j 0 = b (t j)) (h1 : r j 1 = b' (t j)) (h0' : r (j + 1) 0 = b (t (j + 1)))
    (h1' : r (j + 1) 1 = b' (t (j + 1))) : CellEnds (ladder b b' t r j 0) (ladder b b' t r j 1)
      (ladder b b' t r j 2) (ladder b b' t r j 3) :=
  ⟨(piece_one _ _ _).trans h0'.symm, h1'.trans (piece_one _ _ _).symm,
    (piece_zero _ _ _).trans h1.symm, h0.trans (piece_zero _ _ _).symm⟩

end MathlibExt.KhesinClosed
