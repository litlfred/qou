import QOU.Transcendental.MathlibExt.SequenceTransform.TendstoWindow
import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Sums over the windows `[-M, M)`

Archimedean step: T2 hasSum_of_window
-/

set_option autoImplicit false

namespace MathlibExt.SequenceTransform

open Finset Filter Topology

/-- If the sums of a function `f ≥ 0` over the windows `[-M, M)` converge to `l`, then `f` has the sum `l`. -/
theorem hasSum_of_window {f : ℤ → ℝ} (hf : ∀ k, 0 ≤ f k) {l : ℝ} (h : Tendsto (fun M : ℕ => ∑ k ∈ Ico (-(M : ℤ)) M, f k) atTop (𝓝 l)) :
    HasSum f l := by
  have hm : Monotone fun M : ℕ => ∑ k ∈ Ico (-(M : ℤ)) M, f k := fun a b hab =>
    sum_le_sum_of_subset_of_nonneg (Ico_subset_Ico (by simpa using hab) (by simpa using hab)) fun k _ _ => hf k
  have hs : Summable f := by
    refine summable_of_sum_le hf (c := l) fun u => ?_
    obtain ⟨M, hM⟩ := (tendsto_window.eventually_ge_atTop u).exists
    exact (sum_le_sum_of_subset_of_nonneg hM fun k _ _ => hf k).trans (hm.ge_of_tendsto h M)
  have := tendsto_nhds_unique (hs.hasSum.comp tendsto_window) h
  rw [← this]; exact hs.hasSum

end MathlibExt.SequenceTransform
