import QOU.Transcendental.MathlibExt.QGevreyOrder.LogbSlopeKCoeff

/-!
# `QGevreyOrder`, step 24 of 41: `slopeKCoeff_order`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 slopeKCoeff_order
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-- **The slope-`k` model has q-Gevrey order `1/k`, hence LEVEL `k` = its slope.**

`L_k = z^kσ − 1` has Newton points `(0,0)`, `(1,k)`, so slope `k`. Its formal
solution satisfies `c_m = q^{m−k}c_{m−k}`, so `c_{jk} = q^{k j(j−1)/2}` and along
the nonzero subsequence `m = jk`

    2·log_q c_m / m²  =  (j − 1)/(k j)  →  1/k.

Order `1/k`, level `k`. The slope is `k`. **The Newton slope is the LEVEL**, for
every `k ≥ 1` — not just the two instances checked before. At `k = 1` order and
level coincide, which is why RSZ's own touchstone cannot see the distinction. -/
theorem slopeKCoeff_order (q : ℝ) (hq : 1 < q) (k : ℕ) (hk : 1 ≤ k) :
    Tendsto (fun j : ℕ => 2 * logb q (slopeKCoeff q k j) / (((k : ℝ) * j) ^ 2))
      atTop (𝓝 (1 / (k : ℝ))) := by
  have hk0 : (0:ℝ) < (k : ℝ) := by exact_mod_cast hk
  have heq : ∀ j : ℕ, 1 ≤ j →
      2 * logb q (slopeKCoeff q k j) / (((k : ℝ) * j) ^ 2)
        = 1 / (k : ℝ) - 1 / ((k : ℝ) * j) := by
    intro j hj
    have hj0 : (0:ℝ) < (j : ℝ) := by exact_mod_cast hj
    rw [logb_slopeKCoeff q hq k j]
    field_simp
  have hlim : Tendsto (fun j : ℕ => 1 / (k : ℝ) - 1 / ((k : ℝ) * j)) atTop (𝓝 (1 / (k : ℝ))) := by
    have h : Tendsto (fun j : ℕ => ((k : ℝ))⁻¹ * (1 / (j : ℝ))) atTop (𝓝 0) := by
      simpa using (tendsto_const_div_atTop_nhds_zero_nat (1 : ℝ)).const_mul ((k : ℝ))⁻¹
    have h2 : Tendsto (fun j : ℕ => 1 / ((k : ℝ) * j)) atTop (𝓝 0) := by
      refine h.congr fun j => ?_
      rw [one_div, one_div, mul_inv_rev]
      ring
    simpa using (tendsto_const_nhds (x := (1 / (k : ℝ)))).sub h2
  refine hlim.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with j hj
  exact (heq j hj).symm

end QGevreyOrder
