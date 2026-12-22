import QOU.Transcendental.HeckeTemperleyLieb.QBorelResummation
import HeckeTemperleyLieb.QHookBound
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Core.WeightedBorelCoeff

/-!
# `QBorelResummation`, step 2 of 2: `summable_qBorel_of_qGevrey1`

Split from `QOU.Transcendental.HeckeTemperleyLieb.QBorelResummation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 summable_qBorel_of_qGevrey1
-/


namespace QOU.Mathlib.QBorel

open scoped Nat
open QOU.Archimedean.QHookBound QOU.Core.WeightedBorelCoeff


/-- q-Gevrey-1 ⇒ summability of the q-Borel series on the disc. -/
theorem summable_qBorel_of_qGevrey1 {q : ℝ} (hq : q > 1)
    {a : ℕ → ℝ} {C A z : ℝ} (h : QGevrey1 q a C A)
    (hA : 0 ≤ A) (hz : A * |z| < 1) :
    Summable (fun n => qBorelCoeff q a n * z ^ n) :=
  (summable_abs_qBorel_of_qGevrey1 hq h hA hz).of_abs


end QOU.Mathlib.QBorel
