import QOU.Transcendental.BraidKnotOctonion.QRogersPentagonArchimedeanReal
import BraidKnotOctonion.QRogersPentagonArchimedean
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `QRogersPentagonArchimedeanReal`, step 2 of 3: `rogersLogCorrection_eq_log_sub`

Split from `QOU.Transcendental.BraidKnotOctonion.QRogersPentagonArchimedeanReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 rogersLogCorrection_eq_log_sub
-/


namespace QOU.BraidKnot


/-- Additive-log expansion of `rogersLogCorrection` via `Real.log_div`. -/
theorem rogersLogCorrection_eq_log_sub (u v : ℝ)
    (hu : (1 : ℝ) - u ≠ 0) (hv : (1 : ℝ) - v ≠ 0) (huv : (1 : ℝ) - u * v ≠ 0) :
    rogersLogCorrection u v
      = (Real.log (1 - u) - Real.log (1 - u * v))
        * (Real.log (1 - v) - Real.log (1 - u * v)) :=
  rogersLogCorrectionWith_eq_sub Real.log
    (fun _ _ ha hb => by
      rw [Ring.inverse_eq_inv', ← div_eq_mul_inv]
      exact Real.log_div ha.ne_zero hb.ne_zero)
    u v hu.isUnit hv.isUnit huv.isUnit


end QOU.BraidKnot
