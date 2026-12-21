import QOU.Transcendental.Nuclear.MBetaV21SpectrumReal.NotUnitCirclePairTNn
import QOU.Nuclear.MBetaV21Spectrum
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# `MBetaV21SpectrumReal`, step 7 of 8: `not_unitCirclePair_T_mix`

Split from `QOU.Transcendental.Nuclear.MBetaV21SpectrumReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 not_unitCirclePair_T_mix
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.QBeta.MBetaV21

theorem not_unitCirclePair_T_mix (q : ℝ) : ¬ ∃ α, UnitCirclePair (T_mix q) α := by
  refine not_unitCirclePair_of_det_ne_one ?_
  rw [det_T_mix two_ne_zero]
  nlinarith [sq_nonneg (hq q)]
end QOU.QBeta.MBetaV21
