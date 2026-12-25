import MathlibExt.StrangeSumRootOfUnity
import Mathlib.RingTheory.RootsOfUnity.Complex
import QOU.Transcendental.MassTheory.FiveTwoHornSplit.HornUnitPow

/-!
# Kontsevich's strange function grows polynomially at `e^{2πi/N}`

Twice `K_N = ∑_{n<N} (ζ;ζ)_n` is a sum of `N` terms `± ζ^a (3k - (3k+2) ζ^{2k+1})`, by the finite form
of Zagier's identity at a root of unity (`StrangeSum.two_mul_sum_prod`). Each has size at most
`6k + 2`, so `|K_N| ≤ 4 N²`. (Zagier's asymptotic formula `K_N ~ e^{πi/4} N^{3/2}` is sharper and is
not needed.)

Archimedean step: T3 kontsevichZagier_polyGrowth

-- Ref: [zagier2001strange]
-/

set_option autoImplicit false

namespace QOU.Knot.FiveTwoHorn

open Finset

/-- **Kontsevich's strange function at `e^{2πi/N}` grows polynomially.** -/
theorem kontsevichZagier_polyGrowth (N : ℕ) (hN : 1 ≤ N) :
    ‖∑ n ∈ range N, qPochZ N n‖ ≤ 4 * (N : ℝ) ^ 2 := by
  have hz : IsPrimitiveRoot (zetaN N) N := Complex.isPrimitiveRoot_exp N (by omega)
  have hnorm : ‖zetaN N‖ = 1 := Complex.norm_eq_one_of_pow_eq_one hz.pow_eq_one (by omega)
  have hpoch : ∀ n, qPochZ N n = ∏ i ∈ range n, (1 - zetaN N ^ (i + 1)) := fun n => by
    rw [qPochZ, ← Finset.Ico_add_one_right_eq_Icc, prod_Ico_eq_prod_range]
    exact prod_congr rfl fun i _ => by rw [add_comm]
  have h := StrangeSum.two_mul_sum_prod (by omega) hz
  simp only [← hpoch] at h
  have hterm : ∀ k ∈ range N, ‖(∏ j ∈ range k, -zetaN N ^ (3 * j + 2)) *
      (3 * k - (3 * k + 2) * zetaN N ^ (2 * k + 1))‖ ≤ 8 * N := by
    intro k hk
    have hkN : (k : ℝ) + 1 ≤ N := by exact_mod_cast mem_range.mp hk
    have h₁ : ‖(3 * k : ℂ)‖ = 3 * k := by simp
    have h₂ : ‖(3 * k + 2 : ℂ)‖ = 3 * k + 2 := by
      have := Complex.norm_natCast (3 * k + 2)
      push_cast at this
      exact this
    rw [norm_mul, norm_prod, prod_eq_one fun j _ => by rw [norm_neg, norm_pow, hnorm, one_pow],
      one_mul]
    refine (norm_sub_le _ _).trans ?_
    rw [norm_mul (3 * (k : ℂ) + 2), norm_pow, hnorm, one_pow, h₁, h₂]
    linarith
  have h2 : 2 * ‖∑ n ∈ range N, qPochZ N n‖ ≤ N * (8 * N) := by
    have := congrArg norm h
    rw [norm_mul, norm_neg, Complex.norm_ofNat] at this
    rw [this]
    refine (norm_sum_le _ _).trans ((sum_le_card_nsmul _ _ _ hterm).trans ?_)
    rw [card_range, nsmul_eq_mul]
  linarith

end QOU.Knot.FiveTwoHorn
