import QOU.Transcendental.MassTheory.QRogersPentagonEstimate
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `-Li₂^q(-x)` is positive

For real `q > 0` and `0 < x < max(q, q⁻¹)` the series of the symmetric `q`-dilogarithm converges
absolutely at `-x`, and `-Li₂^q(-x) > 0`. At `q = 1` the range is `0 < x < 1`.

Archimedean step: T2 neg_Li2q_neg_pos

**Why.** `-Li₂^q(-x) = Σ (-1)ⁿ aₙ` with `aₙ = xⁿ⁺¹ / ((n+1) [n+1]_q) > 0`. Since
`[n+2]_q = q [n+1]_q + q⁻⁽ⁿ⁺¹⁾` and the same with `q` and `q⁻¹` exchanged, `[n+2]_q ≥ max(q, q⁻¹) [n+1]_q`.
So the ratio of two terms is at most `x / max(q, q⁻¹) < 1`. The series is alternating with decreasing
terms, and its sum is at least `a₀ - a₁ > 0`.

LaTeX label: `prop:short-smoothings-volume-zero`
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.NegLi2qPositive

open QRogersPentagonEstimate SymQIntReciprocalBound

/-- **`-Li₂^q(-x) > 0`** for `0 < x < max(q, q⁻¹)`, with absolute convergence of the series. -/
theorem neg_Li2q_neg_pos {q x : ℝ} (hq : 0 < q) (hx : 0 < x) (hxq : x < max q q⁻¹) :
    Summable (fun n : ℕ => |(-x) ^ (n + 1) / (((n : ℝ) + 1) * symQInt q (n + 1))|) ∧
      0 < -Li2q q (-x) := by
  set M := max q q⁻¹ with hM
  have hM0 : 0 < M := lt_max_of_lt_left hq
  have hpos : ∀ n : ℕ, 0 < symQInt q (n + 1) := fun n =>
    inv_pos.1 (inv_symQInt_bound hq (Nat.succ_pos n)).1
  have hstep : ∀ n : ℕ, M * symQInt q (n + 1) ≤ symQInt q (n + 2) := by
    intro n
    have hS : ∀ T : ℝ, T / q ^ (n + 1) = q⁻¹ * (T / q ^ n) := fun T => by rw [pow_succ]; field_simp
    have h1 : symQInt q (n + 2) = q * symQInt q (n + 1) + (q ^ (n + 1))⁻¹ := by
      have e : ∑ k ∈ Finset.range (n + 2), (q ^ 2) ^ k =
          q ^ 2 * ∑ k ∈ Finset.range (n + 1), (q ^ 2) ^ k + 1 := by
        rw [Finset.sum_range_succ', Finset.mul_sum, pow_zero]
        exact congrArg (· + 1) (Finset.sum_congr rfl fun k _ => pow_succ' _ _)
      rw [symQInt, symQInt, e, show n + 2 - 1 = n + 1 from rfl, Nat.add_sub_cancel, add_div, hS,
        one_div]
      congr 1
      field_simp
    have h2 : symQInt q (n + 2) = q⁻¹ * symQInt q (n + 1) + q ^ (n + 1) := by
      rw [symQInt, symQInt, Finset.sum_range_succ _ (n + 1), show n + 2 - 1 = n + 1 from rfl,
        Nat.add_sub_cancel, add_div, hS]
      congr 1
      rw [div_eq_iff (pow_ne_zero _ hq.ne')]
      ring
    rcases max_choice q q⁻¹ with h | h
    · rw [hM, h, h1]; have := inv_pos.2 (pow_pos hq (n + 1)); linarith
    · rw [hM, h, h2]; have := pow_pos hq (n + 1); linarith
  let a : ℕ → ℝ := fun n => x ^ (n + 1) / (((n : ℝ) + 1) * symQInt q (n + 1))
  have ha : ∀ n, 0 < a n := fun n =>
    div_pos (pow_pos hx _) (mul_pos (by positivity) (hpos n))
  have hr0 : 0 < x / M := div_pos hx hM0
  have hr1 : x / M < 1 := (div_lt_one hM0).2 hxq
  have hratio : ∀ n, a (n + 1) ≤ x / M * a n := fun n => by
    have h3 : ((n : ℝ) + 1) * (M * symQInt q (n + 1)) ≤ ((n : ℝ) + 1 + 1) * symQInt q (n + 2) :=
      mul_le_mul (by linarith) (hstep n) (mul_pos hM0 (hpos n)).le (by positivity)
    have h4 : 0 < ((n : ℝ) + 1) * (M * symQInt q (n + 1)) :=
      mul_pos (by positivity) (mul_pos hM0 (hpos n))
    calc a (n + 1) = x ^ (n + 2) / (((n : ℝ) + 1 + 1) * symQInt q (n + 2)) := by
          simp only [a]; push_cast; rfl
      _ ≤ x ^ (n + 2) / (((n : ℝ) + 1) * (M * symQInt q (n + 1))) :=
          div_le_div_of_nonneg_left (pow_pos hx _).le h4 h3
      _ = x / M * a n := by
          have := (hpos n).ne'
          have := hM0.ne'
          simp only [a]; field_simp; ring
  have hlt : ∀ n, a (n + 1) < a n := fun n =>
    (hratio n).trans_lt (by nlinarith [ha n])
  have hsum : Summable a := by
    refine Summable.of_nonneg_of_le (fun n => (ha n).le) (f := fun n => a 0 * (x / M) ^ n)
      (fun n => ?_) ((summable_geometric_of_lt_one hr0.le hr1).mul_left _)
    induction n with
    | zero => simp
    | succ n ih =>
      calc a (n + 1) ≤ x / M * a n := hratio n
        _ ≤ x / M * (a 0 * (x / M) ^ n) := mul_le_mul_of_nonneg_left ih hr0.le
        _ = a 0 * (x / M) ^ (n + 1) := by ring
  have hterm : ∀ n : ℕ, (-x) ^ (n + 1) / (((n : ℝ) + 1) * symQInt q (n + 1)) =
      -((-1) ^ n * a n) := fun n => by
    simp only [a]; rw [neg_pow x, pow_succ (-1 : ℝ)]; ring
  have habs : ∀ n : ℕ, |(-x) ^ (n + 1) / (((n : ℝ) + 1) * symQInt q (n + 1))| = a n := fun n => by
    rw [hterm, abs_neg, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, abs_of_pos (ha n)]
  refine ⟨by simpa only [habs] using hsum, ?_⟩
  have hs : Summable fun n : ℕ => (-1) ^ n * a n := by
    refine Summable.of_norm (hsum.congr fun n => ?_)
    rw [Real.norm_eq_abs, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, abs_of_pos (ha n)]
  have hL : -Li2q q (-x) = ∑' n : ℕ, (-1) ^ n * a n := by
    rw [Li2q, tsum_congr hterm, tsum_neg, neg_neg]
  have hle := Antitone.alternating_series_le_tendsto hs.hasSum.tendsto_sum_nat
    (antitone_nat_of_succ_le fun n => (hlt n).le) 1
  rw [hL]
  refine lt_of_lt_of_le ?_ hle
  simp only [mul_one, Finset.sum_range_succ, Finset.sum_range_zero, zero_add, pow_zero, one_mul,
    pow_one, neg_mul]
  linarith [hlt 0]

end QOU.Transcendental.MassTheory.NegLi2qPositive
