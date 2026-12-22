import QOU.Transcendental.MathlibExt.QGevreyOrder.SlopeKCoeffOrderHalf

/-!
# `QGevreyOrder`, step 27 of 41: `qGevreyBound_of_isQGevreyOrder`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 qGevreyBound_of_isQGevreyOrder
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-! ## MI-4 — the `≥` direction under positivity, and `cauchyMul_order` discharged there

`cauchyMul_order` above is stated for an arbitrary normed field and carries the
`NoCancellation` hypothesis its `≥` half genuinely needs; in that generality the
half is still open.  This section closes it in the **positive real** regime — the
one the MI-2 numerics were run in ("positive/no-cancel coefficients") — and on
the way shows `NoCancellation` is satisfiable at all.

* `noCancellation_of_pos` — for `0 < a n`, `0 < b n` the hypothesis holds with
  `c = 1`, because a sum of positive terms dominates each of its terms.  So
  `NoCancellation` is not vacuous and the general theorem has content.
* `cauchyMul_order_of_pos` — the full law, **proved**, for positive real
  coefficients.  Its conclusion is `cauchyMul_order`'s on exactly the instances
  `noCancellation_of_pos` supplies, so it is a partial discharge of that theorem,
  not a parallel statement.

Positivity makes the sum dominate each of its terms, so it is enough to name the
term at the maximiser of `θ ↦ sθ² + t(1−θ)²`; along `kₙ = ⌊θn⌋` the `≥` half is
then a composition of limits,

    2·log_q(a_{kₙ}·b_{n−kₙ}) / n²
      = (2·log_q a_{kₙ}/kₙ²)·(kₙ/n)² + (2·log_q b_{n−kₙ}/(n−kₙ)²)·((n−kₙ)/n)²
      → s·θ² + t·(1−θ)².

The maximiser reads off `cauchyEnvelope`'s closed form: an endpoint `θ ∈ {0,1}`
in the convex (`max`) branch, `θ = t/(s+t)` in the concave one, where
`sθ² + t(1−θ)² = st/(s+t)` exactly.  Degenerate concave sub-cases (`s = 0`,
`t = 0`, `s + t = 0`) all have envelope `0` and take an endpoint, so no `θ`
outside `[0,1]` is ever formed and `s + t = 0` is never divided by.

The `≤` half is not redone here: it is `cauchyMul_bound` above, consumed through
the two bridges `qGevreyBound_of_isQGevreyOrder` and `coeff_le_of_qGevreyBound`. -/

section Positive

/-! ### Bridges between the limit form and `QGevreyBound` -/

/-- **Limit form ⇒ bound form at an inflated slope.**  The finitely many indices
where the eventual bound has not yet kicked in are absorbed into `C`; no
geometric factor is needed, so `A = 1`. -/
theorem qGevreyBound_of_isQGevreyOrder {q s : ℝ} (hq : 1 < q) {a : ℕ → K}
    (ha : IsQGevreyOrder q s a) {ε : ℝ} (hε : 0 < ε) :
    QGevreyBound q (s + ε) a := by
  have hq0 : (0 : ℝ) < q := by linarith
  have hlogq : 0 < Real.log q := Real.log_pos hq
  obtain ⟨N₀, hN₀⟩ := eventually_atTop.mp (order_eventually_le ha hε)
  have hnn : ∀ k : ℕ, (0 : ℝ) ≤ ‖a k‖ / q ^ ((s + ε) * (k : ℝ) ^ 2 / 2) := fun k =>
    div_nonneg (norm_nonneg _) (Real.rpow_pos_of_pos hq0 _).le
  refine ⟨1 + ∑ k ∈ Finset.range (max N₀ 1), ‖a k‖ / q ^ ((s + ε) * (k : ℝ) ^ 2 / 2), 1,
    by linarith [Finset.sum_nonneg (fun k (_ : k ∈ Finset.range (max N₀ 1)) => hnn k)],
    one_pos, fun n => ?_⟩
  rw [one_pow, mul_one]
  rcases lt_or_ge n (max N₀ 1) with hlt | hge
  · -- initial segment: the constant already contains this very ratio
    have hsingle := Finset.single_le_sum (f := fun k : ℕ =>
      ‖a k‖ / q ^ ((s + ε) * (k : ℝ) ^ 2 / 2)) (fun k _ => hnn k) (Finset.mem_range.mpr hlt)
    rw [div_le_iff₀ (Real.rpow_pos_of_pos hq0 _)] at hsingle
    nlinarith [(Real.rpow_pos_of_pos hq0 ((s + ε) * (n : ℝ) ^ 2 / 2))]
  · -- tail: the defining limit gives the bound outright, with constant `1`
    have hn1 : 1 ≤ n := le_trans (le_max_right N₀ 1) hge
    have hn2 : (0 : ℝ) < (n : ℝ) ^ 2 := by
      have : (0 : ℝ) < (n : ℝ) := by exact_mod_cast hn1
      positivity
    have hbound := hN₀ n (le_trans (le_max_left N₀ 1) hge)
    unfold logb at hbound
    rw [div_le_iff₀ hn2] at hbound
    have hhalf : Real.log ‖a n‖ / Real.log q ≤ (s + ε) * (n : ℝ) ^ 2 / 2 := by linarith
    rw [div_le_iff₀ hlogq] at hhalf
    have hkey : ‖a n‖ ≤ q ^ ((s + ε) * (n : ℝ) ^ 2 / 2) := Real.le_rpow_of_log_le hq0 hhalf
    nlinarith [(Real.rpow_pos_of_pos hq0 ((s + ε) * (n : ℝ) ^ 2 / 2)),
      Finset.sum_nonneg (fun k (_ : k ∈ Finset.range (max N₀ 1)) => hnn k)]
end Positive

end QGevreyOrder
