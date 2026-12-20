import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE
import Mathlib.Analysis.ODE.PicardLindelof
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Normed.Operator.Mul

/-!
# `LinearODE`, step 2 of 11: `clm_eqOn_of_hasDerivWithinAt`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 clm_eqOn_of_hasDerivWithinAt
-/


open Set NNReal

namespace KZHolonomy


section General

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]


omit [CompleteSpace E] in
/-- Uniqueness for a linear ODE `W' = B t (W t)` on `[0,1]`. -/
theorem clm_eqOn_of_hasDerivWithinAt {B : ℝ → E →L[ℝ] E} (hB : ContinuousOn B (Icc 0 1))
    {W W' : ℝ → E}
    (hW : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt W (B t (W t)) (Icc 0 1) t)
    (hW' : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt W' (B t (W' t)) (Icc 0 1) t)
    (h0 : W 0 = W' 0) : EqOn W W' (Icc 0 1) := by
  obtain ⟨C, hC⟩ := (isCompact_Icc (a := (0:ℝ)) (b := 1)).exists_bound_of_continuousOn hB
  have hlip : ∀ t ∈ Ico (0:ℝ) 1,
      LipschitzOnWith C.toNNReal (fun x => B t x) (univ : Set E) := by
    intro t ht
    refine (LipschitzWith.of_dist_le_mul fun x y => ?_).lipschitzOnWith
    rw [dist_eq_norm, dist_eq_norm, ← map_sub]
    refine ((B t).le_opNorm _).trans ?_
    gcongr
    exact (hC t (Ico_subset_Icc_self ht)).trans (Real.le_coe_toNNReal C)
  exact ODE_solution_unique_of_mem_Icc_right (v := fun t x => B t x) (s := fun _ => univ) hlip
    (fun t ht => (hW t ht).continuousWithinAt)
    (fun t ht => hasDerivWithinAt_Ici_of_Icc ht (hW t (Ico_subset_Icc_self ht)))
    (fun _ _ => trivial)
    (fun t ht => (hW' t ht).continuousWithinAt)
    (fun t ht => hasDerivWithinAt_Ici_of_Icc ht (hW' t (Ico_subset_Icc_self ht)))
    (fun _ _ => trivial) h0


end General
end KZHolonomy
