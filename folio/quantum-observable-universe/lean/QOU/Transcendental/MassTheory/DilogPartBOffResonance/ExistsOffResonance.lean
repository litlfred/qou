import QOU.Core.QPochhammerHalfwayGrid
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The off-resonance condition can be met arbitrarily close to `q = 1`

Bean `qou-icx5`. Put the branch point halfway between two grid points: `q = r²` with
`r^(2K+1) = x⁻¹`. By `sub_one_le_four_mul_abs` the whole grid keeps distance `(q - 1)/4` from
`1`, and `q → 1⁺` as `K → ∞`. So the limit in `regLog_limit` is taken over a set of `q` that
accumulates at `1`.
-/

set_option autoImplicit false

namespace QOU.Archimedean
open Filter Topology

/-- There is a sequence `q → 1⁺` along which every `x qᵏ` keeps distance `(q - 1)/4` from
the branch point. -/
-- Ref: [leitner2026] thm:dilogarithm-archimedean-limit
theorem exists_offResonance {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1) :
    ∃ q : ℕ → ℝ, Tendsto q atTop (𝓝[>] 1) ∧
      ∀ᶠ K in atTop, ∀ k : ℕ, 1 / 4 * (q K - 1) ≤ |1 - x * q K ^ k| := by
  set l := Real.log x⁻¹ with hl
  have hl0 : 0 < l := Real.log_pos ((one_lt_inv₀ hx0).2 hx1)
  set r : ℕ → ℝ := fun K => Real.exp (l / (2 * K + 1)) with hr
  have hK0 : ∀ K : ℕ, (0 : ℝ) < 2 * K + 1 := fun K => by positivity
  have hr1 : ∀ K, 1 < r K := fun K => Real.one_lt_exp_iff.2 (div_pos hl0 (hK0 K))
  have hlim : Tendsto r atTop (𝓝 1) := by
    have h1 : Tendsto (fun K : ℕ => (2 * K + 1 : ℝ)) atTop atTop :=
      tendsto_atTop_add_const_right _ _
        (tendsto_natCast_atTop_atTop.const_mul_atTop two_pos)
    have h2 := (Real.continuous_exp.tendsto 0).comp (h1.const_div_atTop l)
    rwa [Real.exp_zero] at h2
  have hxr : ∀ K, x * r K ^ (2 * K + 1) = 1 := fun K => by
    have h : r K ^ (2 * K + 1) = x⁻¹ := by
      rw [hr, ← Real.exp_nat_mul]
      push_cast
      rw [mul_div_cancel₀ _ (hK0 K).ne', hl, Real.exp_log (inv_pos.2 hx0)]
    rw [h]; exact mul_inv_cancel₀ hx0.ne'
  refine ⟨fun K => r K * r K, tendsto_nhdsWithin_iff.2 ⟨by simpa using hlim.mul hlim,
    Eventually.of_forall fun K => ?_⟩, ?_⟩
  · have := hr1 K
    exact Set.mem_Ioi.2 (by nlinarith)
  · filter_upwards [hlim.eventually (gt_mem_nhds (by norm_num : (1 : ℝ) < 3 / 2))] with K hK
    intro k
    have h := QOU.QPochhammer.HalfwayGrid.sub_one_le_four_mul_abs hx0 (hr1 K)
      (by linarith) (hxr K) k
    linarith

end QOU.Archimedean
