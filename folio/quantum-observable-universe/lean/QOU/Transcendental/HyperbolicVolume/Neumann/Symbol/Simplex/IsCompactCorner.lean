import QOU.Core.CornerSimplex
import Mathlib.Analysis.Normed.Field.Lemmas

/-!
# The corner simplex is compact

Archimedean step: T3 isCompact_corner
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open Set

theorem isCompact_corner (n : ℕ) : IsCompact (corner ℝ n) := by
  refine (isCompact_univ_pi fun _ : Fin n => isCompact_Icc (a := (0 : ℝ)) (b := 1)).of_isClosed_subset ?_ fun x hx j _ => ⟨hx.1 j, ?_⟩
  · have h : corner ℝ n = (⋂ j, {x | 0 ≤ x j}) ∩ {x | ∑ j, x j ≤ 1} := by ext x; simp [corner]
    rw [h]
    exact (isClosed_iInter fun j => isClosed_le continuous_const (continuous_apply j)).inter
      (isClosed_le (continuous_finset_sum _ fun j _ => continuous_apply j) continuous_const)
  · exact (Finset.single_le_sum (f := x) (fun k _ => hx.1 k) (Finset.mem_univ j)).trans hx.2

end QOU.HyperbolicVolume.Neumann
