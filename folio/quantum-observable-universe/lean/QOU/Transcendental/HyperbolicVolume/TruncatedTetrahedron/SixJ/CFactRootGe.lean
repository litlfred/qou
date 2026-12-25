import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.CFactRootLt
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.RegFactEqZero
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.RootPowSub

/-!
# The phase of a quantum factorial from `n` on

Archimedean step: T3 cFact_root_ge

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset Filter Topology

theorem cFact_root_ge {n k : ℕ} (hn : 0 < n) (hk : n ≤ k) :
    cFact n (root n) k = Complex.I ^ (k - 1) * (-1) ^ (k - n) * regFact n k := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  induction k, hk using Nat.le_induction with
  | base =>
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    have h := cFact_root_lt (Nat.lt_succ_self m)
    rw [cFact, dropFactor, regFact, prod_range_succ, prod_range_succ]
    simpa [cFact, dropFactor, regFact] using h
  | succ k hk ih =>
    have h1 : cFact n (root n) (k + 1) =
        cFact n (root n) k * (root n ^ (k + 1) - (root n ^ (k + 1))⁻¹) := by
      rw [cFact, dropFactor, prod_range_succ, if_neg (by omega)]
      rfl
    have h2 : regFact n (k + 1) = regFact n k * (2 * |Real.sin (Real.pi * (k + 1) / n)|) := by
      rw [regFact, prod_range_succ, if_neg (by omega)]
      rfl
    rcases lt_or_ge (k + 1) (2 * n) with h | h
    · have hs : Real.sin (Real.pi * (k + 1) / n) < 0 := by
        have a : ((k : ℝ) + 1) < 2 * n := by exact_mod_cast h
        have b : (n : ℝ) < k + 1 := by exact_mod_cast Nat.lt_succ_of_le hk
        rw [← neg_pos, ← Real.sin_sub_pi]
        refine Real.sin_pos_of_pos_of_lt_pi ?_ ?_
        · rw [sub_pos, lt_div_iff₀ hn']
          nlinarith [Real.pi_pos]
        · rw [sub_lt_iff_lt_add, div_lt_iff₀ hn']
          nlinarith [Real.pi_pos]
      rw [h1, h2, ih, root_pow_sub, abs_of_neg hs, show k + 1 - 1 = k - 1 + 1 by omega,
        show k + 1 - n = k - n + 1 by omega, pow_succ, pow_succ]
      push_cast
      ring
    · rw [regFact_eq_zero hn h, Complex.ofReal_zero, mul_zero]
      refine prod_eq_zero (mem_range.2 (by omega : 2 * n - 1 < k + 1)) ?_
      rw [if_neg (by omega), show 2 * n - 1 + 1 = 2 * n by omega]
      beta_reduce
      rw [root_pow_sub]
      push_cast
      rw [show (Real.pi : ℂ) * (2 * n) / n = 2 * Real.pi by
        field_simp [(by exact_mod_cast hn.ne' : (n : ℂ) ≠ 0)], Complex.sin_two_pi]
      simp

end QOU.HyperbolicVolume.TruncatedTetrahedron
