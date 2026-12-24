import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.LeLogTwoSinSecant

/-!
# `KashaevTailBound`, step 7 of 22: `kashaevProd_succ_ge_exp`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevTailBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevTailBound.lean`.

Archimedean step: T3 kashaevProd_succ_ge_exp
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- One step of the left tail: below the saddle the ratio is at least
`exp(2(θ* − θ)/√3)`. -/
theorem kashaevProd_succ_ge_exp {N k : ℕ} (hN : N ≠ 0)
    (hlo : 2 * N ≤ 3 * (k + 1)) (hhi : 6 * (k + 1) ≤ 5 * N) :
    kashaevProd N k
        * Real.exp (2 * (5 * π / 6 - ((k : ℝ) + 1) * π / N) / Real.sqrt 3)
      ≤ kashaevProd N (k + 1) := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have hloR : 2 * (N : ℝ) ≤ 3 * ((k : ℝ) + 1) := by exact_mod_cast hlo
  have hhiR : 6 * ((k : ℝ) + 1) ≤ 5 * (N : ℝ) := by exact_mod_cast hhi
  have h1 : 2 * π / 3 ≤ ((k : ℝ) + 1) * π / N := by
    rw [le_div_iff₀ hNR]; nlinarith
  have h2 : ((k : ℝ) + 1) * π / N ≤ 5 * π / 6 := by
    rw [div_le_iff₀ hNR]; nlinarith
  have hθ0 : 0 < ((k : ℝ) + 1) * π / N := lt_of_lt_of_le (by linarith) h1
  have hθpi : ((k : ℝ) + 1) * π / N < π := lt_of_le_of_lt h2 (by linarith)
  have hs : 0 < Real.sin (((k : ℝ) + 1) * π / N) :=
    Real.sin_pos_of_pos_of_lt_pi hθ0 hθpi
  have hsec := le_log_two_sin_secant h1 h2
  have hkey : Real.exp (2 * (5 * π / 6 - ((k : ℝ) + 1) * π / N) / Real.sqrt 3)
      ≤ (2 * Real.sin (((k : ℝ) + 1) * π / N)) ^ 2 := by
    have hlog : 2 * (5 * π / 6 - ((k : ℝ) + 1) * π / N) / Real.sqrt 3
        ≤ Real.log ((2 * Real.sin (((k : ℝ) + 1) * π / N)) ^ 2) := by
      rw [Real.log_pow]
      push_cast
      have hmul := mul_le_mul_of_nonneg_left hsec (by norm_num : (0 : ℝ) ≤ 2)
      ring_nf at hmul ⊢
      linarith
    calc Real.exp (2 * (5 * π / 6 - ((k : ℝ) + 1) * π / N) / Real.sqrt 3)
        ≤ Real.exp (Real.log ((2 * Real.sin (((k : ℝ) + 1) * π / N)) ^ 2)) :=
          Real.exp_le_exp.mpr hlog
      _ = (2 * Real.sin (((k : ℝ) + 1) * π / N)) ^ 2 :=
          Real.exp_log (by positivity)
  rw [kashaevProd_succ]
  exact mul_le_mul_of_nonneg_left hkey (kashaevProd_nonneg N k)

end QOU.Knot.FigureEightVolume
