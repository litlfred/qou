import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff.TendstoZeroOfTwoStepContraction
import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff

/-!
# `C1GevreyLinearCoeff`, step 5 of 11: `div_tendsto_zero_of_two_step_diff`

Split from `QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 div_tendsto_zero_of_two_step_diff
-/

namespace C1GevreyLinearCoeff

open Filter Topology Real

open QOU.Core.C1GevreyLinearCoeffAlgebra

/-- **Two-step differences vanishing ⇒ sublinear.** If `u_{m+2} − u_m → 0` then
`u_m / m → 0`. -/
theorem div_tendsto_zero_of_two_step_diff {u : ℕ → ℝ}
    (h : Tendsto (fun m => u (m + 2) - u m) atTop (𝓝 0)) :
    Tendsto (fun m : ℕ => u m / m) atTop (𝓝 0) := by
  rw [Metric.tendsto_atTop]
  intro δ hδ
  obtain ⟨N, hN⟩ := (Metric.tendsto_atTop.mp h) (δ / 2) (by linarith)
  set M : ℝ := max |u N| |u (N + 1)| with hM
  have hM0 : 0 ≤ M := le_max_of_le_left (abs_nonneg _)
  have hclaim : ∀ m, N ≤ m → |u m| ≤ M + (m : ℝ) * (δ / 2) := by
    intro m
    induction m using Nat.strong_induction_on with
    | _ m ih =>
      intro hm
      have hδ2 : 0 ≤ (m : ℝ) * (δ / 2) := by positivity
      rcases Nat.lt_or_ge m (N + 2) with hlt | hge
      · have : m = N ∨ m = N + 1 := by omega
        rcases this with rfl | rfl
        · have := le_max_left |u m| |u (m + 1)|; linarith
        · have := le_max_right |u N| |u (N + 1)|; linarith
      · obtain ⟨p, rfl⟩ : ∃ p, m = p + 2 := ⟨m - 2, by omega⟩
        have hp := ih p (by omega) (by omega)
        have hd := hN p (by omega)
        rw [Real.dist_eq, sub_zero] at hd
        have htri : |u (p + 2)| ≤ |u p| + |u (p + 2) - u p| := by
          have := abs_add_le (u p) (u (p + 2) - u p)
          simpa using this
        push_cast
        nlinarith
  -- eventually `M / m < δ/2`
  have hMm : Tendsto (fun m : ℕ => M / (m : ℝ)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  obtain ⟨K, hK⟩ := (Metric.tendsto_atTop.mp hMm) (δ / 2) (by linarith)
  refine ⟨max (max N K) 1, fun m hm => ?_⟩
  have hmN : N ≤ m := le_trans (le_trans (le_max_left _ _) (le_max_left _ _)) hm
  have hmK : K ≤ m := le_trans (le_trans (le_max_right _ _) (le_max_left _ _)) hm
  have hm1 : 1 ≤ m := le_trans (le_max_right _ _) hm
  have hmpos : (0 : ℝ) < m := by exact_mod_cast hm1
  have h1 := hclaim m hmN
  have h2 := hK m hmK
  rw [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at h2
  rw [Real.dist_eq, sub_zero, abs_div, abs_of_pos hmpos, div_lt_iff₀ hmpos]
  rw [div_lt_iff₀ hmpos] at h2
  nlinarith

end C1GevreyLinearCoeff
