import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.Darboux
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Analysis.Calculus.LHopital
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.InnerProductSpace.Convex
import Mathlib.Analysis.Normed.Affine.Isometry
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Geometry.Euclidean.Inversion.Calculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Measure.OpenPos
import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs

/-!
# The Möbius energy of a closed curve: `tendsto_second_order`

Archimedean step: T3 `tendsto_second_order`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Second-order expansion of a curve of class `C²`. -/
theorem tendsto_second_order {γ : ℝ → E} (h : ContDiff ℝ 2 γ) (t : ℝ) :
    ∃ q : E, Tendsto (fun s => ((s - t) ^ 2)⁻¹ • ((s - t) • deriv γ t - (γ s - γ t))) (𝓝[≠] t) (𝓝 q) := by
  have h1 := taylor_isLittleO (n := 2) convex_univ (mem_univ t) h.contDiffOn
  rw [nhdsWithin_univ] at h1
  have h2 := (h1.mono nhdsWithin_le_nhds : _ =o[𝓝[≠] t] _).tendsto_inv_smul_nhds_zero
  refine ⟨-((2 : ℝ)⁻¹ • iteratedDerivWithin 2 γ univ t), ?_⟩
  refine ((h2.neg.add_const (-((2 : ℝ)⁻¹ • iteratedDerivWithin 2 γ univ t))).congr' ?_).trans_eq (by simp)
  filter_upwards [self_mem_nhdsWithin] with s hs
  have h3 : (s - t) ^ 2 ≠ 0 := pow_ne_zero 2 (sub_ne_zero.2 hs)
  rw [taylorWithinEval_succ, taylorWithinEval_succ, taylor_within_zero_eval, iteratedDerivWithin_one,
    derivWithin_univ]
  simp only [Nat.factorial, Nat.cast_one, zero_add, pow_one, one_mul, mul_one, inv_one,
    Nat.reduceAdd, CharP.cast_eq_zero]
  rw [← sub_eq_zero]
  rw [show ((1 : ℝ) + 1)⁻¹ * (s - t) ^ 2 = (s - t) ^ 2 * 2⁻¹ by norm_num [mul_comm], ← smul_smul]
  simp only [smul_sub, smul_add]
  rw [inv_smul_smul₀ h3]
  abel

end MobiusEnergy
