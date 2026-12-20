import QOU.Transcendental.MathlibExt.QGevreyOrder.LogBounds

/-!
# `QGevreyOrder`, step 22 of 41: `c1InfCoeff_order_two`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 c1InfCoeff_order_two
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

section C1InfOrder
variable {q : ℝ}

/-- **The C1 `∞`-side coefficient sequence has q-Gevrey order 2.**

Not the explicit function `q^{n²}` — the actual sequence defined by the
recursion. Squeeze on `2 log_q cₙ / n²` between the two bounds
`(q−1)ⁿ q^{n²} ≤ cₙ qⁿ ≤ (2q−1)ⁿ q^{n²}`; both sides are
`2 log_q(const)/n + 2 − 2/n → 2`. -/
theorem c1InfCoeff_order_two (hq : 1 < q) : IsQGevreyOrder q 2 (c1InfCoeff q) := by
  have hqp : (0:ℝ) < q := lt_trans zero_lt_one hq
  have hlogq : 0 < Real.log q := Real.log_pos hq
  set a : ℝ := Real.log (q - 1) / Real.log q with ha
  set b : ℝ := Real.log (2 * q - 1) / Real.log q with hb
  have hlim : ∀ c : ℝ,
      Tendsto (fun n : ℕ => 2 * c / (n:ℝ) + 2 - 2 / (n:ℝ)) atTop (𝓝 2) := by
    intro c
    have h1 : Tendsto (fun n : ℕ => 2 * c / (n:ℝ)) atTop (𝓝 0) :=
      tendsto_const_div_atTop_nhds_zero_nat (2 * c)
    have h2 : Tendsto (fun n : ℕ => 2 / (n:ℝ)) atTop (𝓝 0) :=
      tendsto_const_div_atTop_nhds_zero_nat 2
    simpa using ((h1.add tendsto_const_nhds).sub h2)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' (hlim a) (hlim b) ?_ ?_
  · filter_upwards [eventually_gt_atTop 0] with n hn
    have hn0 : (0:ℝ) < (n:ℝ) := by exact_mod_cast hn
    have hn2 : (0:ℝ) < (n:ℝ) ^ 2 := by positivity
    have hc : 0 < c1InfCoeff q n := c1InfCoeff_pos hq n
    have hnorm : ‖c1InfCoeff q n‖ = c1InfCoeff q n := by
      rw [Real.norm_eq_abs, abs_of_pos hc]
    obtain ⟨hlo, -⟩ := log_bounds hq n
    have hlog : Real.log (q - 1) = a * Real.log q := by rw [ha]; field_simp
    rw [hlog] at hlo
    have hdiv : (n:ℝ) * a + ((n:ℝ) * (n:ℝ) - (n:ℝ))
        ≤ Real.log (c1InfCoeff q n) / Real.log q := by
      rw [le_div_iff₀ hlogq]; nlinarith [hlo]
    rw [hnorm, logb, le_div_iff₀ hn2]
    have hexp : (2 * a / (n:ℝ) + 2 - 2 / (n:ℝ)) * (n:ℝ) ^ 2
        = 2 * ((n:ℝ) * a + ((n:ℝ) * (n:ℝ) - (n:ℝ))) := by
      field_simp; ring
    rw [hexp]
    linarith [hdiv]
  · filter_upwards [eventually_gt_atTop 0] with n hn
    have hn0 : (0:ℝ) < (n:ℝ) := by exact_mod_cast hn
    have hn2 : (0:ℝ) < (n:ℝ) ^ 2 := by positivity
    have hc : 0 < c1InfCoeff q n := c1InfCoeff_pos hq n
    have hnorm : ‖c1InfCoeff q n‖ = c1InfCoeff q n := by
      rw [Real.norm_eq_abs, abs_of_pos hc]
    obtain ⟨-, hup⟩ := log_bounds hq n
    have hlog : Real.log (2 * q - 1) = b * Real.log q := by rw [hb]; field_simp
    rw [hlog] at hup
    have hdiv : Real.log (c1InfCoeff q n) / Real.log q
        ≤ (n:ℝ) * b + ((n:ℝ) * (n:ℝ) - (n:ℝ)) := by
      rw [div_le_iff₀ hlogq]; nlinarith [hup]
    rw [hnorm, logb, div_le_iff₀ hn2]
    have hexp : (2 * b / (n:ℝ) + 2 - 2 / (n:ℝ)) * (n:ℝ) ^ 2
        = 2 * ((n:ℝ) * b + ((n:ℝ) * (n:ℝ) - (n:ℝ))) := by
      field_simp; ring
    rw [hexp]
    linarith [hdiv]
end C1InfOrder

end QGevreyOrder
