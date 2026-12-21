import QOU.Transcendental.BraidKnotOctonion.KashaevArgmax
import QOU.Transcendental.BraidKnotOctonion.KashaevArgmax.KashaevProdLeArgmax
import QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle
import QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle.AbsLobTaylorSaddle
import QOU.Transcendental.MathlibExt.TrapezoidRule
import QOU.Transcendental.MathlibExt.GaussianSumBound
import QOU.Transcendental.MathlibExt.GaussianSumBound.SumExpNegMulMulPredLe
import Mathlib.Analysis.Calculus.MeanValue

/-!
# `KashaevTailBound`, step 1 of 22: `cot_antitoneOn`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevTailBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevTailBound.lean`.

Archimedean step: T3 cot_antitoneOn
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-! ## Part 1 — `cot` is antitone on `(0, π)` -/

/-- `cot` is antitone on any `[c,d] ⊂ (0, π)`: its derivative is `−csc² < 0`. -/
theorem cot_antitoneOn {c d : ℝ} (hc : 0 < c) (hd : d < π) :
    AntitoneOn (fun θ => Real.cos θ / Real.sin θ) (Set.Icc c d) := by
  have hmem : ∀ x ∈ Set.Icc c d, 0 < x ∧ x < π := by
    intro x hx
    rw [Set.mem_Icc] at hx
    exact ⟨lt_of_lt_of_le hc hx.1, lt_of_le_of_lt hx.2 hd⟩
  refine antitoneOn_of_deriv_nonpos (convex_Icc c d) ?_ ?_ ?_
  · intro x hx
    obtain ⟨h0, hpi⟩ := hmem x hx
    exact ((MathlibExt.hasDerivAt_cos_div_sin
      (ne_of_gt (Real.sin_pos_of_pos_of_lt_pi h0 hpi))).continuousAt).continuousWithinAt
  · intro x hx
    rw [interior_Icc, Set.mem_Ioo] at hx
    obtain ⟨h0, hpi⟩ := hmem x (Set.mem_Icc.mpr ⟨le_of_lt hx.1, le_of_lt hx.2⟩)
    exact (MathlibExt.hasDerivAt_cos_div_sin
      (ne_of_gt (Real.sin_pos_of_pos_of_lt_pi h0 hpi))).differentiableAt.differentiableWithinAt
  · intro x hx
    rw [interior_Icc, Set.mem_Ioo] at hx
    obtain ⟨h0, hpi⟩ := hmem x (Set.mem_Icc.mpr ⟨le_of_lt hx.1, le_of_lt hx.2⟩)
    have hs : Real.sin x ≠ 0 := ne_of_gt (Real.sin_pos_of_pos_of_lt_pi h0 hpi)
    rw [(MathlibExt.hasDerivAt_cos_div_sin hs).deriv]
    have : (0 : ℝ) < Real.sin x ^ 2 := pow_pos (Real.sin_pos_of_pos_of_lt_pi h0 hpi) 2
    have : (0 : ℝ) < 1 / Real.sin x ^ 2 := by positivity
    linarith

end QOU.Knot.FigureEightVolume
