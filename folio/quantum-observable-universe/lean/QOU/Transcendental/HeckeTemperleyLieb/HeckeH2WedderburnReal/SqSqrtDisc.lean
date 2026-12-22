import HeckeTemperleyLieb.HeckeH2Wedderburn
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# `HeckeH2WedderburnReal`, step 1 of 3: `sq_sqrt_disc`

Split from `QOU.Transcendental.HeckeTemperleyLieb.HeckeH2WedderburnReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sq_sqrt_disc
-/

namespace QOU.Machinery.H3
namespace H2A

lemma sq_sqrt_disc (h : ℝ) : Real.sqrt (h ^ 2 + 4) ^ 2 = h ^ 2 + 4 :=
  Real.sq_sqrt (by positivity)
end H2A
end QOU.Machinery.H3
