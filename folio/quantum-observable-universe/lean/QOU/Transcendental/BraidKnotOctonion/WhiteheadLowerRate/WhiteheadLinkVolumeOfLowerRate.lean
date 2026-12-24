import QOU.Transcendental.BraidKnotOctonion.WhiteheadLowerRate.EventuallyOneLtNorm
import QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate
import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds

/-!
# `WhiteheadLowerRate`, step 3 of 4: `whiteheadLink_volume_of_lowerRate`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLowerRate` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 whiteheadLink_volume_of_lowerRate
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-- **The Whitehead-link volume conjecture from the one-sided rate**
    (sorry-free given the class).

    `(2π/N)·log‖J_N(W)‖ → Vol(𝓑₃)/2 = 4G = Vol(L5a1)`.

    The upper half is unconditional — the triangle bound
    `norm_whiteheadLinkKashaev_le` against the sorry-free majorant rate
    `tendsto_log_whiteheadLinkMajorant_vol`.  Only the lower half uses the
    class. -/
theorem whiteheadLink_volume_of_lowerRate [WhiteheadLinkLowerRate] :
    Filter.Tendsto
      (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log ‖whiteheadLinkKashaev N‖)
      Filter.atTop (nhds (ClausenFunctionMathlibFiller.Vol_Borromean / 2)) := by
  have hmaj := tendsto_log_whiteheadLinkMajorant_vol
  refine tendsto_order.2 ⟨?_, ?_⟩
  · -- below: from the class with `ε = (a − b)/2`
    intro b hb
    have hε : 0 < (ClausenFunctionMathlibFiller.Vol_Borromean / 2 - b) / 2 := by linarith
    filter_upwards [WhiteheadLinkLowerRate.lower _ hε] with N hN
    linarith
  · -- above: the triangle bound against the majorant, which converges to `a`
    intro b hb
    have hmajb : ∀ᶠ N : ℕ in Filter.atTop,
        (2 * π / (N : ℝ)) * Real.log (whiteheadLinkMajorant N) < b :=
      hmaj.eventually (eventually_lt_nhds hb)
    have hNpos : ∀ᶠ N : ℕ in Filter.atTop, 1 ≤ N :=
      Filter.eventually_atTop.2 ⟨1, fun _ h => h⟩
    filter_upwards [hmajb, eventually_one_lt_norm, hNpos] with N hNb hNnorm hNpos
    have hJpos : 0 < ‖whiteheadLinkKashaev N‖ := by linarith
    have hle : ‖whiteheadLinkKashaev N‖ ≤ whiteheadLinkMajorant N :=
      norm_whiteheadLinkKashaev_le N
    have hNR : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hNpos
    have hcoef : 0 < 2 * π / (N : ℝ) := by positivity
    have hlog : Real.log ‖whiteheadLinkKashaev N‖
        ≤ Real.log (whiteheadLinkMajorant N) := Real.log_le_log hJpos hle
    have : (2 * π / (N : ℝ)) * Real.log ‖whiteheadLinkKashaev N‖
        ≤ (2 * π / (N : ℝ)) * Real.log (whiteheadLinkMajorant N) :=
      mul_le_mul_of_nonneg_left hlog hcoef.le
    linarith


end QOU.Knot.FigureEightVolume
