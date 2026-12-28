import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# A strict maximum with a quadratic term is quadratic on the whole interval

Archimedean step: T3 exists_quadratic_max
-/

set_option autoImplicit false

namespace QOU.MathlibExt

open Filter Topology Set

/-- Let `f` be continuous on `[l, r]` with a strict maximum at `t₀`, and `(f t - f t₀)/(t - t₀)² → c < 0`. Then `f t - f t₀ ≤ -κ (t - t₀)²` on
`[l, r]` for some `κ > 0`. -/
theorem exists_quadratic_max {f : ℝ → ℝ} {l r t₀ c : ℝ} (ht : t₀ ∈ Icc l r) (hf : ContinuousOn f (Icc l r))
    (hm : ∀ t ∈ Icc l r, t ≠ t₀ → f t < f t₀) (hc : c < 0) (hq : Tendsto (fun t => (f t - f t₀) / (t - t₀) ^ 2) (𝓝[≠] t₀) (𝓝 c)) :
    ∃ κ : ℝ, 0 < κ ∧ ∀ t ∈ Icc l r, f t - f t₀ ≤ -κ * (t - t₀) ^ 2 := by
  let g : ℝ → ℝ := Function.update (fun t => (f t - f t₀) / (t - t₀) ^ 2) t₀ c
  have hg : ContinuousOn g (Icc l r) := fun t h => by
    rcases eq_or_ne t t₀ with rfl | hne
    · exact (continuousAt_update_same.2 hq).continuousWithinAt
    · refine ContinuousWithinAt.congr_of_eventuallyEq (f := fun t => (f t - f t₀) / (t - t₀) ^ 2) ?_ ?_ (Function.update_of_ne hne _ _)
      · exact ((hf t h).sub continuousWithinAt_const).div (Continuous.continuousWithinAt (by fun_prop)) (pow_ne_zero 2 (sub_ne_zero.2 hne))
      · filter_upwards [mem_nhdsWithin_of_mem_nhds (isOpen_ne.mem_nhds hne)] with s hs using Function.update_of_ne hs _ _
  obtain ⟨m, hm1, hm2⟩ := isCompact_Icc.exists_isMaxOn ⟨t₀, ht⟩ hg
  have hneg : ∀ t ∈ Icc l r, g t < 0 := fun t h => by
    rcases eq_or_ne t t₀ with rfl | hne
    · simpa [g] using hc
    · have : g t = (f t - f t₀) / (t - t₀) ^ 2 := Function.update_of_ne hne _ _
      rw [this]
      exact div_neg_of_neg_of_pos (sub_neg.2 (hm t h hne)) (pow_pos (sq_pos_of_ne_zero (sub_ne_zero.2 hne)) 1 |>.trans_eq (pow_one _))
  refine ⟨-g m, neg_pos.2 (hneg m hm1), fun t h => ?_⟩
  rcases eq_or_ne t t₀ with rfl | hne
  · simp
  · have h1 : g t ≤ g m := hm2 h
    have : g t = (f t - f t₀) / (t - t₀) ^ 2 := Function.update_of_ne hne _ _
    have h2 : 0 < (t - t₀) ^ 2 := by have := sub_ne_zero.2 hne; positivity
    rw [this, div_le_iff₀ h2] at h1
    linarith

end QOU.MathlibExt
