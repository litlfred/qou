import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicSwing.ShortestDerivZero

/-!
# A shortest geodesic turns around a point by a bounded angle: `exists_number`

One step towards `swing_geodesic`; see `GeodesicSwing.lean`.

Archimedean step: T2 exists_number
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

local infixl:74 " ⨯₃ " => crossProduct
variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  {G : Metric2 I M}

/-- The number of pieces. -/
lemma exists_number {δ η : ℝ} (hδ : 0 < δ) (hη : 0 < η) (D : ℝ) :
    ∃ N : ℕ, 0 < N ∧ (1 : ℝ) / N ≤ η ∧ ∀ L, L ≤ D → L * (1 / N) ≤ δ := by
  obtain ⟨n, hn⟩ := exists_nat_gt (max (1 / η) (|D| / δ))
  have h1 := (le_max_left _ _).trans_lt hn
  have h2 := (le_max_right _ _).trans_lt hn
  have hn0 : (0 : ℝ) < n := lt_of_le_of_lt (by positivity) h1
  refine ⟨n, by exact_mod_cast hn0, ?_, fun L hL => ?_⟩
  · rw [div_le_iff₀ hn0]; rw [div_lt_iff₀ hη] at h1; linarith
  · rw [mul_one_div, div_le_iff₀ hn0]; rw [div_lt_iff₀ hδ] at h2
    linarith [le_abs_self D]

end

end MathlibExt.KhesinClosed
