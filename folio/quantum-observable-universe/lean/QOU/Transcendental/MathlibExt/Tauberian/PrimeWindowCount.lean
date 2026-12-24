import QOU.Transcendental.MathlibExt.Tauberian.WindowBound
import QOU.Transcendental.MathlibExt.Tauberian.WindowSumLimit
import QOU.Transcendental.MathlibExt.Tauberian.PrimeWindow
import Mathlib.NumberTheory.LSeries.PrimesInAP

/-!
# Primes in an arithmetic progression in short windows

A lower bound for the primes `≡ 1 mod N` in the windows `|log p - y| < δ`: the Tauberian theorem `exists_window_lower_bound` for
the logarithmic derivatives of the Dirichlet `L`-functions.

Archimedean step: T3 `exists_card_window`
-/

set_option autoImplicit false

namespace Tauberian

open Filter Topology ArithmeticFunction.vonMangoldt

/-- **Primes `≡ 1 mod N` in short windows**, a lower bound of the right order. -/
theorem exists_card_window (N : ℕ) [NeZero N] {δ : ℝ} (hδ : 0 < δ) :
    ∃ c, 0 < c ∧ ∀ᶠ y in atTop, c * Real.exp y / y ≤ (primeWindow N δ y).card := by
  have hu : IsUnit (1 : ZMod N) := isUnit_one
  obtain ⟨c, hc, h1⟩ := exists_window_lower_bound (a := residueClass (1 : ZMod N)) (residueClass_nonneg 1)
    (fun s hs => LSeriesSummable_of_abscissaOfAbsConv_lt_re
      ((abscissaOfAbsConv_residueClass_le_one 1).trans_lt (by exact_mod_cast hs)))
    (A := (N.totient : ℝ)⁻¹) (inv_pos.2 (by exact_mod_cast Nat.totient_pos.2 (NeZero.pos N)))
    (continuousOn_LFunctionResidueClassAux 1)
    (fun s hs => by
      have := eqOn_LFunctionResidueClassAux hu hs
      push_cast
      exact this) hδ
  -- the part of the numbers that are not prime
  let f : ℕ → ℝ := fun n => if n.Prime then 0 else residueClass (1 : ZMod N) n
  have hf0 : ∀ n, 0 ≤ f n := fun n => by
    show 0 ≤ if n.Prime then (0 : ℝ) else residueClass (1 : ZMod N) n
    split
    · exact le_rfl
    · exact residueClass_nonneg 1 n
  have h2 := (tendsto_windowSum (summable_residueClass_non_primes_div (a := (1 : ZMod N))) hf0 δ).eventually_lt_const
    (half_pos hc)
  refine ⟨c / 2 * Real.exp (-δ) / 2, by positivity, ?_⟩
  filter_upwards [h1, h2, eventually_ge_atTop (max δ 1)] with y h1 h2 hy
  have hy1 : 1 ≤ y := (le_max_right _ _).trans hy
  have hy2 : δ ≤ y := (le_max_left _ _).trans hy
  have h3 : windowSum (residueClass (1 : ZMod N)) δ y ≤
      windowSum f δ y + (primeWindow N δ y).card * ((y + δ) * Real.exp (-(y - δ))) := by
    have h4 : ∑ n ∈ primeWindow N δ y, residueClass (1 : ZMod N) n / n ≤
        (primeWindow N δ y).card * ((y + δ) * Real.exp (-(y - δ))) := by
      rw [← nsmul_eq_mul]
      refine Finset.sum_le_card_nsmul _ _ _ fun p hp => ?_
      obtain ⟨hp1, hp2, -⟩ := mem_primeWindow.1 hp
      have hp0 : (0 : ℝ) < p := by exact_mod_cast hp2.pos
      have h5 : residueClass (1 : ZMod N) p ≤ y + δ := (residueClass_le 1 p).trans (by
        rw [ArithmeticFunction.vonMangoldt_apply_prime hp2]
        have := (abs_lt.1 hp1).2
        linarith)
      rw [div_eq_mul_inv, Real.exp_neg]
      exact mul_le_mul h5 (inv_anti₀ (Real.exp_pos _) (exp_lt_of_mem hp1 hp2.pos).1.le) (inv_nonneg.2 hp0.le)
        (by linarith)
    refine le_trans ?_ (add_le_add_left h4 _)
    rw [windowSum, windowSum, primeWindow]
    rw [show ((Finset.range (⌊Real.exp (y + δ)⌋₊ + 1)).filter fun p : ℕ =>
        |Real.log p - y| < δ ∧ p.Prime ∧ (p : ZMod N) = 1) =
      ((Finset.range (⌊Real.exp (y + δ)⌋₊ + 1)).filter fun p : ℕ => |Real.log p - y| < δ).filter
        fun p : ℕ => p.Prime ∧ (p : ZMod N) = 1 from (Finset.filter_filter _ _ _).symm]
    rw [Finset.sum_filter (fun p : ℕ => p.Prime ∧ (p : ZMod N) = 1), ← Finset.sum_add_distrib]
    refine Finset.sum_le_sum fun n _ => ?_
    show residueClass (1 : ZMod N) n / n ≤ (if n.Prime then (0 : ℝ) else residueClass (1 : ZMod N) n) / n +
      if n.Prime ∧ (n : ZMod N) = 1 then residueClass (1 : ZMod N) n / n else 0
    by_cases h6 : n.Prime
    · rw [if_pos h6, zero_div, zero_add]
      by_cases h7 : (n : ZMod N) = 1
      · rw [if_pos ⟨h6, h7⟩]
      · rw [if_neg fun h => h7 h.2]
        refine le_of_eq ?_
        rw [residueClass, Set.indicator_of_notMem (by exact h7), zero_div]
    · rw [if_neg h6, if_neg fun h => h6 h.1, add_zero]
  have h7 : c / 2 ≤ (primeWindow N δ y).card * ((y + δ) * Real.exp (-(y - δ))) := by linarith
  have h8 : (y + δ) * Real.exp (-(y - δ)) ≤ 2 * y * (Real.exp δ * Real.exp (-y)) := by
    rw [← Real.exp_add, show -(y - δ) = δ + -y by ring]
    exact mul_le_mul_of_nonneg_right (by linarith) (Real.exp_pos _).le
  have h9 := h7.trans (mul_le_mul_of_nonneg_left h8 (Nat.cast_nonneg _))
  rw [div_le_iff₀ (by linarith)]
  have h10 := mul_le_mul_of_nonneg_right h9 (mul_nonneg (Real.exp_pos (-δ)).le (Real.exp_pos y).le)
  have e1 : Real.exp δ * Real.exp (-δ) = 1 := by rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
  have e2 : Real.exp (-y) * Real.exp y = 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
  calc _ = c / 2 * (Real.exp (-δ) * Real.exp y) / 2 := by ring
    _ ≤ _ := by
      refine (div_le_div_of_nonneg_right h10 zero_le_two).trans_eq ?_
      linear_combination (primeWindow N δ y).card * y * (Real.exp (-y) * Real.exp y) * e1 +
        (primeWindow N δ y).card * y * e2

end Tauberian
