import QOU.Transcendental.MathlibExt.QGevreyOrder.CauchyMulNormLeSum

/-!
# `QGevreyOrder`, step 8 of 41: `cauchyMul_bound`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 cauchyMul_bound
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-- **Bound form of q-Gevrey growth.**  `‖a n‖ ≤ C·Aⁿ·q^{s n²/2}` — the
    "ALTERNATIVE (bound form)" of the header, made a definition.  Unlike
    `IsQGevreyOrder` this is finitary (no filter, no `log`), which is exactly why
    the `≤` half of the convolution law is provable outright in this form. -/
def QGevreyBound (q s : ℝ) (a : ℕ → K) : Prop :=
  ∃ C A : ℝ, 0 < C ∧ 0 < A ∧ ∀ n : ℕ, ‖a n‖ ≤ C * A ^ n * q ^ (s * (n : ℝ) ^ 2 / 2)

/-- **[MI-2, sorry-free] The `≤` direction of the convolution law.**  In bound
    form the upper half of `cauchyMul_order` holds **unconditionally** — no
    non-cancellation hypothesis, because bounding a sum of norms never needs to
    know that the terms fail to cancel.

    This is the half that survives the counterexample: only the `≥` direction
    was false. The proof is the docstring's own recipe with nothing deferred —
    `cauchyMul_norm_le_sum` for the triangle bound, `exponent_le_envelope` on
    each summand's Gaussian exponent, and the `(n+1)` term count absorbed into
    the geometric factor via `n + 1 ≤ 2ⁿ`. -/
theorem cauchyMul_bound {q s t : ℝ} {a b : ℕ → K} (hq : 1 < q)
    (ha : QGevreyBound q s a) (hb : QGevreyBound q t b) :
    QGevreyBound q (cauchyEnvelope s t) (cauchyMul a b) := by
  obtain ⟨Ca, Aa, hCa, hAa, ha⟩ := ha
  obtain ⟨Cb, Ab, hCb, hAb, hb⟩ := hb
  have hq0 : (0 : ℝ) < q := lt_trans zero_lt_one hq
  have hq1 : (1 : ℝ) ≤ q := le_of_lt hq
  set M := max Aa Ab with hMdef
  have hM0 : 0 < M := lt_of_lt_of_le hAa (le_max_left _ _)
  refine ⟨Ca * Cb, 2 * M, by positivity, by positivity, ?_⟩
  intro n
  -- Each summand is bounded by the same envelope-exponent expression.
  have hterm : ∀ k ∈ Finset.range (n + 1),
      ‖a k‖ * ‖b (n - k)‖
        ≤ Ca * Cb * M ^ n * q ^ (cauchyEnvelope s t * (n : ℝ) ^ 2 / 2) := by
    intro k hk
    have hkn : k ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
    have hcast : ((n - k : ℕ) : ℝ) = (n : ℝ) - (k : ℝ) := by
      rw [Nat.cast_sub hkn]
    -- Gaussian exponents: dominant balance.
    have hexp : s * (k : ℝ) ^ 2 / 2 + t * ((n - k : ℕ) : ℝ) ^ 2 / 2
        ≤ cauchyEnvelope s t * (n : ℝ) ^ 2 / 2 := by
      have hle := exponent_le_envelope s t (k := (k : ℝ)) (j := ((n - k : ℕ) : ℝ))
        (Nat.cast_nonneg k) (Nat.cast_nonneg _)
      have hsum : (k : ℝ) + ((n - k : ℕ) : ℝ) = (n : ℝ) := by rw [hcast]; ring
      rw [hsum] at hle
      linarith
    -- Geometric factors: both bounded by the common ratio M.
    have hgeo : Aa ^ k * Ab ^ (n - k) ≤ M ^ n := by
      calc Aa ^ k * Ab ^ (n - k)
          ≤ M ^ k * M ^ (n - k) :=
            mul_le_mul (pow_le_pow_left₀ hAa.le (le_max_left _ _) k)
              (pow_le_pow_left₀ hAb.le (le_max_right _ _) _) (by positivity) (by positivity)
        _ = M ^ n := by rw [← pow_add, Nat.add_sub_cancel' hkn]
    calc ‖a k‖ * ‖b (n - k)‖
        ≤ (Ca * Aa ^ k * q ^ (s * (k : ℝ) ^ 2 / 2))
            * (Cb * Ab ^ (n - k) * q ^ (t * ((n - k : ℕ) : ℝ) ^ 2 / 2)) :=
          mul_le_mul (ha k) (hb (n - k)) (norm_nonneg _) (by positivity)
      _ = (Ca * Cb) * (Aa ^ k * Ab ^ (n - k))
            * q ^ (s * (k : ℝ) ^ 2 / 2 + t * ((n - k : ℕ) : ℝ) ^ 2 / 2) := by
          rw [Real.rpow_add hq0]; ring
      _ ≤ (Ca * Cb) * M ^ n * q ^ (cauchyEnvelope s t * (n : ℝ) ^ 2 / 2) := by
          have h1 : q ^ (s * (k : ℝ) ^ 2 / 2 + t * ((n - k : ℕ) : ℝ) ^ 2 / 2)
              ≤ q ^ (cauchyEnvelope s t * (n : ℝ) ^ 2 / 2) :=
            Real.rpow_le_rpow_of_exponent_le hq1 hexp
          have h2 : (0 : ℝ) ≤ Ca * Cb := by positivity
          have h3 : (0 : ℝ) ≤ q ^ (s * (k : ℝ) ^ 2 / 2 + t * ((n - k : ℕ) : ℝ) ^ 2 / 2) :=
            Real.rpow_nonneg hq0.le _
          exact mul_le_mul (mul_le_mul_of_nonneg_left hgeo h2) h1 h3 (by positivity)
  -- The term count `n + 1 ≤ 2ⁿ` is absorbed into the geometric factor.
  have hcount : ((n : ℝ) + 1) ≤ (2 : ℝ) ^ n := by
    have := Nat.lt_two_pow_self (n := n)
    have : (n : ℝ) + 1 ≤ ((2 ^ n : ℕ) : ℝ) := by exact_mod_cast this
    simpa using this
  calc ‖cauchyMul a b n‖
      ≤ ∑ k ∈ Finset.range (n + 1), ‖a k‖ * ‖b (n - k)‖ := cauchyMul_norm_le_sum a b n
    _ ≤ ∑ _k ∈ Finset.range (n + 1),
          Ca * Cb * M ^ n * q ^ (cauchyEnvelope s t * (n : ℝ) ^ 2 / 2) :=
        Finset.sum_le_sum hterm
    _ = ((n : ℝ) + 1) * (Ca * Cb * M ^ n * q ^ (cauchyEnvelope s t * (n : ℝ) ^ 2 / 2)) := by
        rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]; push_cast; ring
    _ ≤ Ca * Cb * (2 * M) ^ n * q ^ (cauchyEnvelope s t * (n : ℝ) ^ 2 / 2) := by
        have hbase : (0 : ℝ) ≤ Ca * Cb * M ^ n
            * q ^ (cauchyEnvelope s t * (n : ℝ) ^ 2 / 2) := by
          have := Real.rpow_nonneg hq0.le (cauchyEnvelope s t * (n : ℝ) ^ 2 / 2)
          positivity
        rw [mul_pow]
        have hrw : Ca * Cb * ((2 : ℝ) ^ n * M ^ n)
            * q ^ (cauchyEnvelope s t * (n : ℝ) ^ 2 / 2)
            = (2 : ℝ) ^ n * (Ca * Cb * M ^ n
                * q ^ (cauchyEnvelope s t * (n : ℝ) ^ 2 / 2)) := by ring
        rw [hrw]
        exact mul_le_mul_of_nonneg_right hcount hbase

end QGevreyOrder
