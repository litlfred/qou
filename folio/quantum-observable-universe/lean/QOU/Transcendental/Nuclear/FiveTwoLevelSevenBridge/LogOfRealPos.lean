import QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge.LogRelOfRoot
import QOU.Transcendental.Nuclear.FiveTwoTransport
import QOU.Core.FiveTwoLevelSevenBridge

/-!
# `FiveTwoLevelSevenBridge`, step 3 of 6: `log_ofReal_pos`

Split from `QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 log_ofReal_pos
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex

theorem log_ofReal_pos {r : ℝ} (hr : 0 < r) : Complex.log (r : ℂ) = ((Real.log r : ℝ) : ℂ) :=
  (Complex.ofReal_log hr.le).symm
end QOU.QBeta.FiveTwoDeformedSaddle
