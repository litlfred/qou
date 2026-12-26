import QOU.Transcendental.Nuclear.CosResummationNoGo.ExistsAlphaEq

/-!
# `CosResummationNoGo`, step 4 of 7: `infinite_zeros`

Split from `QOU.Transcendental.Nuclear.CosResummationNoGo` so that each module carries one archimedean step
(per-theorem strangler, bean qou-pdix). The overview is in the root file, which holds
step 7 and imports this chain. Names and namespaces are unchanged.

Archimedean step: T3 infinite_zeros
-/

namespace QOU.Transcendental.CosResummationNoGo

open Polynomial Real

theorem infinite_zeros : {q : ℝ | 0 < q ∧ Real.cos (alpha q) = 0}.Infinite := by
  choose g hg1 hg2 using exists_alpha_eq
  have hinj : Function.Injective g := by
    intro a b hab
    have := congrArg alpha hab
    rw [hg2, hg2] at this
    have : (a : ℝ) = b := by nlinarith [Real.pi_pos]
    exact_mod_cast this
  refine Set.infinite_of_injective_forall_mem hinj fun n => ⟨by linarith [hg1 n], ?_⟩
  rw [hg2, Real.cos_add_nat_mul_pi, Real.cos_pi_div_two, mul_zero]

end QOU.Transcendental.CosResummationNoGo
