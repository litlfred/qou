import QOU.Transcendental.Nuclear.MBetaV21SpectrumReal.NotUnitCirclePairTMix
import QOU.Nuclear.MBetaV21Spectrum
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# `MBetaV21SpectrumReal`, step 8 of 8: `not_unitCirclePair_Delta_beta`

Split from `QOU.Transcendental.Nuclear.MBetaV21SpectrumReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 not_unitCirclePair_Delta_beta
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.QBeta.MBetaV21

theorem not_unitCirclePair_Delta_beta (q : ℝ) (h4 : hq q ^ 2 ≠ 4) :
    ¬ ∃ α, UnitCirclePair (Delta_beta q) α := by
  refine not_unitCirclePair_of_det_ne_one ?_
  rw [det_Delta_beta two_ne_zero]
  intro hcon; exact h4 (by linarith)
end QOU.QBeta.MBetaV21
