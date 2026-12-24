import QOU.Transcendental.MathlibExt.QGevreyOrder.QGevreyBoundOfIsQGevreyOrder

/-!
# `QGevreyOrder`, step 28 of 41: `coeff_le_of_qGevreyBound`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 coeff_le_of_qGevreyBound
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

section Positive

/-- **Bound form ⇒ an eventual bound on the leading coefficient.**  The `C·Aⁿ`
prefactor contributes degree `≤ 1` in `n`, which the `n²` denominator washes
out. -/
theorem coeff_le_of_qGevreyBound {q u : ℝ} (hq : 1 < q) {c : ℕ → ℝ}
    (hc : QGevreyBound q u c) (hpos : ∀ n, 0 < c n) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, 2 * logb q (c n) / (n : ℝ) ^ 2 ≤ u + ε := by
  obtain ⟨C, A, hC, hA, hbd⟩ := hc
  have hq0 : (0 : ℝ) < q := by linarith
  have hlogq : 0 < Real.log q := Real.log_pos hq
  -- the majorant, which tends to `u`
  have hlim : Tendsto (fun n : ℕ =>
      2 * logb q C / (n : ℝ) ^ 2 + 2 * logb q A / (n : ℝ) + u) atTop (𝓝 (0 + 0 + u)) := by
    refine Tendsto.add (Tendsto.add ?_ ?_) tendsto_const_nhds
    · exact Tendsto.div_atTop tendsto_const_nhds
        ((tendsto_pow_atTop (by norm_num : 2 ≠ 0)).comp tendsto_natCast_atTop_atTop)
    · exact Tendsto.div_atTop tendsto_const_nhds tendsto_natCast_atTop_atTop
  have hev : ∀ᶠ n : ℕ in atTop,
      2 * logb q C / (n : ℝ) ^ 2 + 2 * logb q A / (n : ℝ) + u ≤ u + ε := by
    have hmem : ∀ᶠ z in 𝓝 (0 + 0 + u), z ≤ u + ε := by
      filter_upwards [Iio_mem_nhds (show (0 : ℝ) + 0 + u < u + ε by linarith)] with z hz
      exact le_of_lt hz
    exact hlim.eventually hmem
  filter_upwards [hev, eventually_ge_atTop 1] with n hn hn1
  have hnR : (0 : ℝ) < (n : ℝ) := by exact_mod_cast hn1
  have hn2 : (0 : ℝ) < (n : ℝ) ^ 2 := by positivity
  -- expand the logarithm of the majorant
  have hlogprod : Real.log (C * A ^ n * q ^ (u * (n : ℝ) ^ 2 / 2))
      = Real.log C + (n : ℝ) * Real.log A + (u * (n : ℝ) ^ 2 / 2) * Real.log q := by
    rw [Real.log_mul (by positivity) (ne_of_gt (Real.rpow_pos_of_pos hq0 _)),
      Real.log_mul (ne_of_gt hC) (by positivity), Real.log_pow, Real.log_rpow hq0]
  have hmono : Real.log (c n) ≤ Real.log (C * A ^ n * q ^ (u * (n : ℝ) ^ 2 / 2)) := by
    have := hbd n
    rw [Real.norm_of_nonneg (hpos n).le] at this
    exact Real.log_le_log (hpos n) this
  rw [hlogprod] at hmono
  -- divide through by `log q` and by `n²`
  unfold logb
  rw [div_le_iff₀ hn2]
  have hdiv : Real.log (c n) / Real.log q
      ≤ Real.log C / Real.log q + (n : ℝ) * (Real.log A / Real.log q)
        + u * (n : ℝ) ^ 2 / 2 := by
    rw [div_le_iff₀ hlogq]
    have : Real.log C / Real.log q * Real.log q = Real.log C := div_mul_cancel₀ _ (ne_of_gt hlogq)
    have hA' : Real.log A / Real.log q * Real.log q = Real.log A :=
      div_mul_cancel₀ _ (ne_of_gt hlogq)
    nlinarith [hmono, this, hA']
  have hn' : 2 * logb q C / (n : ℝ) ^ 2 * (n : ℝ) ^ 2 = 2 * logb q C :=
    div_mul_cancel₀ _ (ne_of_gt hn2)
  have hn'' : 2 * logb q A / (n : ℝ) * (n : ℝ) = 2 * logb q A :=
    div_mul_cancel₀ _ (ne_of_gt hnR)
  have hnn2 : (n : ℝ) * (n : ℝ) = (n : ℝ) ^ 2 := by ring
  unfold logb at hn' hn'' hn
  nlinarith [hdiv, hn, hn', hn'', hnn2, hn2, hnR]
end Positive

end QGevreyOrder
