import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.Order.LeftRightNhds

/-!
# Small positive numbers

Archimedean step: T3 `eventually_small`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology

/-- For small `e > 0`, `e R < 1`. -/
theorem eventually_small (R : ℝ) : Filter.Eventually (fun e : ℝ => 0 < e ∧ e * R < 1) (𝓝[>] 0) := by
  have h : Tendsto (fun e : ℝ => e * R) (𝓝 0) (𝓝 0) :=
    (continuous_id.mul continuous_const).tendsto' 0 0 (by simp)
  filter_upwards [self_mem_nhdsWithin,
    nhdsWithin_le_nhds (h.eventually (gt_mem_nhds zero_lt_one))] with e h1 h2
  exact ⟨h1, h2⟩

end KZHolonomy.Cabling
