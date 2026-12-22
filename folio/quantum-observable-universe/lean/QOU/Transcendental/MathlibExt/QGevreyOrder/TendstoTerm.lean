import QOU.Transcendental.MathlibExt.QGevreyOrder.TendstoLogbComp

/-!
# `QGevreyOrder`, step 35 of 41: `tendsto_term`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 tendsto_term
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

section Positive

/-- The two index contributions add, because `log` turns the selected term's
product into a sum (both factors are positive). -/
theorem tendsto_term {q : ℝ} {a b : ℕ → ℝ} (ha0 : ∀ n, 0 < a n) (hb0 : ∀ n, 0 < b n)
    (k : ℕ → ℕ) {ca cb : ℝ}
    (hA : Tendsto (fun n : ℕ => 2 * logb q (a (k n)) / (n : ℝ) ^ 2) atTop (𝓝 ca))
    (hB : Tendsto (fun n : ℕ => 2 * logb q (b (n - k n)) / (n : ℝ) ^ 2) atTop (𝓝 cb)) :
    Tendsto (fun n : ℕ => 2 * logb q (a (k n) * b (n - k n)) / (n : ℝ) ^ 2)
      atTop (𝓝 (ca + cb)) := by
  refine Tendsto.congr' ?_ (hA.add hB)
  filter_upwards with n
  rw [logb_mul' (ne_of_gt (ha0 _)) (ne_of_gt (hb0 _))]
  ring
end Positive

end QGevreyOrder
