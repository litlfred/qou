import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# SimplexGluing: rescaling an interval whose length may vanish

* `continuous_mul_div`: for continuous `0 ≤ u ≤ b` and `0 ≤ c` with `c = 0` wherever `b = 0`, the function
  `u * c / b` is continuous, also where `b` vanishes.

Archimedean step: T3 `continuous_mul_div`
-/

set_option autoImplicit false

open Topology

namespace QOU.Core.SimplexGluing

/-- **Rescaling is continuous**, also where the interval shrinks to a point. -/
theorem continuous_mul_div {X : Type*} [TopologicalSpace X] {u b c : X → ℝ} (hu : Continuous u)
    (hb : Continuous b) (hc : Continuous c) (h0 : ∀ x, 0 ≤ u x) (hub : ∀ x, u x ≤ b x)
    (hc0 : ∀ x, 0 ≤ c x) (hbc : ∀ x, b x = 0 → c x = 0) : Continuous fun x => u x * c x / b x := by
  refine continuous_iff_continuousAt.2 fun x => ?_
  by_cases hx : b x = 0
  · have hle : ∀ y, u y * c y / b y ≤ c y := fun y => by
      rcases ((h0 y).trans (hub y)).eq_or_lt with h | h
      · rw [← h, div_zero]; exact hc0 y
      · rw [div_le_iff₀ h, mul_comm]; exact mul_le_mul_of_nonneg_left (hub y) (hc0 y)
    have hge : ∀ y, 0 ≤ u y * c y / b y := fun y =>
      div_nonneg (mul_nonneg (h0 y) (hc0 y)) ((h0 y).trans (hub y))
    have hlim : Filter.Tendsto c (𝓝 x) (𝓝 0) := hbc x hx ▸ hc.continuousAt
    have : Filter.Tendsto (fun y => u y * c y / b y) (𝓝 x) (𝓝 0) :=
      tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hlim hge hle
    simpa only [ContinuousAt, hx, div_zero] using this
  · exact (hu.continuousAt.mul hc.continuousAt).div hb.continuousAt hx

end QOU.Core.SimplexGluing
