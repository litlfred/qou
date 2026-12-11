import QOU.Transcendental.Zeta.GammaMultiplication.ConvexOnSumLogGamma
import QOU.Transcendental.Zeta.GammaMultiplication
import MathlibExt.RootsOfUnityProduct
import QOU.Core.GammaMultiplicationAlgebra
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# `GammaMultiplication`, step 6 of 10: `G_eq_Gamma`

Split from `QOU.Transcendental.Zeta.GammaMultiplication` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GammaMultiplication.lean`, which holds step 1.

Archimedean step: T1 G_eq_Gamma
-/

namespace QOU.Transcendental.Zeta.GammaMultiplication
open Complex Finset RootsOfUnityProduct
open scoped Real Topology
noncomputable section
namespace GaussReal
open Real Set

/-- Bohr–Mollerup: `G_n = Γ` on `x > 0`. -/
theorem G_eq_Gamma (n : ℕ) (hn : 0 < n) {x : ℝ} (hx : 0 < x) : G n x = Real.Gamma x := by
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn
  have hP1 := P_pos n one_pos
  refine eq_Gamma_of_log_convex ?_ (fun {y} hy => ?_) (fun {y} hy => ?_) ?_ hx
  · have hlog : 0 ≤ Real.log n := Real.log_nonneg (by exact_mod_cast hn)
    refine ((((convexOn_id (convex_Ioi (0 : ℝ))).smul hlog).add
      (convexOn_sum_log_Gamma n hn n)).add_const (-Real.log n - Real.log (P n 1))).congr ?_
    intro y hy
    have hy : (0 : ℝ) < y := hy
    have hGk : ∀ k ∈ range n, Real.Gamma ((y + k) / n) ≠ 0 := fun k _ =>
      (Gamma_pos_of_pos (by positivity)).ne'
    simp only [Function.comp_apply, G, Pi.add_apply, smul_eq_mul, id]
    rw [Real.log_div (mul_pos (by positivity) (P_pos n hy)).ne' hP1.ne',
      Real.log_mul (by positivity) (P_pos n hy).ne', Real.log_rpow hnR, show P n y = ∏ k ∈ range n, Real.Gamma ((y + k) / n) from rfl, Real.log_prod _ _ hGk]
    ring
  · rw [G, G, P_add_one n hn hy, add_sub_cancel_right, Real.rpow_sub hnR, Real.rpow_one]
    field_simp
  · unfold G; have := P_pos n hy; positivity
  · simp [G, hP1.ne']

end GaussReal
end
end QOU.Transcendental.Zeta.GammaMultiplication
