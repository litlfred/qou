/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.ThreeTermComparison.CompareSum

set_option autoImplicit false

/-!
# ThreeTermComparison: `compare`
-/

namespace MathlibExt.ThreeTerm

/-- **Comparison.** A solution of a slowly varying oscillating recurrence, with relative errors `C η²`,
stays close to an approximate solution over `C / η` steps. -/
theorem compare {κ C : ℝ} (hκ : κ < 1) (hC : 0 ≤ C) : ∃ η₀ > 0, ∀ (η ε : ℝ) (N : ℕ) (a u v : ℕ → ℝ),
    0 < η → η ≤ η₀ → 0 ≤ ε → N * η ≤ C → (∀ n ≤ N, |a n| ≤ κ) → (∀ n < N, |a (n + 1) - a n| ≤ C * η) →
    (∀ n < N, |u (n + 2) - 2 * a (n + 1) * u (n + 1) + u n| ≤ C * η ^ 2 * (|u (n + 2)| + |u (n + 1)| + |u n|)) →
    (∀ n < N, |v (n + 2) - 2 * a (n + 1) * v (n + 1) + v n| ≤ C * η ^ 2) → (∀ n ≤ N + 1, |v n| ≤ C) →
    |u 0 - v 0| ≤ ε → |u 1 - v 1| ≤ ε → ∀ n ≤ N, |u n - v n| ≤ growthConst κ (C + C ^ 2) * (1 + C ^ 2) * (ε + η) := by
  have C2 : 0 ≤ C + C ^ 2 := by positivity
  refine ⟨min 1 (1 / (2 * C + 1)), by positivity, ?_⟩
  intro η ε N a u v hη hη0 hε hN ha hda hu hv hvb h0 h1 n hn
  have η1 : η ≤ 1 := hη0.trans (min_le_left _ _)
  have η2 : C * η ^ 2 ≤ 1 / 2 := by
    have h : η * (2 * C + 1) ≤ 1 := by
      rw [← le_div_iff₀ (by positivity)]; exact hη0.trans (min_le_right _ _)
    nlinarith [mul_nonneg hC hη.le]
  have C1 : C ≤ C + C ^ 2 := by nlinarith [sq_nonneg C]
  have q := compare_sum hκ C2 η ε (C ^ 2 * η) N a u v (fun _ => C * η ^ 2) hη.le hε (hN.trans C1) (by nlinarith [sq_nonneg C]) ha
    (fun n hn => (hda n hn).trans (mul_le_mul_of_nonneg_right C1 hη.le)) (fun _ => by positivity) (fun _ _ => η2)
    (by rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
        have := mul_le_mul_of_nonneg_right hN (mul_nonneg hC hη.le)
        linarith) hu hv (fun n hn => (hvb n hn).trans C1) h0 h1 n hn
  refine q.trans ?_
  rw [mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ (growthConst_pos hκ C2).le
  nlinarith [mul_nonneg (sq_nonneg C) hε]

end MathlibExt.ThreeTerm
