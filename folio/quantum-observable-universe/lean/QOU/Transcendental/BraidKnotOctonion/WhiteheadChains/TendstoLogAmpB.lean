import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.LobQuarter
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.Lemma3

/-!
# Whitehead chains: `tendsto_log_ampB`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 tendsto_log_ampB
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- The centre of the window: `B_N = S̃_N e^{O(1/N)}`. -/
theorem tendsto_log_ampB :
    Tendsto (fun N : ℕ => Real.log (ampB N)
      - (2 * N / π * Cl_2 (π / 2) - Real.log (2 * N) / 2)) atTop (𝓝 0) := by
  have h1 : Tendsto (fun N : ℕ => (π / N) * Qf (((N / 2 : ℕ) : ℝ) - N / 2)
      (((N / 4 : ℕ) : ℝ) - N / 4)) atTop (𝓝 0) := by
    have h2 : Tendsto (fun N : ℕ => 5 * π * (N : ℝ)⁻¹) atTop (𝓝 0) := by
      simpa using (tendsto_inv_atTop_zero.comp
        (tendsto_natCast_atTop_atTop (R := ℝ))).const_mul (5 * π)
    refine squeeze_zero_norm' ?_ h2
    refine Eventually.of_forall fun N => ?_
    have a1 := abs_half_sub N
    have a2 := abs_quarter_sub N
    rw [show (1 : ℝ) / 2 * N = N / 2 by ring] at a1
    rw [show (1 : ℝ) / 4 * N = N / 4 by ring] at a2
    set x := ((N / 2 : ℕ) : ℝ) - N / 2
    set y := ((N / 4 : ℕ) : ℝ) - N / 4
    have hx := abs_le.mp a1
    have hy := abs_le.mp a2
    have hQ : |Qf x y| ≤ 5 := by
      unfold Qf
      rw [abs_le]
      constructor <;> nlinarith [mul_nonneg (by linarith [hx.1] : 0 ≤ 1 + x) (by linarith [hy.2] : 0 ≤ 1 - y),
        mul_nonneg (by linarith [hx.2] : 0 ≤ 1 - x) (by linarith [hy.1] : 0 ≤ 1 + y),
        mul_nonneg (by linarith [hx.1] : 0 ≤ 1 + x) (by linarith [hy.1] : 0 ≤ 1 + y),
        mul_nonneg (by linarith [hx.2] : 0 ≤ 1 - x) (by linarith [hy.2] : 0 ≤ 1 - y),
        mul_nonneg (by linarith [hx.1] : 0 ≤ 1 + x) (by linarith [hx.2] : 0 ≤ 1 - x),
        mul_nonneg (by linarith [hy.1] : 0 ≤ 1 + y) (by linarith [hy.2] : 0 ≤ 1 - y)]
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (by positivity : 0 ≤ π / (N : ℝ))]
    calc π / N * |Qf x y| ≤ π / N * 5 := by gcongr
      _ = _ := by ring
  have h := lemma_3.add h1
  rw [add_zero] at h
  refine h.congr fun N => ?_
  unfold ampB Dw
  rw [Real.log_exp, lob_quarter]
  ring

end QOU.Knot.WhiteheadChain
