import QOU.Transcendental.FluidDynamics.FiniteRankFlow.SolvesContinuousOn
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.IteratedDeriv.Defs

/-!
# Solutions of a smooth field are smooth
-/

open Set
open scoped ContDiff

namespace QOU.FluidDynamics.FiniteRankFlow

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- **Solutions are as smooth as the field.** -/
theorem Solves.contDiffOn {F : E → E} (hF : ContDiff ℝ ∞ F) {v : ℝ → E}
    (hv : Solves F v (Ici 0)) : ContDiffOn ℝ ∞ v (Ici 0) := by
  rw [contDiffOn_infty]
  intro n
  induction n with
  | zero => exact contDiffOn_zero.mpr hv.continuousOn
  | succ n ih =>
    have hu := uniqueDiffOn_Ici (0 : ℝ)
    rw [Nat.cast_succ, contDiffOn_succ_iff_derivWithin hu]
    refine ⟨fun t ht => (hv t ht).differentiableWithinAt, by simp, ?_⟩
    exact ((hF.of_le (by exact_mod_cast le_top)).comp_contDiffOn ih).congr fun t ht =>
      (hv t ht).derivWithin (hu t ht)

end QOU.FluidDynamics.FiniteRankFlow
