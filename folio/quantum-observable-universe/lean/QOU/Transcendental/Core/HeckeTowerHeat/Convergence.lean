import Mathlib.Topology.Algebra.InfiniteSum.Real
import QOU.Core.HeckeTowerRates
import QOU.Transcendental.Core.HeckeTowerHeat.TailBound

/-!
# The heat sum over the Hecke tower converges for real `q > 1` and every `t > 0`

Bean `qou-zljf`. The sum runs over **all** partitions of all sizes. The weight of a partition of `n` may be as
large as `D^(n²)`; the hook quotient `[n]!/∏[h]` is of this kind (`HeckeTowerRates.dim_le`).

Archimedean step: T2 heat_sum_summable
-/

set_option autoImplicit false

namespace QOU.Core.HeckeTowerRates

open Finset Real

/-- **The heat sum over all partitions converges absolutely** for `q > 1` and `t > 0`. -/
theorem heat_sum_summable {D q r t : ℝ} (hD : 1 ≤ D) (hq : 1 < q) (hr : 0 ≤ r) (ht : 0 < t)
    (d : YoungDiagram → ℝ) (h0 : ∀ μ, 0 ≤ d μ) (hd : ∀ μ, d μ ≤ D ^ μ.card ^ 2) :
    Summable fun μ => d μ * exp (-(rate (br q r) μ * t)) := by
  have hq0 : (0 : ℝ) ≤ q := by linarith
  have term : ∀ μ, d μ * exp (-(rate (br q r) μ * t)) ≤
      D ^ side μ ^ 4 * if 3 ≤ side μ then exp (-(t * q ^ (side μ - 3))) else 1 := by
    intro μ
    refine mul_le_mul ((hd μ).trans (pow_le_pow_right₀ hD ?_)) ?_ (exp_pos _).le (by positivity)
    · calc μ.card ^ 2 ≤ (side μ ^ 2) ^ 2 := Nat.pow_le_pow_left (card_le_side μ) 2
        _ = side μ ^ 4 := by ring
    · split_ifs with h
      · refine exp_le_exp.mpr (neg_le_neg ?_)
        rw [mul_comm]
        exact mul_le_mul_of_nonneg_right
          (rate_ge_pow hq.le hr μ (by omega : side μ = (side μ - 3) + 3)) ht.le
      · refine exp_le_one_iff.mpr (neg_nonpos.mpr (mul_nonneg ?_ ht.le))
        exact sum_nonneg fun _ _ => cellRate_nonneg (br_nonneg hq0 hr) _
  have sn : ∀ m, 0 ≤ sideBound D q t m := fun m => by unfold sideBound; split_ifs <;> positivity
  refine summable_of_sum_le (c := ∑' m, sideBound D q t m)
    (fun μ => mul_nonneg (h0 μ) (exp_pos _).le) fun s => ?_
  calc ∑ μ ∈ s, d μ * exp (-(rate (br q r) μ * t))
      = ∑ m ∈ s.image side, ∑ μ ∈ s with side μ = m, d μ * exp (-(rate (br q r) μ * t)) :=
        (sum_fiberwise_of_maps_to (fun μ hμ => mem_image_of_mem side hμ) _).symm
    _ ≤ ∑ m ∈ s.image side, sideBound D q t m := by
        refine sum_le_sum fun m _ => ?_
        refine (sum_le_card_nsmul _ _
          (D ^ m ^ 4 * if 3 ≤ m then exp (-(t * q ^ (m - 3))) else 1) fun μ hμ => ?_).trans ?_
        · have := term μ
          rwa [(mem_filter.mp hμ).2] at this
        · rw [nsmul_eq_mul, sideBound]
          refine mul_le_mul_of_nonneg_right ?_ (by split_ifs <;> positivity)
          exact_mod_cast card_side_le s m
    _ ≤ _ := (tail_summable hD hq ht).sum_le_tsum _ fun m _ => sn m

#print axioms heat_sum_summable
end QOU.Core.HeckeTowerRates
