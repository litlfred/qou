import MathlibExt.MertensConvolutionBound
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-!
# The Mertens bound in integers and with real exponents

Step of `QOU.Transcendental.MathlibExt.SummatoryContinuation`; bean qou-pddf.

Archimedean step: T2 mertensSqrtBound_iff
-/

set_option autoImplicit false

namespace SummatoryContinuation

open Filter Topology Asymptotics Set Complex

open MertensConvolution in
/-- The square-root bound in integers is the family of bounds `O(n^σ)`, `σ > 1/2`. -/
theorem mertensSqrtBound_iff : MertensSqrtBound ↔
    ∀ σ : ℝ, 1 / 2 < σ → (fun n : ℕ => ∑ k ∈ Finset.Icc 1 n,
      (ArithmeticFunction.moebius k : ℂ)) =O[atTop] fun n : ℕ => (n : ℝ) ^ σ := by
  have e : ∀ n : ℕ, ∑ j ∈ Finset.Icc 1 n, (ArithmeticFunction.moebius j : ℂ)
      = ((mertens n : ℤ) : ℂ) := fun n => by simp [mertens]
  simp only [e]
  constructor
  · intro h σ hσ
    obtain ⟨k, hk⟩ := exists_nat_gt (1 / (σ - 1 / 2))
    have hd : 0 < σ - 1 / 2 := by linarith
    have hk0 : (0 : ℝ) < k := (by positivity : (0 : ℝ) < 1 / (σ - 1 / 2)).trans hk
    have hkn : 0 < k := by exact_mod_cast hk0
    obtain ⟨C, hC⟩ := h k hkn
    have hr : ((k : ℝ) + 1) / (2 * k) ≤ σ := by
      have := (div_lt_iff₀ hd).1 hk
      rw [div_le_iff₀ (by positivity)]; nlinarith
    refine IsBigO.of_bound ((C : ℝ) ^ (1 / (2 * k : ℝ))) ?_
    filter_upwards [eventually_ge_atTop 1] with n hn
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
    have hc : ((mertens n : ℤ) : ℝ) ^ (2 * k) ≤ (C : ℝ) * (n : ℝ) ^ (k + 1) := by
      exact_mod_cast hC n
    have h2k : (0 : ℝ) < 2 * k := by positivity
    rw [Complex.norm_intCast, Real.norm_of_nonneg (by positivity)]
    have : |((mertens n : ℤ) : ℝ)| = (((mertens n : ℤ) : ℝ) ^ (2 * k)) ^ (1 / (2 * k : ℝ)) := by
      rw [← Even.pow_abs (even_two_mul k), ← Real.rpow_natCast, ← Real.rpow_mul (abs_nonneg _)]
      push_cast; rw [mul_one_div_cancel h2k.ne', Real.rpow_one]
    rw [this]
    refine (Real.rpow_le_rpow (by rw [pow_mul]; positivity) hc (by positivity)).trans ?_
    rw [Real.mul_rpow (by positivity) (by positivity), ← Real.rpow_natCast, ← Real.rpow_mul
      (by positivity)]
    gcongr
    all_goals first
      | exact hn1
      | (refine le_trans (le_of_eq ?_) hr
         push_cast; ring)
  · intro h k hk
    have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
    have hσ : (0 : ℝ) < (k + 1) / (2 * k) := by positivity
    obtain ⟨c, hc⟩ := (isBigO_nat_atTop_iff fun n hn => by
      rcases Nat.eq_zero_or_pos n with rfl | hn'
      · simp [mertens]
      · have : (0 : ℝ) < n := by exact_mod_cast hn'
        exact absurd hn (by positivity)).1 (h ((k + 1) / (2 * k)) (by
      rw [lt_div_iff₀ (by positivity)]; linarith))
    refine ⟨⌈(max c 0) ^ (2 * k)⌉₊, fun n => ?_⟩
    have h1 := hc n
    rw [Complex.norm_intCast, Real.norm_of_nonneg (by positivity)] at h1
    have h2 : ((mertens n : ℤ) : ℝ) ^ (2 * k) ≤
        (⌈(max c 0) ^ (2 * k)⌉₊ : ℝ) * (n : ℝ) ^ (k + 1) := by
      rw [← Even.pow_abs (even_two_mul k)]
      calc |((mertens n : ℤ) : ℝ)| ^ (2 * k)
          ≤ (max c 0 * (n : ℝ) ^ (((k : ℝ) + 1) / (2 * k))) ^ (2 * k) := by
            gcongr; exact h1.trans (by gcongr; exact le_max_left _ _)
        _ = (max c 0) ^ (2 * k) * (n : ℝ) ^ (k + 1) := by
            rw [mul_pow, ← Real.rpow_natCast ((n : ℝ) ^ _), ← Real.rpow_mul (by positivity),
              ← Real.rpow_natCast (n : ℝ) (k + 1)]
            congr 2
            push_cast; field_simp
        _ ≤ _ := by gcongr; exact Nat.le_ceil _
    exact_mod_cast h2

end SummatoryContinuation
