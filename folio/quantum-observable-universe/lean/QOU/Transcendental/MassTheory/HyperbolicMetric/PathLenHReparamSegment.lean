import QOU.Transcendental.MassTheory.HyperbolicMetric.HasDerivAtSprof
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
# `HyperbolicMetric`, step 17 of 35: `pathLenH_reparam_segment`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pathLenH_reparam_segment
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- **Reparametrisation length invariance (segment form).** -/
theorem pathLenH_reparam_segment {γ : ℝ → E} {x y : E} (hγ : AdmissiblePath γ x y)
    {a b : ℝ} (hab : a ≤ b) {ρ ρ' : ℝ → ℝ}
    (hρd : ∀ t ∈ Set.Icc a b, HasDerivAt ρ (ρ' t) t)
    (hρnn : ∀ t ∈ Set.Icc a b, 0 ≤ ρ' t)
    (hρmem : ∀ t ∈ Set.Icc a b, ρ t ∈ Set.Icc (0:ℝ) 1)
    (hρmono : MonotoneOn ρ (Set.Icc a b))
    (hρa : ρ a = 0) (hρb : ρ b = 1) :
    ∫⁻ t in Set.Icc a b,
        ENNReal.ofReal (‖deriv (fun s => γ (ρ s)) t‖ / (γ (ρ t)) 2)
      = pathLenH γ 0 1 := by
  set u : ℝ → ℝ≥0∞ := fun w => ENNReal.ofReal (‖deriv γ w‖ / (γ w) 2) with hu
  have hcont : ContinuousOn ρ (Set.Icc a b) :=
    fun t ht => ((hρd t ht).differentiableAt.continuousAt).continuousWithinAt
  have himg : ρ '' (Set.Icc a b) = Set.Icc (0:ℝ) 1 := by
    apply Set.Subset.antisymm
    · rintro w ⟨t, ht, rfl⟩; exact hρmem t ht
    · have := intermediate_value_Icc hab hcont
      rw [hρa, hρb] at this; exact this
  have hcov := lintegral_image_eq_lintegral_deriv_mul_of_monotoneOn
    (f := ρ) (f' := ρ') measurableSet_Icc
    (fun t ht => (hρd t ht).hasDerivWithinAt) hρmono u
  rw [himg] at hcov
  have hLHS : ∫⁻ w in Set.Icc (0:ℝ) 1, u w = pathLenH γ 0 1 := rfl
  have hpt : ∀ t ∈ Set.Icc a b,
      ENNReal.ofReal (‖deriv (fun s => γ (ρ s)) t‖ / (γ (ρ t)) 2)
        = ENNReal.ofReal (ρ' t) * u (ρ t) := by
    intro t ht
    have hγd : HasDerivAt γ (deriv γ (ρ t)) (ρ t) := (hγ.diff (ρ t) (hρmem t ht)).hasDerivAt
    have hcomp : HasDerivAt (fun s => γ (ρ s)) (ρ' t • deriv γ (ρ t)) t :=
      hγd.scomp t (hρd t ht)
    have hd : deriv (fun s => γ (ρ s)) t = ρ' t • deriv γ (ρ t) := hcomp.deriv
    have hnn := hρnn t ht
    rw [hd, norm_smul, Real.norm_eq_abs, abs_of_nonneg hnn, hu]
    simp only []
    rw [mul_div_assoc, ENNReal.ofReal_mul hnn]
  rw [setLIntegral_congr_fun measurableSet_Icc hpt, ← hcov, hLHS]


end QOU.Archimedean.HyperbolicMetric
