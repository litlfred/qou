import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.LogTwoSinLeTangent

/-!
# `KashaevTailBound`, step 3 of 22: `kashaevProd_succ_le_exp`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevTailBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevTailBound.lean`.

Archimedean step: T3 kashaevProd_succ_le_exp
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-! ## Part 3 — the right tail is Gaussian -/

/-- One step of the right tail: past the saddle the ratio is at most
`exp(−2√3 (θ − θ*))`. -/
theorem kashaevProd_succ_le_exp {N k : ℕ} (hN : N ≠ 0) (hkN : k + 1 < N) :
    kashaevProd N (k + 1)
      ≤ kashaevProd N k
        * Real.exp (-(2 * Real.sqrt 3) * (((k : ℝ) + 1) * π / N - 5 * π / 6)) := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have hkR : (0 : ℝ) ≤ (k : ℝ) := Nat.cast_nonneg k
  have hθ0 : 0 < ((k : ℝ) + 1) * π / N := by positivity
  have hθpi : ((k : ℝ) + 1) * π / N < π := by
    rw [div_lt_iff₀ hNR]
    have : (k : ℝ) + 1 < (N : ℝ) := by exact_mod_cast hkN
    nlinarith
  have hs : 0 < Real.sin (((k : ℝ) + 1) * π / N) :=
    Real.sin_pos_of_pos_of_lt_pi hθ0 hθpi
  have htan := log_two_sin_le_tangent hθ0 hθpi
  have hkey : (2 * Real.sin (((k : ℝ) + 1) * π / N)) ^ 2
      ≤ Real.exp (-(2 * Real.sqrt 3) * (((k : ℝ) + 1) * π / N - 5 * π / 6)) := by
    have hpos : (0 : ℝ) < 2 * Real.sin (((k : ℝ) + 1) * π / N) := by linarith
    have hlog : Real.log ((2 * Real.sin (((k : ℝ) + 1) * π / N)) ^ 2)
        ≤ -(2 * Real.sqrt 3) * (((k : ℝ) + 1) * π / N - 5 * π / 6) := by
      rw [Real.log_pow]
      push_cast
      nlinarith [htan]
    calc (2 * Real.sin (((k : ℝ) + 1) * π / N)) ^ 2
        = Real.exp (Real.log ((2 * Real.sin (((k : ℝ) + 1) * π / N)) ^ 2)) :=
          (Real.exp_log (by positivity)).symm
      _ ≤ _ := Real.exp_le_exp.mpr hlog
  rw [kashaevProd_succ]
  exact mul_le_mul_of_nonneg_left hkey (kashaevProd_nonneg N k)

end QOU.Knot.FigureEightVolume
