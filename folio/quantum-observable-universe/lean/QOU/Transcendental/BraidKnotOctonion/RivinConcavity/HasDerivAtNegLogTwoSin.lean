import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.HasDerivAtLob
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `RivinConcavity`, step 4 of 10: `hasDerivAt_neg_log_two_sin`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_neg_log_two_sin
-/

namespace QOU.Knot.Rivin

open Real

/-- `d/dt (−log(2 sin t)) = −cot t` on `(0, π)`. -/
theorem hasDerivAt_neg_log_two_sin {t : ℝ} (h0 : 0 < t) (h1 : t < π) :
    HasDerivAt (fun s : ℝ => -Real.log (2 * Real.sin s))
      (-(Real.cos t / Real.sin t)) t := by
  have hs : Real.sin t ≠ 0 := (Real.sin_pos_of_pos_of_lt_pi h0 h1).ne'
  have h2s : 2 * Real.sin t ≠ 0 := by
    simpa using mul_ne_zero (by norm_num : (2:ℝ) ≠ 0) hs
  have hsin : HasDerivAt (fun s : ℝ => 2 * Real.sin s) (2 * Real.cos t) t :=
    (Real.hasDerivAt_sin t).const_mul 2
  have hlog := (Real.hasDerivAt_log h2s).comp t hsin
  -- `(2 cos t) / (2 sin t) = cos t / sin t`
  have hval : (2 * Real.sin t)⁻¹ * (2 * Real.cos t) = Real.cos t / Real.sin t := by
    field_simp
  rw [hval] at hlog
  exact hlog.neg

end QOU.Knot.Rivin
