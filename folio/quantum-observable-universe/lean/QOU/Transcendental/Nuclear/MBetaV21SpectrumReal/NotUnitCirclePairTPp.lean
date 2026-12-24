import QOU.Transcendental.Nuclear.MBetaV21SpectrumReal
import QOU.Nuclear.MBetaV21Spectrum
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# `MBetaV21SpectrumReal`, step 5 of 8: `not_unitCirclePair_T_pp`

Split from `QOU.Transcendental.Nuclear.MBetaV21SpectrumReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 not_unitCirclePair_T_pp
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.QBeta.MBetaV21

theorem not_unitCirclePair_T_pp (q : ℝ) : ¬ ∃ α, UnitCirclePair (T_pp q) α := by
  refine not_unitCirclePair_of_det_ne_one ?_
  rw [det_T_pp]; norm_num
end QOU.QBeta.MBetaV21
