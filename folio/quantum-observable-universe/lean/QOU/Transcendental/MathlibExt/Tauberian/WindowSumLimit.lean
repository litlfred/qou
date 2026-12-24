import QOU.Transcendental.MathlibExt.Tauberian.WindowSum
import QOU.Transcendental.MathlibExt.Tauberian.WindowExp
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Window sums of a convergent series

If `Σ f n / n` converges, its sums over the windows `|log n - y| < δ` tend to `0`.

Archimedean step: T3 `tendsto_windowSum`
-/

set_option autoImplicit false

namespace Tauberian

open Filter Topology

/-- The window sums of a convergent series tend to zero. -/
theorem tendsto_windowSum {f : ℕ → ℝ} (hf : Summable fun n => f n / n) (h0 : ∀ n, 0 ≤ f n) (δ : ℝ) :
    Tendsto (windowSum f δ) atTop (𝓝 0) := by
  have h1 := (tendsto_sum_nat_add fun n => f n / n).comp
    (tendsto_nat_floor_atTop.comp (Real.tendsto_exp_atTop.comp (tendsto_atTop_add_const_right atTop (-δ) tendsto_id)))
  refine squeeze_zero' (Eventually.of_forall fun y => Finset.sum_nonneg fun n _ => div_nonneg (h0 n) n.cast_nonneg)
    ?_ h1
  refine Eventually.of_forall fun y => ?_
  set M := ⌊Real.exp (y + -δ)⌋₊ with hM
  show windowSum f δ y ≤ ∑' k, f (k + M) / ((k + M : ℕ) : ℝ)
  have hn : ∀ n ∈ (Finset.range (⌊Real.exp (y + δ)⌋₊ + 1)).filter (fun n : ℕ => |Real.log n - y| < δ),
      n = 0 ∨ M ≤ n := fun n hn => by
    rcases Nat.eq_zero_or_pos n with h | h
    · exact Or.inl h
    · refine Or.inr (Nat.floor_le_of_le ?_)
      have := (exp_lt_of_mem (Finset.mem_filter.1 hn).2 h).1.le
      rwa [sub_eq_add_neg] at this
  have hs : Summable fun k => f (k + M) / ((k + M : ℕ) : ℝ) := (summable_nat_add_iff M).2 hf
  calc windowSum f δ y ≤ ∑ n ∈ ((Finset.range (⌊Real.exp (y + δ)⌋₊ + 1)).filter
          (fun n : ℕ => |Real.log n - y| < δ)).filter (M ≤ ·), f n / n := by
        rw [windowSum]
        refine (Finset.sum_filter_of_ne fun n hn1 hn2 => ?_).symm.le
        refine (hn n hn1).resolve_left fun h => hn2 ?_
        rw [h]; simp
    _ ≤ ∑ n ∈ (Finset.range (⌊Real.exp (y + δ)⌋₊ + 1)).map (addRightEmbedding M), f n / n := by
        refine Finset.sum_le_sum_of_subset_of_nonneg (fun n hn1 => ?_) fun n _ _ => div_nonneg (h0 n) n.cast_nonneg
        obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hn1
        have h3 := Finset.mem_range.1 (Finset.mem_filter.1 h1).1
        exact Finset.mem_map.2 ⟨n - M, Finset.mem_range.2 (by omega), Nat.sub_add_cancel h2⟩
    _ ≤ _ := by
        rw [Finset.sum_map]
        exact hs.sum_le_tsum _ fun k _ => div_nonneg (h0 _) (Nat.cast_nonneg _)

end Tauberian
