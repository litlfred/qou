import QOU.Transcendental.BraidKnotOctonion.LobNearZero.ContinuousLob
import QOU.Transcendental.BraidKnotOctonion.LobNearZero

/-!
# `LobNearZero`, step 3 of 7: `log_two_sin_eq_logSinc_add`

Split from `QOU.Transcendental.BraidKnotOctonion.LobNearZero` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 log_two_sin_eq_logSinc_add
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 2 — splitting the integrand at its own singularity -/

/-- **`log(2 sin t) = logSinc t + log(2t)`** on `(0, π)`.  Both `log`s split
because `sin t > 0` and `t > 0` there. -/
theorem log_two_sin_eq_logSinc_add {t : ℝ} (ht : 0 < t) (htpi : t < π) :
    Real.log (2 * Real.sin t) = logSinc t + Real.log (2 * t) := by
  have hs : 0 < Real.sin t := Real.sin_pos_of_pos_of_lt_pi ht htpi
  unfold logSinc
  rw [Real.log_mul two_ne_zero (ne_of_gt hs), Real.log_mul two_ne_zero (ne_of_gt ht)]
  ring

end QOU.Knot.FigureEightVolume
