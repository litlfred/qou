import QOU.Transcendental.Zeta.GammaMultiplication.GEqGamma
import QOU.Transcendental.Zeta.GammaMultiplication
import MathlibExt.RootsOfUnityProduct
import QOU.Core.GammaMultiplicationAlgebra
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# `GammaMultiplication`, step 7 of 10: `P_one_sq`

Split from `QOU.Transcendental.Zeta.GammaMultiplication` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GammaMultiplication.lean`, which holds step 1.

Archimedean step: T1 P_one_sq
-/

namespace QOU.Transcendental.Zeta.GammaMultiplication
open Complex Finset RootsOfUnityProduct
open scoped Real Topology
noncomputable section
namespace GaussReal
open Real Set

/-- `(∏_{k=1}^{n−1} Γ(k/n))² = (2π)^{n−1} / n` (reflection + sine product), `n = m + 1`. -/
theorem P_one_sq (m : ℕ) :
    P (m + 1) 1 ^ 2 = (2 * π) ^ m / (m + 1 : ℕ) := by
  set n := m + 1 with hn
  have hnR : (0 : ℝ) < n := by exact_mod_cast Nat.succ_pos m
  have hP : P n 1 = ∏ k ∈ range m, Real.Gamma ((1 + k) / n) := by
    rw [gammaProd, hn, prod_range_succ, ← hn]
    rw [show (1 + ((m : ℕ) : ℝ)) / n = 1 by rw [hn]; push_cast; field_simp; ring, Real.Gamma_one,
      mul_one]
  have hsin := prod_sin_pi_div n (Nat.succ_pos m)
  rw [show n - 1 = m by omega] at hsin
  have hrefl : ∀ k ∈ range m, Real.Gamma ((1 + k) / n) * Real.Gamma ((1 + ((m - 1 - k : ℕ) : ℝ)) / n) *
      Real.sin (π * ((1 + k) / n)) = π := by
    intro k hk
    have hk := mem_range.mp hk
    have hk' : (k : ℝ) + 1 < n := by rw [hn]; exact_mod_cast (by omega : k + 1 < m + 1)
    have hθ : 0 < π * ((1 + k) / n) := by positivity
    have hθ' : π * ((1 + k) / n) < π := by
      rw [mul_lt_iff_lt_one_right Real.pi_pos, div_lt_one hnR]; linarith
    have hs := (Real.sin_pos_of_pos_of_lt_pi hθ hθ').ne'
    have hrf : (1 + ((m - 1 - k : ℕ) : ℝ)) / n = 1 - (1 + k) / n := by
      have h := congrArg (Nat.cast (R := ℝ)) (show m - 1 - k + k + 1 = m by omega)
      push_cast at h
      rw [hn]; push_cast; field_simp; linarith
    rw [hrf, Real.Gamma_mul_Gamma_one_sub]
    exact div_mul_cancel₀ _ hs
  have key := QOU.Core.GammaMultiplicationAlgebra.reflection_prod_sq
    (fun k => Real.Gamma ((1 + k) / n)) (fun k => Real.sin (π * ((1 + k) / n))) π m n hrefl hsin
  rw [hP, sq, eq_div_iff hnR.ne']
  linear_combination key

end GaussReal
end
end QOU.Transcendental.Zeta.GammaMultiplication
