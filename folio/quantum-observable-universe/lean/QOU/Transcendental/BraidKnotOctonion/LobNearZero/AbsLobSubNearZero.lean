import QOU.Transcendental.BraidKnotOctonion.LobNearZero.IntegralLogSincEq
import QOU.Transcendental.BraidKnotOctonion.LobNearZero

/-!
# `LobNearZero`, step 7 of 7: `abs_Lob_sub_near_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.LobNearZero` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abs_Lob_sub_near_zero
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 3 — the constant -/

/-- **Λ near zero, with its constant:** `|Λ(b) − (b − b·log(2b))| ≤ b³/3`
for `0 < b ≤ 1`.

This is the ingredient gap (A) was missing.  Everything else in the Kashaev
expansion is bookkeeping over Euler–Maclaurin and Stirling; this is where the
`−½log(2N sin θ)` constant comes from. -/
theorem abs_Lob_sub_near_zero {b : ℝ} (hb0 : 0 < b) (hb1 : b ≤ 1) :
    |Lob b - (b - b * Real.log (2 * b))| ≤ b ^ 3 / 3 := by
  have hbpi : b < π := lt_of_le_of_lt hb1 (by linarith [Real.two_le_pi])
  -- the `ε`-family, continuous at `0` with value `0`
  set B : ℝ → ℝ := fun ε => Lob ε + ε * Real.log (2 * ε) - ε with hBdef
  have hmulcont : Continuous (fun ε : ℝ => ε * Real.log (2 * ε)) := by
    have hrw : (fun ε : ℝ => ε * Real.log (2 * ε))
        = fun ε : ℝ => ((2 * ε) * Real.log (2 * ε)) / 2 := by
      funext ε; ring
    rw [hrw]
    exact ((Real.continuous_mul_log.comp
      (continuous_const.mul continuous_id))).div_const _
  have hBcont : Continuous B :=
    (continuous_Lob.add hmulcont).sub continuous_id
  have hB0 : B 0 = 0 := by simp [hBdef]
  -- the uniform bound for every `ε ∈ (0, b]`
  have key : ∀ ε ∈ Set.Ioc (0 : ℝ) b,
      |(Lob b - (b - b * Real.log (2 * b))) - B ε| ≤ b ^ 3 / 3 := by
    intro ε hε
    obtain ⟨hε0, hεb⟩ := hε
    have hI := integral_logSinc_eq hε0 hbpi hεb
    have hbound : ‖∫ t in ε..b, logSinc t‖ ≤ (b ^ 2 / 3) * |b - ε| := by
      refine intervalIntegral.norm_integral_le_of_norm_le_const (fun x hx => ?_)
      rw [Set.uIoc_of_le hεb, Set.mem_Ioc] at hx
      have hx0 : 0 < x := lt_trans hε0 hx.1
      have hx1 : x ≤ 1 := le_trans hx.2 hb1
      have := abs_logSinc_le hx0 hx1
      rw [Real.norm_eq_abs]
      nlinarith [sq_nonneg x, sq_nonneg (b - x), hx.2, hx0.le]
    have hlen : |b - ε| ≤ b := by rw [abs_of_nonneg (by linarith)]; linarith
    have hb2 : (0 : ℝ) ≤ b ^ 2 / 3 := by positivity
    have : ‖∫ t in ε..b, logSinc t‖ ≤ b ^ 3 / 3 := by
      refine le_trans hbound ?_
      calc (b ^ 2 / 3) * |b - ε| ≤ (b ^ 2 / 3) * b := by
            exact mul_le_mul_of_nonneg_left hlen hb2
        _ = b ^ 3 / 3 := by ring
    rw [Real.norm_eq_abs] at this
    rw [hI] at this
    rw [hBdef]
    calc |(Lob b - (b - b * Real.log (2 * b)))
            - (Lob ε + ε * Real.log (2 * ε) - ε)|
        = |(Lob ε - Lob b)
            - (b * Real.log (2 * b) - b - (ε * Real.log (2 * ε) - ε))| := by
          rw [abs_sub_comm]; ring_nf
      _ ≤ b ^ 3 / 3 := this
  -- pass to the limit `ε → 0⁺`
  have htend : Filter.Tendsto
      (fun ε => |(Lob b - (b - b * Real.log (2 * b))) - B ε|)
      (nhdsWithin 0 (Set.Ioi 0))
      (nhds |(Lob b - (b - b * Real.log (2 * b))) - B 0|) :=
    ((continuous_abs.comp (continuous_const.sub hBcont)).tendsto 0).mono_left
      nhdsWithin_le_nhds
  have hfinal := le_of_tendsto htend
    (Filter.eventually_of_mem (Ioc_mem_nhdsGT hb0) key)
  rw [hB0, sub_zero] at hfinal
  exact hfinal

end QOU.Knot.FigureEightVolume
