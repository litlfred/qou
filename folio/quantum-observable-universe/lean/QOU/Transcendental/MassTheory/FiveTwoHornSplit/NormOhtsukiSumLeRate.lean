import QOU.Transcendental.MassTheory.FiveTwoHornSplit.LobLeLobPiDivSix

/-!
# `FiveTwoHornSplit`, step 19 of 20: `norm_ohtsukiSum_le_rate`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T3 norm_ohtsukiSum_le_rate
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

/-- **Rate form.** `|⟨5₂⟩_N|` grows at most like `exp((3N/π)·Λ(π/6))`, times
`N⁴`, an explicit `θ_N` factor, and `exp((3/2)·err_N)` with `err_N = O(1/N²)`. -/
theorem norm_ohtsukiSum_le_rate {N : ℕ} (hN : 6 ≤ N) :
    ‖ohtsukiSum N‖
      ≤ (N : ℝ) ^ 4 * Real.exp (3 * (N : ℝ) / π * Lob (π / 6)
          - 3 / 2 * (Real.log (2 * (N : ℝ) * Real.sin (((N / 6 : ℕ) : ℝ) * π / N))
              + (π / (6 * (N : ℝ))) * (Real.cos (((N / 6 : ℕ) : ℝ) * π / N)
                  / Real.sin (((N / 6 : ℕ) : ℝ) * π / N)))
          + 3 / 2 * logKashaevErr N (N / 6)) := by
  refine le_trans (norm_ohtsukiSum_le_exp hN) ?_
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Real.exp_le_exp.mpr
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hθ0 : 0 < ((N / 6 : ℕ) : ℝ) * π / N := by
    have : (1 : ℝ) ≤ ((N / 6 : ℕ) : ℝ) := by exact_mod_cast (by omega : 1 ≤ N / 6)
    positivity
  have hθ1 : ((N / 6 : ℕ) : ℝ) * π / N ≤ π / 6 := by
    have : 6 * ((N / 6 : ℕ) : ℝ) ≤ N := by exact_mod_cast (by omega : 6 * (N / 6) ≤ N)
    rw [div_le_div_iff₀ hNR (by norm_num)]; nlinarith
  have hL := Lob_le_Lob_pi_div_six hθ0 hθ1
  have hc : 0 ≤ 3 * (N : ℝ) / π := by positivity
  have e : -(3 / 2) * (logKashaevMain N (N / 6) - logKashaevErr N (N / 6))
      = 3 * (N : ℝ) / π * Lob (((N / 6 : ℕ) : ℝ) * π / N)
        - 3 / 2 * (Real.log (2 * (N : ℝ) * Real.sin (((N / 6 : ℕ) : ℝ) * π / N))
            + (π / (6 * (N : ℝ))) * (Real.cos (((N / 6 : ℕ) : ℝ) * π / N)
                / Real.sin (((N / 6 : ℕ) : ℝ) * π / N)))
        + 3 / 2 * logKashaevErr N (N / 6) := by
    unfold logKashaevMain; ring
  rw [e]
  linarith [mul_le_mul_of_nonneg_left hL hc]

/-! ## Reflection: `S_i · S_{N−1−i} = N`, so the amplitudes are 4₁ terms read backwards -/

end QOU.Knot.FiveTwoHorn
