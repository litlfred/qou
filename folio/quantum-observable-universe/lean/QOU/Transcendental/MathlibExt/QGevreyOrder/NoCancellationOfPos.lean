import QOU.Transcendental.MathlibExt.QGevreyOrder.CoeffLeOfQGevreyBound

/-!
# `QGevreyOrder`, step 29 of 41: `noCancellation_of_pos`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 noCancellation_of_pos
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

section Positive

/-! ### Positivity: `NoCancellation` holds, and the law is provable -/

/-- **`NoCancellation` is satisfiable** — it holds with `c = 1` for positive real
coefficients.  Together with `not_noCancellation_of_cauchyMul_eventually_zero`
(which shows it can fail) this pins the hypothesis as a genuine side condition:
neither vacuous nor automatic. -/
theorem noCancellation_of_pos {a b : ℕ → ℝ} (ha0 : ∀ n, 0 < a n) (hb0 : ∀ n, 0 < b n) :
    NoCancellation a b := by
  refine ⟨1, one_pos, ?_⟩
  filter_upwards with n
  intro k hk
  have hkn : k ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
  rw [one_mul, Real.norm_of_nonneg (cauchyMul_pos ha0 hb0 n).le,
    Real.norm_of_nonneg (ha0 k).le, Real.norm_of_nonneg (hb0 (n - k)).le]
  exact term_le_cauchyMul ha0 hb0 hkn
end Positive

end QGevreyOrder
