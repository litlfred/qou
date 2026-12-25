import QOU.Transcendental.MathlibExt.QGevreyOrder.LogbMulPrime

/-!
# `QGevreyOrder`, step 33 of 41: `tendsto_logb_const`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 tendsto_logb_const
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

section Positive

/-- A frozen index contributes nothing to the leading coefficient — the `n²`
denominator washes a constant out.  This is what makes the endpoint cases
(`θ ∈ {0,1}`) work. -/
theorem tendsto_logb_const {q : ℝ} (x : ℝ) :
    Tendsto (fun n : ℕ => 2 * logb q x / (n : ℝ) ^ 2) atTop (𝓝 0) :=
  Tendsto.div_atTop tendsto_const_nhds
    ((tendsto_pow_atTop (by norm_num : 2 ≠ 0)).comp tendsto_natCast_atTop_atTop)
end Positive

end QGevreyOrder
