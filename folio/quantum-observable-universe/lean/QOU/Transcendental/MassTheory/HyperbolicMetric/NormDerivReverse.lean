import QOU.Transcendental.MassTheory.HyperbolicMetric.ReverseAdmissible
import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Function.JacobianOneDim
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.FDeriv.Measurable
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# `HyperbolicMetric`, step 7 of 35: `norm_deriv_reverse`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_deriv_reverse
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- The reversed path's speed matches the original at the reflected point:
`‖(γ∘(1−·))'(t)‖ = ‖γ'(1−t)‖` (the chain-rule factor `−1` has norm `1`). -/
theorem norm_deriv_reverse {γ : ℝ → E} {x y : E} (hγ : AdmissiblePath γ x y)
    {t : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1) :
    ‖deriv (fun s => γ (1 - s)) t‖ = ‖deriv γ (1 - t)‖ := by
  have h1t : (1 - t) ∈ Set.Icc (0 : ℝ) 1 := ⟨by linarith [ht.2], by linarith [ht.1]⟩
  have hg : HasDerivAt γ (deriv γ (1 - t)) (1 - t) := (hγ.diff (1 - t) h1t).hasDerivAt
  have hf : HasDerivAt (fun s : ℝ => 1 - s) (-1) t := by
    simpa using (hasDerivAt_id t).const_sub 1
  have hcomp : HasDerivAt (fun s => γ (1 - s)) ((-1 : ℝ) • deriv γ (1 - t)) t := hg.scomp t hf
  rw [hcomp.deriv, norm_smul]; simp


end QOU.Archimedean.HyperbolicMetric
