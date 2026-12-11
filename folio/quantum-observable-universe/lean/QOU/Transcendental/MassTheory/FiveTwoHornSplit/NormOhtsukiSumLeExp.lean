import QOU.Transcendental.MassTheory.FiveTwoHornSplit.NormOhtsukiSumLe

/-!
# `FiveTwoHornSplit`, step 17 of 20: `norm_ohtsukiSum_le_exp`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T3 norm_ohtsukiSum_le_exp
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

/-- The same bound in exponential form through the explicit `O(1/N²)` horn
asymptotic of the minimum (`log_kashaevProd_asymptotic`). -/
theorem norm_ohtsukiSum_le_exp {N : ℕ} (hN : 6 ≤ N) :
    ‖ohtsukiSum N‖
      ≤ (N : ℝ) ^ 4 * Real.exp (-(3 / 2) * (logKashaevMain N (N / 6) - logKashaevErr N (N / 6))) := by
  have hk1 : 1 ≤ N / 6 := by omega
  have hkN : N / 6 < N := by omega
  have hs := sinProd_pos hkN
  have hlog := abs_log_kashaevProd_sub_main_le hk1 hkN (by omega)
  rw [← sinProd_sq, Real.log_pow] at hlog
  have hlo : logKashaevMain N (N / 6) - logKashaevErr N (N / 6)
      ≤ 2 * Real.log (sinProd N (N / 6)) := by
    have := (abs_le.mp hlog).1; push_cast at this; linarith
  have hcube : sinProd N (N / 6) ^ 3 = Real.exp (3 * Real.log (sinProd N (N / 6))) := by
    rw [show 3 * Real.log (sinProd N (N / 6)) = ((3 : ℕ) : ℝ) * Real.log (sinProd N (N / 6))
      by norm_num, Real.exp_nat_mul, Real.exp_log hs]
  refine le_trans (norm_ohtsukiSum_le N) ?_
  rw [hcube, div_eq_mul_inv, ← Real.exp_neg]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Real.exp_le_exp.mpr
  linarith

/-! ## The rate: `Λ` is increasing on `(0, π/6]` -/

end QOU.Knot.FiveTwoHorn
