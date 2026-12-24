import QOU.Transcendental.MathlibExt.OddDistribution.GenBound
import QOU.Transcendental.MathlibExt.OddDistribution.GenContinuousOn
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Integral.ExpDecay

/-!
# The integral of the generating function

Step of the evaluation of `L(1, χ)` for odd `χ`, `GaussSumMulLFunctionEqBernoulli`.

Archimedean step: T3 integral_gen
-/

set_option autoImplicit false
open Finset Complex Filter Topology MeasureTheory

namespace OddDistribution
variable {f : ℕ} [NeZero f] {ψ : DirichletCharacter ℂ f}

/-- The integral of the generating function over `(0, ∞)`. -/
theorem integral_gen (h0 : ψ 0 = 0) :
    ∫ t in Set.Ioi (0 : ℝ), gen ψ t = -∑ j, ψ j * log (1 - ZMod.stdAddChar j) := by
  obtain ⟨C, hC⟩ := gen_bound h0
  have hi : IntegrableOn (gen ψ) (Set.Ioi 0) := by
    refine Integrable.mono' ((exp_neg_integrableOn_Ioi 0 one_pos).const_mul C)
      (((gen_continuousOn h0).mono Set.Ioi_subset_Ici_self).aestronglyMeasurable measurableSet_Ioi) ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht using hC t (le_of_lt ht)
  have hl : Tendsto (fun t : ℝ => ∑ j, ψ j * log (1 - ZMod.stdAddChar j * (Real.exp (-t) : ℝ)))
      atTop (𝓝 0) := by
    have h1 : Tendsto (fun t : ℝ => ((Real.exp (-t) : ℝ) : ℂ)) atTop (𝓝 0) := by
      rw [← ofReal_zero]
      exact (continuous_ofReal.tendsto 0).comp Real.tendsto_exp_neg_atTop_nhds_zero
    rw [show (0 : ℂ) = ∑ j : ZMod f, ψ j * log (1 - ZMod.stdAddChar j * 0) by simp]
    refine tendsto_finset_sum _ fun j _ => Tendsto.const_mul _ ?_
    refine Tendsto.clog (tendsto_const_nhds.sub (h1.const_mul _)) ?_
    simp
  rw [integral_Ioi_of_hasDerivAt_of_tendsto' (fun t ht => hasDerivAt_gen h0 ht) hi hl]
  simp

end OddDistribution
