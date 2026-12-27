import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicSwing.LintegralPiecesLe

/-!
# A shortest geodesic turns around a point by a bounded angle: `piece_bounds`

One step towards `swing_geodesic`; see `GeodesicSwing.lean`.

Archimedean step: T2 piece_bounds
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

local infixl:74 " ⨯₃ " => crossProduct

lemma piece_bounds {N : ℕ} (hN : 0 < N) (i : Fin N) : (0 : ℝ) ≤ (i : ℝ) / N ∧
    (i : ℝ) / N < ((i : ℝ) + 1) / N ∧ ((i : ℝ) + 1) / N ≤ 1 ∧
      ((i : ℝ) + 1) / N - (i : ℝ) / N = 1 / N := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  refine ⟨by positivity, by gcongr; linarith, ?_, by ring⟩
  rw [div_le_one hN']; exact_mod_cast i.2

end

end MathlibExt.KhesinClosed
