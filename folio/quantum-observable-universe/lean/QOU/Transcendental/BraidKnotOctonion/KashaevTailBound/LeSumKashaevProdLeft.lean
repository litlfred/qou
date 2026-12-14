import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.KashaevProdGeLeft

/-!
# `KashaevTailBound`, step 13 of 22: `le_sum_kashaevProd_left`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevTailBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevTailBound.lean`.

Archimedean step: T3 le_sum_kashaevProd_left
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-! ## Part 8 — the sum below the saddle is at least `m` terms' worth

The mirror of Part 5/6's upper bounds.  It needs no integral comparison and no
Gaussian integral: the exponent `d(d+1)` is monotone in `d`, so every term of
`∑_{d<m}` is at least the LAST one, and the sum is at least `m` copies of it.
Choosing `m ≈ √(N/(√3π))` makes that last term `≥ e^{−1}`, so the sum is
`≥ e^{−1}·m·g_{k*}` — the `√N` from below. -/

/-- **Lower bound for the window sum**, the mirror of
`sum_kashaevProd_left_window_le`.  Every term is at least the last. -/
theorem le_sum_kashaevProd_left {N : ℕ} (hN : 6 ≤ N) (m : ℕ) (hm : m ≤ 5 * N / 6) :
    kashaevProd N (5 * N / 6)
        * ((m : ℝ) * Real.exp (-(Real.sqrt 3 * π * (m : ℝ) * ((m : ℝ) - 1) / N)))
      ≤ ∑ d ∈ Finset.range m, kashaevProd N (5 * N / 6 - d) := by
  have hN0 : N ≠ 0 := by omega
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN0
  have hs3 : (0 : ℝ) < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hterm : ∀ d ∈ Finset.range m,
      kashaevProd N (5 * N / 6)
          * Real.exp (-(Real.sqrt 3 * π * (m : ℝ) * ((m : ℝ) - 1) / N))
        ≤ kashaevProd N (5 * N / 6 - d) := by
    intro d hd
    rw [Finset.mem_range] at hd
    have hdm : (d : ℝ) * ((d : ℝ) + 1) ≤ (m : ℝ) * ((m : ℝ) - 1) := by
      have h1 : (d : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hd
      have h0 : (0 : ℝ) ≤ (d : ℝ) := Nat.cast_nonneg d
      nlinarith
    have hmono : Real.exp (-(Real.sqrt 3 * π * (m : ℝ) * ((m : ℝ) - 1) / N))
        ≤ Real.exp (-(Real.sqrt 3 * π * (d : ℝ) * ((d : ℝ) + 1) / N)) := by
      refine Real.exp_le_exp.mpr ?_
      rw [neg_le_neg_iff, div_le_div_iff_of_pos_right hNR]
      nlinarith [mul_le_mul_of_nonneg_left hdm (mul_nonneg hs3.le hpi.le)]
    refine le_trans (mul_le_mul_of_nonneg_left hmono (kashaevProd_nonneg N _)) ?_
    exact kashaevProd_ge_left hN d (by omega)
  have hcard := Finset.card_nsmul_le_sum (Finset.range m)
    (fun d => kashaevProd N (5 * N / 6 - d))
    (kashaevProd N (5 * N / 6)
      * Real.exp (-(Real.sqrt 3 * π * (m : ℝ) * ((m : ℝ) - 1) / N))) hterm
  rw [Finset.card_range, nsmul_eq_mul] at hcard
  calc kashaevProd N (5 * N / 6)
        * ((m : ℝ) * Real.exp (-(Real.sqrt 3 * π * (m : ℝ) * ((m : ℝ) - 1) / N)))
      = (m : ℝ) * (kashaevProd N (5 * N / 6)
          * Real.exp (-(Real.sqrt 3 * π * (m : ℝ) * ((m : ℝ) - 1) / N))) := by ring
    _ ≤ _ := hcard

end QOU.Knot.FigureEightVolume
