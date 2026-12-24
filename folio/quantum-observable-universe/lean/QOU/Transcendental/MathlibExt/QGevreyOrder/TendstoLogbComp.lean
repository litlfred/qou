import QOU.Transcendental.MathlibExt.QGevreyOrder.TendstoLogbConst

/-!
# `QGevreyOrder`, step 34 of 41: `tendsto_logb_comp`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 tendsto_logb_comp
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

section Positive

/-- **Reindex an order limit along `u`, then rescale.**  If `uₙ → ∞` with
`uₙ/n → c`, the leading coefficient of `a` read at `uₙ` against `n²` converges to
`s·c²`.  This one computation is the whole interior (saddle) case. -/
theorem tendsto_logb_comp {q s : ℝ} {a : ℕ → ℝ}
    (ha : Tendsto (fun n : ℕ => 2 * logb q (a n) / (n : ℝ) ^ 2) atTop (𝓝 s))
    {u : ℕ → ℕ} {c : ℝ} (hu : Tendsto u atTop atTop)
    (hratio : Tendsto (fun n : ℕ => ((u n : ℕ) : ℝ) / (n : ℝ)) atTop (𝓝 c)) :
    Tendsto (fun n : ℕ => 2 * logb q (a (u n)) / (n : ℝ) ^ 2) atTop (𝓝 (s * c ^ 2)) := by
  have h1 : Tendsto (fun n : ℕ => 2 * logb q (a (u n)) / ((u n : ℕ) : ℝ) ^ 2)
      atTop (𝓝 s) := ha.comp hu
  have h2 : Tendsto (fun n : ℕ => (((u n : ℕ) : ℝ) / (n : ℝ)) ^ 2) atTop (𝓝 (c ^ 2)) :=
    hratio.pow 2
  refine Tendsto.congr' ?_ (h1.mul h2)
  filter_upwards [hu.eventually_ge_atTop 1, eventually_ge_atTop 1] with n hun hn
  have hu0 : ((u n : ℕ) : ℝ) ≠ 0 := by
    have : (0 : ℝ) < ((u n : ℕ) : ℝ) := by exact_mod_cast hun
    exact ne_of_gt this
  have hn0 : ((n : ℝ)) ≠ 0 := by
    have : (0 : ℝ) < (n : ℝ) := by exact_mod_cast hn
    exact ne_of_gt this
  field_simp
end Positive

end QGevreyOrder
