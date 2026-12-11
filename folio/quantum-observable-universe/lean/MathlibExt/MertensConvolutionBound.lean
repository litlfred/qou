import Mathlib.NumberTheory.ArithmeticFunction.Defs
import Mathlib.NumberTheory.ArithmeticFunction.Misc
import Mathlib.NumberTheory.ArithmeticFunction.Moebius
import Mathlib.NumberTheory.ArithmeticFunction.Zeta
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# A non-analytic form of the Riemann hypothesis: growth of the convolution inverse of `ζ`

In the Dirichlet convolution ring `ArithmeticFunction ℤ`, the constant function
`ζ = (n ↦ 1)` has inverse the Möbius function `μ` (Mathlib `moebius_mul_coe_zeta`). The
Mertens function `M(n) = Σ_{1 ≤ k ≤ n} μ(k)` is the partial-sum sequence of that inverse.
By Littlewood (1912; Titchmarsh, *The Theory of the Riemann Zeta-Function*, §14.25), the
Riemann hypothesis is equivalent to `M(n) = O(n^{1/2 + ε})` for every `ε > 0`.

This file states the integer side of that equivalence with no analysis: exponents are
rational (`ε = 1/k`) and the bound is cleared of roots,
`M(n)^{2k} ≤ C · n^{k+1}`, which is `|M(n)| ≤ C^{1/(2k)} n^{1/2 + 1/(2k)}`.

* `mertens n`: `M(n)` as an integer, defined from Mathlib's `μ`.
* `mertens_eq_sum_inv_zeta`: `M(n)` is the partial sum of the convolution inverse of `ζ`.
* `abs_mertens_le`: the trivial bound `|M(n)| ≤ n`.
* `MertensSqrtBound`: the non-analytic Prop. Nothing here proves it, and it is open: it is
  equivalent to RH. The equivalence itself is cited, as the class
  `QOU.Transcendental.Zeta.MertensForm.LittlewoodMertens`, outside this file.
* `mertensSqrtBound_iff_of_small`: the bound only has to be checked for `n` beyond any fixed
  `N₀`, because finitely many `n` can be absorbed into the constant.

Sorry-free, axiom-free, generic over nothing: only `ℕ` and `ℤ`.
-/

namespace MertensConvolution

open ArithmeticFunction
open scoped ArithmeticFunction.Moebius ArithmeticFunction.zeta


/-- The Mertens function `M(n) = Σ_{k ∈ [1, n]} μ(k)`. -/
def mertens (n : ℕ) : ℤ := ∑ k ∈ Finset.Icc 1 n, μ k

/-- `μ` is the inverse of `ζ` in the Dirichlet convolution ring (Mathlib), so `M(n)` is the
partial sum of the convolution inverse of the constant-one arithmetic function. -/
theorem mertens_eq_sum_inv_zeta (n : ℕ) (g : ArithmeticFunction ℤ)
    (hg : g * (ζ : ArithmeticFunction ℤ) = 1) : mertens n = ∑ k ∈ Finset.Icc 1 n, g k := by
  have hμ : (μ * (ζ : ArithmeticFunction ℤ)) = 1 := moebius_mul_coe_zeta
  have hzμ : ((ζ : ArithmeticFunction ℤ) * μ) = 1 := coe_zeta_mul_moebius
  have : g = μ := by
    calc g = g * ((ζ : ArithmeticFunction ℤ) * μ) := by rw [hzμ, mul_one]
      _ = (g * (ζ : ArithmeticFunction ℤ)) * μ := by rw [mul_assoc]
      _ = μ := by rw [hg, one_mul]
  subst this
  rfl

/-- The trivial bound `|M(n)| ≤ n`, since `|μ(k)| ≤ 1`. -/
theorem abs_mertens_le (n : ℕ) : |mertens n| ≤ n := by
  unfold mertens
  calc |∑ k ∈ Finset.Icc 1 n, μ k| ≤ ∑ k ∈ Finset.Icc 1 n, |μ k| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _k ∈ Finset.Icc 1 n, (1 : ℤ) := Finset.sum_le_sum fun _ _ => abs_moebius_le_one
    _ = n := by simp

/-- **The Mertens square-root bound, stated over `ℕ` and `ℤ` only.** For every `k ≥ 1`
there is a constant `C` with `M(n)^{2k} ≤ C · n^{k+1}` for all `n`, i.e.
`|M(n)| = O(n^{1/2 + 1/(2k)})`. By Littlewood's theorem this is equivalent to the Riemann
hypothesis; it is open. -/
def MertensSqrtBound : Prop :=
  ∀ k : ℕ, 0 < k → ∃ C : ℕ, ∀ n : ℕ, (mertens n) ^ (2 * k) ≤ (C : ℤ) * (n : ℤ) ^ (k + 1)

/-- Finitely many `n` never matter: if the bound holds for all `n ≥ N₀` (with some constant
for each `k`), it holds for all `n`, by absorbing `n < N₀` into the constant using the
trivial bound `|M(n)| ≤ n`. -/
theorem mertensSqrtBound_iff_of_small (N₀ : ℕ) :
    MertensSqrtBound ↔ ∀ k : ℕ, 0 < k → ∃ C : ℕ, ∀ n : ℕ, N₀ ≤ n →
      (mertens n) ^ (2 * k) ≤ (C : ℤ) * (n : ℤ) ^ (k + 1) := by
  constructor
  · intro h k hk
    obtain ⟨C, hC⟩ := h k hk
    exact ⟨C, fun n _ => hC n⟩
  · intro h k hk
    obtain ⟨C, hC⟩ := h k hk
    refine ⟨C + N₀ ^ (2 * k), fun n => ?_⟩
    rcases le_or_gt N₀ n with hn | hn
    · calc (mertens n) ^ (2 * k) ≤ (C : ℤ) * (n : ℤ) ^ (k + 1) := hC n hn
        _ ≤ ((C + N₀ ^ (2 * k) : ℕ) : ℤ) * (n : ℤ) ^ (k + 1) := by
          apply mul_le_mul_of_nonneg_right _ (by positivity)
          exact_mod_cast Nat.le_add_right _ _
    · rcases Nat.eq_zero_or_pos n with h0 | hpos
      · subst h0
        have : mertens 0 = 0 := by simp [mertens]
        rw [this, zero_pow (by omega)]
        positivity
      · have hM : (mertens n) ^ (2 * k) ≤ (n : ℤ) ^ (2 * k) := by
          rw [pow_mul, pow_mul]
          apply pow_le_pow_left₀ (sq_nonneg _)
          have := abs_mertens_le n
          nlinarith [abs_nonneg (mertens n), sq_abs (mertens n)]
        have hn1 : (1 : ℤ) ≤ (n : ℤ) ^ (k + 1) := one_le_pow₀ (by exact_mod_cast hpos)
        have hnN : (n : ℤ) ^ (2 * k) ≤ (N₀ : ℤ) ^ (2 * k) :=
          pow_le_pow_left₀ (by positivity) (by exact_mod_cast hn.le) _
        calc (mertens n) ^ (2 * k) ≤ (N₀ : ℤ) ^ (2 * k) := hM.trans hnN
          _ ≤ ((C + N₀ ^ (2 * k) : ℕ) : ℤ) := by push_cast; linarith [Int.natCast_nonneg C]
          _ = ((C + N₀ ^ (2 * k) : ℕ) : ℤ) * 1 := (mul_one _).symm
          _ ≤ ((C + N₀ ^ (2 * k) : ℕ) : ℤ) * (n : ℤ) ^ (k + 1) :=
            mul_le_mul_of_nonneg_left hn1 (by positivity)

end MertensConvolution
