import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Algebra.Polynomial.Roots

/-!
# `∏_{k=1}^{n-1} (1 − ζ^k) = n` for a primitive `n`-th root of unity

For a primitive `n`-th root of unity `ζ` in a commutative domain, `X^n − 1 = ∏_{k<n} (X − ζ^k)`. Dividing by
`X − 1` gives `1 + X + ⋯ + X^{n−1} = ∏_{k=1}^{n−1} (X − ζ^k)`, and evaluating at `X = 1` gives
`n = ∏_{k=1}^{n−1} (1 − ζ^k)`. This is pure algebra. Over `ℂ` with `ζ = e^{2πi/n}` it becomes
`∏ sin(πk/n) = n / 2^{n−1}`, which fixes the constant in Gauss's multiplication formula
(`QOU/Transcendental/Zeta/GammaMultiplication.lean`).
-/

namespace RootsOfUnityProduct

open Polynomial Finset

/-- `∏_{k=1}^{n-1} (1 − ζ^k) = n` for a primitive `n`-th root of unity `ζ`. -/
theorem prod_one_sub_pow_eq {K : Type*} [CommRing K] [IsDomain K] {n : ℕ} (hn : 0 < n) {ζ : K}
    (hζ : IsPrimitiveRoot ζ n) : ∏ k ∈ Ico 1 n, (1 - ζ ^ k) = n := by
  have hroots : nthRoots n (1 : K) = (Multiset.range n).map (ζ ^ ·) := by
    simpa using hζ.nthRoots_eq (α := 1) (a := 1) (one_pow n)
  have hmon : (X ^ n - C (1 : K)).Monic := monic_X_pow_sub_C 1 hn.ne'
  have hcard : (X ^ n - C (1 : K)).roots.card = (X ^ n - C (1 : K)).natDegree := by
    rw [natDegree_X_pow_sub_C, ← nthRoots]; exact hζ.card_nthRoots_one
  have hprod := prod_multiset_X_sub_C_of_monic_of_roots_card_eq hmon hcard
  rw [← nthRoots, hroots, Multiset.map_map] at hprod
  have h2 : ∏ k ∈ range n, (X - C (ζ ^ k)) = X ^ n - 1 := by
    rw [C_1] at hprod; rw [← hprod, Finset.prod_eq_multiset_prod]; rfl
  rw [prod_range_eq_mul_Ico _ hn, pow_zero, C_1, ← mul_geom_sum] at h2
  have h3 := mul_left_cancel₀ (X_sub_C_ne_zero (1 : K)) h2
  have h4 := congrArg (eval 1) h3
  rw [eval_prod, eval_finset_sum] at h4
  simp only [eval_sub, eval_X, eval_C, eval_pow, one_pow, sum_const, card_range,
    nsmul_eq_mul, mul_one] at h4
  exact h4

/-- The same product over the `n`-th roots of unity other than `1`, as a multiset. -/
theorem prod_one_sub_nthRoots_erase_one {K : Type*} [CommRing K] [IsDomain K] [DecidableEq K]
    {n : ℕ} (hn : 0 < n) {ζ : K} (hζ : IsPrimitiveRoot ζ n) :
    (((nthRoots n (1 : K)).erase 1).map fun a => 1 - a).prod = (n : K) := by
  have hroots : nthRoots n (1 : K) = (Multiset.range n).map (ζ ^ ·) := by
    simpa using hζ.nthRoots_eq (α := 1) (a := 1) (one_pow n)
  have hval : (Multiset.range n).erase 0 = (Ico 1 n).val := by
    have : (range n).erase 0 = Ico 1 n := by ext j; simp [mem_Ico]; omega
    rw [← this]; rfl
  have herase : (nthRoots n (1 : K)).erase 1 = (Ico 1 n).val.map (ζ ^ ·) := by
    rw [hroots, ← hval, Multiset.map_erase_of_mem _ _ (Multiset.mem_range.mpr hn), pow_zero]
  rw [herase, Multiset.map_map, ← prod_one_sub_pow_eq hn hζ, Finset.prod_eq_multiset_prod]
  rfl

end RootsOfUnityProduct
