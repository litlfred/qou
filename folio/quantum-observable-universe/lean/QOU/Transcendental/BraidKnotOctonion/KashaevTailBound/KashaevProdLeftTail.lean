import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.KashaevProdSuccGeExp

/-!
# `KashaevTailBound`, step 8 of 22: `kashaevProd_left_tail`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevTailBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevTailBound.lean`.

Archimedean step: T3 kashaevProd_left_tail
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **The left tail is Gaussian too.**  For `b ≤ 5N/6` and `d` steps back that
stay above `2π/3`,

    kashaevProd N (b−d) ≤ kashaevProd N b · exp(−π d(d−1)/(√3 N)).

The step-`d` gain is `θ* − θ_{b−d}`, which is at least `d·h` precisely because
`b ≤ 5N/6` — the same arithmetic progression as the right tail, run backwards,
with `1/√3` in place of `√3` because a secant is shallower than the tangent. -/
theorem kashaevProd_left_tail {N b : ℕ} (hN : N ≠ 0) (hb : 6 * b ≤ 5 * N)
    (d : ℕ) (hd : d ≤ b) (hlo : 2 * N ≤ 3 * (b - d)) :
    kashaevProd N (b - d)
      ≤ kashaevProd N b
        * Real.exp (-(π * (d : ℝ) * ((d : ℝ) - 1) / (Real.sqrt 3 * (N : ℝ)))) := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have hs3 : (0 : ℝ) < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hbR : 6 * (b : ℝ) ≤ 5 * (N : ℝ) := by exact_mod_cast hb
  induction d with
  | zero => simp
  | succ n ih =>
      have hn : n ≤ b := by omega
      have hlon : 2 * N ≤ 3 * (b - n) := by omega
      have hprev := ih hn hlon
      -- one more step back, from `b − n − 1` to `b − n`
      have hsucc : b - (n + 1) + 1 = b - n := by omega
      have hstep := kashaevProd_succ_ge_exp (N := N) (k := b - (n + 1)) hN
        (by omega) (by omega)
      rw [hsucc] at hstep
      have hcast : ((b - (n + 1) : ℕ) : ℝ) + 1 = ((b - n : ℕ) : ℝ) := by
        have : (b - (n + 1) : ℕ) + 1 = (b - n : ℕ) := by omega
        exact_mod_cast congrArg (Nat.cast : ℕ → ℝ) this
      rw [hcast] at hstep
      -- the gain at this step is at least `n·h`
      have hgain : 2 * ((n : ℝ) * π / N) / Real.sqrt 3
          ≤ 2 * (5 * π / 6 - ((b - n : ℕ) : ℝ) * π / N) / Real.sqrt 3 := by
        have hbn : ((b - n : ℕ) : ℝ) + (n : ℝ) ≤ 5 * (N : ℝ) / 6 := by
          have h1 : ((b - n : ℕ) : ℝ) + (n : ℝ) = (b : ℝ) := by
            have : (b - n : ℕ) + n = b := by omega
            exact_mod_cast congrArg (Nat.cast : ℕ → ℝ) this
          rw [h1]; linarith
        have hfrac : ((b - n : ℕ) : ℝ) * π / N + (n : ℝ) * π / N ≤ 5 * π / 6 := by
          rw [← add_div, div_le_iff₀ hNR]
          nlinarith [hbn, hpi.le]
        have hnum : 2 * ((n : ℝ) * π / N)
            ≤ 2 * (5 * π / 6 - ((b - n : ℕ) : ℝ) * π / N) := by linarith
        have h := mul_le_mul_of_nonneg_right hnum
          (le_of_lt (inv_pos.mpr hs3))
        simpa [div_eq_mul_inv] using h
      have hchain : kashaevProd N (b - (n + 1))
          * Real.exp (2 * ((n : ℝ) * π / N) / Real.sqrt 3)
          ≤ kashaevProd N (b - n) :=
        le_trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr hgain)
          (kashaevProd_nonneg N _)) hstep
      -- divide through and fold the two exponentials together
      have hpos : (0 : ℝ) < Real.exp (2 * ((n : ℝ) * π / N) / Real.sqrt 3) :=
        Real.exp_pos _
      have hbound : kashaevProd N (b - (n + 1))
          ≤ kashaevProd N b
            * Real.exp (-(π * (n : ℝ) * ((n : ℝ) - 1) / (Real.sqrt 3 * (N : ℝ))))
            * Real.exp (-(2 * ((n : ℝ) * π / N) / Real.sqrt 3)) := by
        rw [Real.exp_neg (2 * ((n : ℝ) * π / N) / Real.sqrt 3)]
        calc kashaevProd N (b - (n + 1))
            = kashaevProd N (b - (n + 1))
              * Real.exp (2 * ((n : ℝ) * π / N) / Real.sqrt 3)
              * (Real.exp (2 * ((n : ℝ) * π / N) / Real.sqrt 3))⁻¹ := by
                field_simp
          _ ≤ kashaevProd N (b - n)
              * (Real.exp (2 * ((n : ℝ) * π / N) / Real.sqrt 3))⁻¹ :=
                mul_le_mul_of_nonneg_right hchain (by positivity)
          _ ≤ kashaevProd N b
              * Real.exp (-(π * (n : ℝ) * ((n : ℝ) - 1) / (Real.sqrt 3 * (N : ℝ))))
              * (Real.exp (2 * ((n : ℝ) * π / N) / Real.sqrt 3))⁻¹ :=
                mul_le_mul_of_nonneg_right hprev (by positivity)
      refine le_trans hbound (le_of_eq ?_)
      rw [mul_assoc, ← Real.exp_add]
      congr 1
      have hs3ne : Real.sqrt 3 ≠ 0 := ne_of_gt hs3
      have hNne : (N : ℝ) ≠ 0 := ne_of_gt hNR
      push_cast
      field_simp
      ring_nf

end QOU.Knot.FigureEightVolume
