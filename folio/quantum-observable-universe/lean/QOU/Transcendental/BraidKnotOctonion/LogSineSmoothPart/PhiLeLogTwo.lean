import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.StrictAntiOnPhi
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart

/-!
# `LogSineSmoothPart`, step 4 of 10: `phi_le_log_two`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 phi_le_log_two
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- The first-cell ceiling: `φ(u) ≤ log 2` on `(0, π)` — just `sin u ≤ u`.
    This stands in for the (unused) value `φ(0⁺) = log 2`. -/
theorem phi_le_log_two {u : ℝ} (h0 : 0 < u) (hπ : u < π) :
    phi u ≤ Real.log 2 := by
  have hs : 0 < Real.sin u := Real.sin_pos_of_pos_of_lt_pi h0 hπ
  have hlt : Real.sin u < u := Real.sin_lt h0
  unfold phi
  have h2 : Real.log (2 * Real.sin u) ≤ Real.log (2 * u) :=
    Real.log_le_log (by positivity) (by linarith)
  rw [Real.log_mul (by norm_num) h0.ne'] at h2
  linarith

end QOU.Knot.FigureEightVolume
