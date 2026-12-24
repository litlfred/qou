import QOU.Transcendental.QCalculus.ComplexDilogarithm.IntervalIntegralConj
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Analytic.Basic
import Mathlib.Analysis.Analytic.ChangeOrigin
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds

/-!
# `ComplexDilogarithm`, step 22 of 23: `cLiTwoExt_conj`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cLiTwoExt_conj
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

/-- **`Li₂(ȳ) = conj (Li₂ y)` off the real axis.** See the section docstring for
why `y.im ≠ 0` is required rather than merely convenient. -/
theorem cLiTwoExt_conj {y : ℂ} (hy : y.im ≠ 0) :
    cLiTwoExt ((starRingEnd ℂ) y) = (starRingEnd ℂ) (cLiTwoExt y) := by
  have hpt : ∀ z : ℝ,
      Complex.log (1 - (starRingEnd ℂ) y * (z : ℂ)) / (z : ℂ)
        = (starRingEnd ℂ) (Complex.log (1 - y * (z : ℂ)) / (z : ℂ)) := by
    intro z
    -- `Im (1 − yz) = −(Im y · z)`, so `1 − yz` is on the negative real axis only
    -- if `z = 0` — and there it is `1`.
    have him : (1 - y * (z : ℂ)).im = -(y.im * z) := by simp
    have harg : (1 - y * (z : ℂ)).arg ≠ Real.pi := by
      intro hc
      obtain ⟨hre, h0⟩ := Complex.arg_eq_pi_iff.mp hc
      rw [him, neg_eq_zero] at h0
      rcases mul_eq_zero.mp h0 with h | h
      · exact hy h
      · rw [show ((z : ℂ)) = 0 by exact_mod_cast h] at hre
        norm_num at hre
    have hconj : (starRingEnd ℂ) (1 - y * (z : ℂ)) = 1 - (starRingEnd ℂ) y * (z : ℂ) := by
      simp
    rw [map_div₀, ← Complex.log_conj _ harg, hconj, Complex.conj_ofReal]
  unfold cLiTwoExt
  rw [map_neg]
  refine neg_inj.mpr ?_
  rw [intervalIntegral.integral_congr (g := fun z : ℝ =>
    (starRingEnd ℂ) (Complex.log (1 - y * (z : ℂ)) / (z : ℂ))) fun z _ => hpt z]
  exact intervalIntegral_conj


end QOU.MathlibExt
