import QOU.Transcendental.Nuclear.C1ConnectionPoles.MultiplicityEqOneOfWindingStep
import QOU.Transcendental.Nuclear.C1ConnectionPoles
import Mathlib.Tactic
import Mathlib.Topology.Algebra.InfiniteSum.Ring
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.MeasureTheory.Integral.CircleIntegral
import QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum.AnalyticOrderAtEqOfFinsetFactorisation
import QOU.Core.ZPowAnnulusMajorant
import QOU.Core.QThetaPairing

/-!
# `C1ConnectionPoles`, step 9 of 11: `logDeriv_prod_pow_sub_mul`

Split from `QOU.Transcendental.Nuclear.C1ConnectionPoles` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 logDeriv_prod_pow_sub_mul
-/

namespace QOU.QBeta.C1Poles
section ArgumentPrinciple
open Metric

/-- Pointwise split of the logarithmic derivative of a finite product of powers
times a non-vanishing factor. -/
theorem logDeriv_prod_pow_sub_mul (u : ℂ → ℂ) (S : Finset ℂ) (m : ℂ → ℕ) (z : ℂ)
    (hz : ∀ a ∈ S, z ≠ a) (hu : DifferentiableAt ℂ u z) (hun : u z ≠ 0) :
    logDeriv (fun w => (∏ a ∈ S, (w - a) ^ (m a)) * u w) z
      = (∑ a ∈ S, (m a : ℂ) * (z - a)⁻¹) + logDeriv u z := by
  have hne : ∀ a ∈ S, ((z - a) ^ (m a)) ≠ 0 :=
    fun a ha => pow_ne_zero _ (sub_ne_zero.mpr (hz a ha))
  have hd : ∀ a ∈ S, DifferentiableAt ℂ (fun w : ℂ => (w - a) ^ (m a)) z :=
    fun a _ => (by fun_prop : DifferentiableAt ℂ (fun w : ℂ => w - a) z).pow _
  have hprodne : (∏ a ∈ S, (z - a) ^ (m a)) ≠ 0 := Finset.prod_ne_zero_iff.mpr hne
  have hprodd : DifferentiableAt ℂ (fun w : ℂ => ∏ a ∈ S, (w - a) ^ (m a)) z :=
    DifferentiableAt.fun_finset_prod (fun a ha => hd a ha)
  erw [logDeriv_mul z hprodne hun hprodd hu]; rw [← Finset.prod_fn, logDeriv_prod (s := S) (x := z) hne hd]
  congr 1
  refine Finset.sum_congr rfl fun a ha => ?_
  rw [logDeriv_fun_pow (by fun_prop : DifferentiableAt ℂ (fun w : ℂ => w - a) z)]
  have : logDeriv (fun w : ℂ => w - a) z = (z - a)⁻¹ := by
    rw [logDeriv_apply]
    simp
  rw [this]

end ArgumentPrinciple
end QOU.QBeta.C1Poles
