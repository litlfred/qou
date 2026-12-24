/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LegendreBoundaryValue.FsRePos

set_option autoImplicit false

/-!
# The value of `∑ g k w ^ k` on the unit circle: `sum_value`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

variable {x : ℂ}

variable {w s : ℂ}

/-- **The boundary value.** -/
theorem sum_value (hw : ‖w‖ = 1) (hs : Tendsto (fun N => ∑ k ∈ range N, ((gc k : ℝ) : ℂ) * w ^ k) atTop (𝓝 s)) :
    s ^ 2 * (1 - w) = 1 ∧ 0 ≤ s.re := by
  obtain ⟨f, hf⟩ : ∃ f : ℂ → ℂ, ∀ x, f x = ∑' k, ((gc k : ℝ) : ℂ) * x ^ k := ⟨_, fun _ => rfl⟩
  have ab := Complex.tendsto_tsum_powerSeries_nhdsWithin_lt hs
  rw [tendsto_map'_iff] at ab
  have e : ∀ r : ℝ, ∑' n, ((gc n : ℝ) : ℂ) * w ^ n * (r : ℂ) ^ n = f (r * w) := fun r => by
    rw [hf]; exact tsum_congr fun n => by rw [mul_pow]; ring
  have ab' : Tendsto (fun r : ℝ => f (r * w)) (𝓝[<] 1) (𝓝 s) := ab.congr e
  have ev : ∀ᶠ r : ℝ in 𝓝[<] 1, ‖(r : ℂ) * w‖ < 1 := by
    filter_upwards [Ioo_mem_nhdsLT (show (0 : ℝ) < 1 from one_pos)] with r hr
    rw [norm_mul, hw, mul_one, Complex.norm_real, Real.norm_of_nonneg hr.1.le]; exact hr.2
  constructor
  · have t : Tendsto (fun r : ℝ => (1 : ℂ) - r * w) (𝓝[<] 1) (𝓝 (1 - w)) := by
      have : Tendsto (fun r : ℝ => (1 : ℂ) - r * w) (𝓝 1) (𝓝 (1 - (1 : ℝ) * w)) :=
        (by fun_prop : Continuous fun r : ℝ => (1 : ℂ) - r * w).tendsto 1
      rw [Complex.ofReal_one, one_mul] at this
      exact this.mono_left nhdsWithin_le_nhds
    have l := (ab'.pow 2).mul t
    refine tendsto_nhds_unique l ?_
    exact tendsto_const_nhds.congr' (ev.mono fun r hr => (fs_sq hf hr).symm)
  · exact ge_of_tendsto ((Complex.continuous_re.tendsto s).comp ab') (ev.mono fun r hr => (fs_re_pos hf hr).le)

end

end MathlibExt.LegendreSum
