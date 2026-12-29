import Mathlib.Analysis.SpecialFunctions.Exp
import QOU.Transcendental.MathlibExt.MurakamiYokota.Factors.FacHigh

/-!
# Exponential growth of the sum: `prod_near_exp_ge`

A step of `Growth`.

Archimedean step: T3 prod_near_exp_ge
-/

set_option autoImplicit false

open Filter Topology MathlibExt.OddProducts

namespace MathlibExt.MurakamiYokota

/-- The product of the factors near the start, `j ≤ L/6 - a`. -/
theorem prod_near_exp_ge {N i M : ℕ} {L : ℝ} (hN : 0 < N) (hL : L = N + (i + 1 / 2)) (hiM : i < M)
    (hM : (M : ℝ) ≤ L / 6 - (i + 1 / 2)) (hM2 : 0.99 * L ≤ 6 * M) :
    Real.exp (-1.0102 * L / 3) / L ^ 2 ≤
      ∏ j ∈ Finset.range M, |fac ((i + 1 / 2) / (N + (i + 1 / 2))) N j| := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hL0 : 0 < L := by rw [hL]; positivity
  have hM0 : 0 < M := by omega
  have hM0' : (0 : ℝ) < M := by exact_mod_cast hM0
  have h1 : ∏ j ∈ Finset.range M, (9 / L ^ 2 *
      (|2 * ((j : ℝ) + 1) - (2 * i + 1)| * (2 * ((j : ℝ) + 1) + (2 * i + 1)))) ≤
      ∏ j ∈ Finset.range M, |fac ((i + 1 / 2) / (N + (i + 1 / 2))) N j| := by
    refine Finset.prod_le_prod₀ (fun _ _ => by positivity) fun j hj => ?_
    have h2 : (j : ℝ) + 1 ≤ M := by exact_mod_cast Finset.mem_range.1 hj
    rw [fac_eq_sin hN (by positivity)]
    refine le_trans (le_of_eq ?_) (fac_near hN (by positivity) (by rw [← hL]; linarith))
    rw [hL, show 2 * ((j : ℝ) + 1) - (2 * i + 1) = 2 * ((j : ℝ) + 1 - (i + 1 / 2)) by ring, abs_mul,
      abs_two]
    ring
  refine le_trans ?_ h1
  rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range]
  have h3 : (oddProd M : ℝ) ^ 2 ≤ ∏ j ∈ Finset.range M,
      (|2 * ((j : ℝ) + 1) - (2 * i + 1)| * (2 * ((j : ℝ) + 1) + (2 * i + 1))) := by
    exact_mod_cast oddProd_sq_le hiM
  have h4 := pow_exp_le_oddProd hM0
  have hH : (0 : ℝ) < oddProd M := by exact_mod_cast oddProd_pos M
  have h5 : Real.exp (-1.0102 * L / 3) ≤ ((6 * M / L) * Real.exp (-1)) ^ (2 * M) := by
    have h6 : Real.exp (-0.0102) ≤ 6 * M / L := by
      refine le_trans ?_ ((le_div_iff₀ hL0).2 hM2)
      rw [Real.exp_neg, inv_le_comm₀ (Real.exp_pos _) (by norm_num)]
      have := Real.add_one_le_exp (0.0102 : ℝ)
      norm_num at this ⊢; linarith
    calc Real.exp (-1.0102 * L / 3) ≤ Real.exp ((2 * M : ℕ) * (-0.0102 + -1)) := by
          refine Real.exp_le_exp.2 ?_
          push_cast
          have : (0 : ℝ) ≤ i := Nat.cast_nonneg i
          nlinarith
      _ = (Real.exp (-0.0102) * Real.exp (-1)) ^ (2 * M) := by
          rw [Real.exp_nat_mul, Real.exp_add]
      _ ≤ _ := by gcongr
  have h7 : ((6 * M / L) * Real.exp (-1)) ^ (2 * M) =
      (9 / L ^ 2) ^ M * ((2 * (M : ℝ) * Real.exp (-1)) ^ M) ^ 2 := by
    rw [← pow_mul, mul_comm M 2, pow_mul, pow_mul, ← mul_pow]
    congr 1; ring
  have h8 : 4 * (M : ℝ) ^ 2 ≤ L ^ 2 := by
    have h0 : (0 : ℝ) ≤ i := Nat.cast_nonneg i
    have : 2 * (M : ℝ) ≤ L := by linarith
    nlinarith
  rw [div_le_iff₀ (by positivity)]
  calc Real.exp (-1.0102 * L / 3) ≤ (9 / L ^ 2) ^ M * ((2 * (M : ℝ) * Real.exp (-1)) ^ M) ^ 2 :=
        h5.trans_eq h7
    _ ≤ (9 / L ^ 2) ^ M * (2 * M * (oddProd M : ℝ)) ^ 2 := by gcongr
    _ = (9 / L ^ 2) ^ M * (oddProd M : ℝ) ^ 2 * (4 * (M : ℝ) ^ 2) := by ring
    _ ≤ _ := by gcongr

end MathlibExt.MurakamiYokota
