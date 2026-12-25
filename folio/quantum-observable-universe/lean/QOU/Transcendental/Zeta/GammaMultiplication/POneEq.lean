import QOU.Transcendental.Zeta.GammaMultiplication.POneSq
import QOU.Transcendental.Zeta.GammaMultiplication
import MathlibExt.RootsOfUnityProduct
import QOU.Core.GammaMultiplicationAlgebra
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# `GammaMultiplication`, step 8 of 10: `P_one_eq`

Split from `QOU.Transcendental.Zeta.GammaMultiplication` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GammaMultiplication.lean`, which holds step 1.

Archimedean step: T1 P_one_eq
-/

namespace QOU.Transcendental.Zeta.GammaMultiplication
open Complex Finset RootsOfUnityProduct
open scoped Real Topology
noncomputable section
namespace GaussReal
open Real Set

/-- `P_n(1) = ∏_{k=1}^{n} Γ(k/n) = (2π)^{(n−1)/2} n^{−1/2}`. -/
theorem P_one_eq (n : ℕ) (hn : 0 < n) :
    P n 1 = (2 * π) ^ (((n : ℝ) - 1) / 2) * (n : ℝ) ^ (-(1 / 2 : ℝ)) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have hnR : (0 : ℝ) < (m + 1 : ℕ) := by exact_mod_cast Nat.succ_pos m
  have h2π : (0 : ℝ) < 2 * π := by positivity
  refine (pow_left_inj₀ (P_pos _ one_pos).le (by positivity) two_ne_zero).1 ?_
  rw [P_one_sq]
  conv_rhs => rw [mul_pow, ← Real.rpow_mul_natCast h2π.le, ← Real.rpow_mul_natCast hnR.le]
  push_cast
  rw [show ((m : ℝ) + 1 - 1) / 2 * 2 = m by ring, show -(1 / 2 : ℝ) * 2 = -1 by norm_num,
    Real.rpow_neg_one, Real.rpow_natCast, div_eq_mul_inv]

end GaussReal
end
end QOU.Transcendental.Zeta.GammaMultiplication
