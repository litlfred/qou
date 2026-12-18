import QOU.Transcendental.Zeta.GammaMultiplication.POneEq
import QOU.Transcendental.Zeta.GammaMultiplication
import MathlibExt.RootsOfUnityProduct
import QOU.Core.GammaMultiplicationAlgebra
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# `GammaMultiplication`, step 9 of 10: `prod_Gamma_add_div`

Split from `QOU.Transcendental.Zeta.GammaMultiplication` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GammaMultiplication.lean`, which holds step 1.

Archimedean step: T1 prod_Gamma_add_div
-/

namespace QOU.Transcendental.Zeta.GammaMultiplication
open Complex Finset RootsOfUnityProduct
open scoped Real Topology
noncomputable section
namespace GaussReal
open Real Set

/-- **Gauss multiplication formula**, real form, for `x > 0`. -/
theorem prod_Gamma_add_div (n : ℕ) (hn : 0 < n) {x : ℝ} (hx : 0 < x) :
    ∏ k ∈ range n, Real.Gamma (x + k / n) =
      (2 * π) ^ (((n : ℝ) - 1) / 2) * (n : ℝ) ^ ((1 : ℝ) / 2 - n * x) * Real.Gamma (n * x) := by
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn
  have h := G_eq_Gamma n hn (mul_pos hnR hx)
  have hPx : P n (n * x) = ∏ k ∈ range n, Real.Gamma (x + k / n) :=
    prod_congr rfl fun k _ => by congr 1; field_simp
  rw [G, hPx, P_one_eq n hn, div_eq_iff (by positivity)] at h
  have hne : (n : ℝ) ^ (n * x - 1) ≠ 0 := (Real.rpow_pos_of_pos hnR _).ne'
  rw [← mul_right_inj' hne, h, show (1 : ℝ) / 2 - n * x = -(1 / 2) - (n * x - 1) by ring,
    Real.rpow_sub hnR]
  field_simp
  rw [← Real.rpow_add hnR, ← Real.rpow_add hnR]
  ring_nf

end GaussReal
end
end QOU.Transcendental.Zeta.GammaMultiplication
