import QOU.Transcendental.MathlibExt.QGevreyOrder.CauchyMulOrderOfPos

/-!
# `QGevreyOrder`, step 38 of 41: `cauchyMul_order`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 cauchyMul_order
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

section Positive

end Positive

/-- **[MI-2, PROVED — the general convolution order law, sorry-free] Convolution
    order = envelope, for everywhere-nonzero factors with non-cancellation.**
    Over any normed field `K`, under the Cauchy product the q-Gevrey order is the
    dominant-balance ENVELOPE `cauchyEnvelope s t` (`= max s t` when not both
    `≤ 0`; `= s·t/(s+t)` when both `≤ 0`), NOT the additive `s + t` of the MI-1
    stub.

    **Both hypotheses are load-bearing, and `NoCancellation` alone is NOT
    sufficient.** The theorem needs:

    * `hnc : NoCancellation a b` — else the `q^{n²}` / formal-inverse pair (equal
      positive orders, unit-sequence product of order `0`) refutes the `≥` half
      (`not_noCancellation_of_cauchyMul_eventually_zero`);
    * `ha0`/`hb0`, the factors are **everywhere nonzero** — else the degenerate
      `b ≡ 0` witness satisfies `NoCancellation` *vacuously* (`a ⋆ b = 0`, so
      `c·‖a_k‖·‖b_{n-k}‖ = 0 ≤ 0`) yet breaks the conclusion (order `0 ≠ max s 0`),
      as `cauchyMul_order_noCancellation_insufficient` proves. `NoCancellation`
      controls the product's norm against its summands; it says nothing when a
      *factor* vanishes.

    **Proof — reduction to the positive case, no separate saddle argument.** With
    the factors nonzero the norm sequences `A = ‖a‖`, `B = ‖b‖` are strictly
    positive, so `cauchyMul_order_of_pos` gives `A ⋆ B` order `cauchyEnvelope s t`
    (that lemma already carries the interior-saddle `θ* = t/(s+t)` construction).
    The genuine product's norm is sandwiched
    `(c/(n+1))·(A ⋆ B)_n ≤ ‖(a⋆b)_n‖ ≤ (A ⋆ B)_n` — upper by the triangle bound
    `cauchyMul_norm_le_sum`, lower by summing `hnc` over the `n+1` indices — and
    the `n+1` factor contributes `O(log n)` to the exponent, washed out by the
    `n²` denominator. Sorry-free; axioms `[propext, Classical.choice, Quot.sound]`. -/
theorem cauchyMul_order {q s t : ℝ} {a b : ℕ → K}
    (ha : IsQGevreyOrder q s a) (hb : IsQGevreyOrder q t b)
    (hq : 1 < q) (hnc : NoCancellation a b)
    (ha0 : ∀ n, a n ≠ 0) (hb0 : ∀ n, b n ≠ 0) :
    IsQGevreyOrder q (cauchyEnvelope s t) (cauchyMul a b) := by
  set A : ℕ → ℝ := fun n => ‖a n‖ with hAdef
  set B : ℕ → ℝ := fun n => ‖b n‖ with hBdef
  have hA0 : ∀ n, 0 < A n := fun n => norm_pos_iff.mpr (ha0 n)
  have hB0 : ∀ n, 0 < B n := fun n => norm_pos_iff.mpr (hb0 n)
  have hlogq : 0 < Real.log q := Real.log_pos hq
  -- the norm sequences carry the same orders (definitionally)
  have haA : IsQGevreyOrder q s A := by rw [isQGevreyOrder_pos hA0]; exact ha
  have hbB : IsQGevreyOrder q t B := by rw [isQGevreyOrder_pos hB0]; exact hb
  -- positive-case law applied to the norm sequences (includes the interior saddle)
  have hP : IsQGevreyOrder q (cauchyEnvelope s t) (cauchyMul A B) :=
    cauchyMul_order_of_pos haA hbB hq hA0 hB0
  have hPpos : ∀ n, 0 < cauchyMul A B n := fun n => cauchyMul_pos hA0 hB0 n
  have hPR : Tendsto (fun n : ℕ => 2 * logb q (cauchyMul A B n) / (n : ℝ) ^ 2)
      atTop (𝓝 (cauchyEnvelope s t)) := (isQGevreyOrder_pos hPpos).mp hP
  -- upper: ‖a⋆b‖ ≤ A⋆B  (triangle bound; the two sums coincide)
  have hUpper : ∀ n, ‖cauchyMul a b n‖ ≤ cauchyMul A B n := by
    intro n
    have h := cauchyMul_norm_le_sum a b n
    simpa [cauchyMul, hAdef, hBdef] using h
  -- lower: c·(A⋆B) ≤ (n+1)·‖a⋆b‖  (sum hnc over the n+1 indices)
  obtain ⟨c, hc, hbound⟩ := hnc
  have hLower : ∀ᶠ n : ℕ in atTop,
      c * cauchyMul A B n ≤ ((n : ℝ) + 1) * ‖cauchyMul a b n‖ := by
    filter_upwards [hbound] with n hn
    have hsum : ∑ k ∈ Finset.range (n + 1), c * (‖a k‖ * ‖b (n - k)‖)
        ≤ ∑ _k ∈ Finset.range (n + 1), ‖cauchyMul a b n‖ :=
      Finset.sum_le_sum (fun k hk => hn k hk)
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, ← Finset.mul_sum] at hsum
    have hAB : ∑ k ∈ Finset.range (n + 1), (‖a k‖ * ‖b (n - k)‖) = cauchyMul A B n := by
      simp [cauchyMul, hAdef, hBdef]
    rw [hAB] at hsum
    push_cast at hsum ⊢
    linarith [hsum]
  -- eventual positivity of the genuine convolution norm (from the lower bound)
  have hMpos : ∀ᶠ n : ℕ in atTop, 0 < ‖cauchyMul a b n‖ := by
    filter_upwards [hLower] with n hn
    have hcp : 0 < c * cauchyMul A B n := mul_pos hc (hPpos n)
    have hn1' : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    nlinarith [hn, hcp, hn1']
  -- the `n+1` factor is `O(log n)` in the exponent: 2·log_q(n+1)/n² → 0
  have hlogn : Tendsto (fun n : ℕ => 2 * logb q ((n : ℝ) + 1) / (n : ℝ) ^ 2)
      atTop (𝓝 0) := by
    have hmaj : Tendsto (fun n : ℕ => (2 / Real.log q) * (1 / (n : ℝ))) atTop (𝓝 0) := by
      simpa using (tendsto_one_div_atTop_nhds_zero_nat).const_mul (2 / Real.log q)
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hmaj ?_ ?_
    · filter_upwards [eventually_ge_atTop 1] with n hn
      have hn1 : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
      have hln : 0 ≤ Real.log ((n : ℝ) + 1) := Real.log_nonneg (by linarith)
      have hlb : (0 : ℝ) ≤ logb q ((n : ℝ) + 1) := div_nonneg hln hlogq.le
      positivity
    · filter_upwards [eventually_ge_atTop 1] with n hn
      have hn1 : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
      have hnpos : (0 : ℝ) < (n : ℝ) := by linarith
      have hn2pos : (0 : ℝ) < (n : ℝ) ^ 2 := pow_pos hnpos 2
      have hDpos : (0 : ℝ) < Real.log q * (n : ℝ) ^ 2 := mul_pos hlogq hn2pos
      have hlog_le : Real.log ((n : ℝ) + 1) ≤ (n : ℝ) := by
        have := Real.log_le_sub_one_of_pos (show (0 : ℝ) < (n : ℝ) + 1 by linarith)
        linarith
      have e1 : 2 * logb q ((n : ℝ) + 1) / (n : ℝ) ^ 2
          = 2 * Real.log ((n : ℝ) + 1) / (Real.log q * (n : ℝ) ^ 2) := by
        unfold logb; field_simp
      have e2 : 2 / Real.log q * (1 / (n : ℝ))
          = 2 * (n : ℝ) / (Real.log q * (n : ℝ) ^ 2) := by
        field_simp
      rw [e1, e2, div_le_iff₀ hDpos, div_mul_cancel₀ _ (ne_of_gt hDpos)]
      linarith [hlog_le]
  -- squeeze the log-coefficient of `‖a⋆b‖` between two sequences → envelope
  rw [IsQGevreyOrder]
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le'
    (g := fun n : ℕ => 2 * logb q c / (n : ℝ) ^ 2
            + 2 * logb q (cauchyMul A B n) / (n : ℝ) ^ 2
            - 2 * logb q ((n : ℝ) + 1) / (n : ℝ) ^ 2)
    ?_ hPR ?_ ?_
  · -- lower majorant → 0 + envelope − 0 = envelope
    simpa using (((tendsto_logb_const (q := q) c).add hPR).sub hlogn)
  · -- lower ≤ actual
    filter_upwards [hLower, hMpos] with n hn hMn
    have hcp : 0 < c * cauchyMul A B n := mul_pos hc (hPpos n)
    have hn1pos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    have hmono : logb q (c * cauchyMul A B n)
        ≤ logb q (((n : ℝ) + 1) * ‖cauchyMul a b n‖) := logb_le_logb hq hcp hn
    rw [logb_mul' (ne_of_gt hc) (ne_of_gt (hPpos n)),
        logb_mul' (ne_of_gt hn1pos) (ne_of_gt hMn)] at hmono
    rw [← add_div, ← sub_div]
    gcongr
    linarith [hmono]
  · -- actual ≤ upper
    filter_upwards [hMpos] with n hMn
    gcongr
    exact logb_le_logb hq hMn (hUpper n)

end QGevreyOrder
