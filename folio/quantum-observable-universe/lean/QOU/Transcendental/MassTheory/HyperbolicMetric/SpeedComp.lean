import QOU.Transcendental.MassTheory.HyperbolicMetric.Maps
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
# `HyperbolicMetric`, step 11 of 35: `speed_comp`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 speed_comp
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal
namespace IsDHIsometry
variable {φ : E → E} (h : IsDHIsometry φ)
include h

/-- **The pointwise line-element preservation** — the mathematical heart.  At any
point of `H³`, the hyperbolic *speed* `‖γ'‖/z` of `φ ∘ γ` equals that of `γ`: the
conformal factor `lam` multiplies both `‖γ'‖` (via the chain rule + `hconf`) and
`z` (via `hheight`), and cancels. -/
theorem speed_comp {γ : ℝ → E}
    (hdiff : ∀ t ∈ Set.Icc (0 : ℝ) 1, DifferentiableAt ℝ γ t)
    (hmem : ∀ t ∈ Set.Icc (0 : ℝ) 1, γ t ∈ upperH)
    {t : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1) :
    ‖deriv (φ ∘ γ) t‖ / ((φ ∘ γ) t) 2 = ‖deriv γ t‖ / (γ t) 2 := by
  have hp := hmem t ht
  have hg : HasDerivAt γ (deriv γ t) t := (hdiff t ht).hasDerivAt
  have hcomp : HasDerivAt (φ ∘ γ) (h.Dφ (γ t) (deriv γ t)) t :=
    (h.hderiv _ hp).comp_hasDerivAt t hg
  have hlp : 0 < h.lam (γ t) := h.hlam _ hp
  have hnorm : ‖deriv (φ ∘ γ) t‖ = h.lam (γ t) * ‖deriv γ t‖ := by
    rw [hcomp.deriv]; exact h.hconf _ hp _
  have hht : ((φ ∘ γ) t) 2 = h.lam (γ t) * (γ t) 2 := h.hheight _ hp
  rw [hnorm, hht, mul_div_mul_left _ _ (ne_of_gt hlp)]

end IsDHIsometry

end QOU.Archimedean.HyperbolicMetric
