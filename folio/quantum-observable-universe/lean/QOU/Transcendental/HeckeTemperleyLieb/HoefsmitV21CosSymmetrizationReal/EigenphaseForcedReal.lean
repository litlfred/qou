import QOU.Transcendental.HeckeTemperleyLieb.HoefsmitV21CosSymmetrizationReal.HoefsmitSigma1RealHeckeQuadratic
import HeckeTemperleyLieb.HoefsmitV21CosSymmetrization
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

/-!
# `HoefsmitV21CosSymmetrizationReal`, step 3 of 3: `eigenphase_forced_real`

Split from `QOU.Transcendental.HeckeTemperleyLieb.HoefsmitV21CosSymmetrizationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eigenphase_forced_real
-/


namespace QOU.Transcendental.HeckeTemperleyLieb.HoefsmitV21CosSymmetrizationReal

open QOU.BraidKnot


/-- Trigonometric `arccos` eigenphase identity for bounded real traces `|t| ≤ 2`. -/
theorem eigenphase_forced_real (t : ℝ) (ht : |t| ≤ 2) :
    2 * Real.cos (Real.arccos (t / 2)) = t := by
  obtain ⟨h1, h2⟩ := abs_le.mp ht
  rw [Real.cos_arccos (by linarith) (by linarith)]
  ring


end QOU.Transcendental.HeckeTemperleyLieb.HoefsmitV21CosSymmetrizationReal
