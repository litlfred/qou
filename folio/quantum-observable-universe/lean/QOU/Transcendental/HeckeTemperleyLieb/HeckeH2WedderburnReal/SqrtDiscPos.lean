import QOU.Transcendental.HeckeTemperleyLieb.HeckeH2WedderburnReal.SqSqrtDisc
import HeckeTemperleyLieb.HeckeH2Wedderburn
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# `HeckeH2WedderburnReal`, step 2 of 3: `sqrt_disc_pos`

Split from `QOU.Transcendental.HeckeTemperleyLieb.HeckeH2WedderburnReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sqrt_disc_pos
-/

namespace QOU.Machinery.H3
namespace H2A

lemma sqrt_disc_pos (h : ℝ) : 0 < Real.sqrt (h ^ 2 + 4) :=
  Real.sqrt_pos.mpr (by positivity)
end H2A
end QOU.Machinery.H3
