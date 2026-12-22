import QOU.Transcendental.MathlibExt.QGevreyOrder.CauchyMulBound

/-!
# `QGevreyOrder`, step 9 of 41: `not_noCancellation_of_cauchyMul_eventually_zero`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 not_noCancellation_of_cauchyMul_eventually_zero
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-- **Non-cancellation of the dominant convolution term.**  There is a fixed
    `c > 0` such that, eventually, the convolution dominates *every* one of its
    own summands: `c·‖a_k‖·‖b_{n−k}‖ ≤ ‖(a⋆b)_n‖` for all `k ≤ n`.

    This is the hypothesis the `≥` direction of the order law needs, and it is a
    genuine hypothesis, not bookkeeping: it constrains only the *norm* of the
    product against the norms of its summands, saying nothing about the product's
    order, so assuming it does not assume the conclusion.  In a general normed
    field the summands can cancel; `not_noCancellation_of_cauchyMul_eventually_zero`
    below is the extreme case, and `q^{n²} ⋆ (q^{n²})⁻¹` realises it. -/
def NoCancellation (a b : ℕ → K) : Prop :=
  ∃ c > 0, ∀ᶠ n in atTop, ∀ k ∈ Finset.range (n + 1),
    c * (‖a k‖ * ‖b (n - k)‖) ≤ ‖cauchyMul a b n‖

/-- **The non-cancellation hypothesis has teeth.**  If the convolution
    eventually vanishes while some summand does not, `NoCancellation` fails —
    so it is not satisfied automatically, and the `≥` direction genuinely
    depends on it.

    This is the shape of the counterexample recorded in
    `computations/qbeta/cauchymul_order_cancellation_witness.py`: taking
    `a n = q^{n²}` (positive order) and `b` its formal inverse (the computation
    shows `log_q‖b n‖/n² → 1`, so `b` carries the SAME positive order), the
    Cauchy product is the unit sequence `(1,0,0,…)` — order `0`, while
    `cauchyEnvelope s t > 0` for `s, t > 0`.  Two factors of equal positive
    order whose product has order `0`. -/
theorem not_noCancellation_of_cauchyMul_eventually_zero {a b : ℕ → K}
    (hz : ∀ᶠ n in atTop, cauchyMul a b n = 0)
    (hne : ∀ᶠ n in atTop, ∃ k ∈ Finset.range (n + 1), a k * b (n - k) ≠ 0) :
    ¬ NoCancellation a b := by
  rintro ⟨c, hc, hbound⟩
  obtain ⟨n, ⟨hzn, hnen⟩, hbn⟩ := ((hz.and hne).and hbound).exists
  obtain ⟨k, hk, hkne⟩ := hnen
  have hpos : 0 < ‖a k‖ * ‖b (n - k)‖ := by
    rw [← norm_mul]; exact norm_pos_iff.mpr hkne
  have := hbn k hk
  rw [hzn, norm_zero] at this
  exact absurd this (not_le.mpr (mul_pos hc hpos))

end QGevreyOrder
