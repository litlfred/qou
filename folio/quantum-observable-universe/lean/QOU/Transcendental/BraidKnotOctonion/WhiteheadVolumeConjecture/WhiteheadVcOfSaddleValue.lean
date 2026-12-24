import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture.InnerSumSaddleScaledLogDiffTendstoZero
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `WhiteheadVolumeConjecture`, step 10 of 11: `whitehead_vc_of_saddle_value`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 whitehead_vc_of_saddle_value
-/


namespace QOU.Knot.WhiteheadVC

open Real Finset


/-- **Conditional VC (sorry-free).**  IF the scaled log of the saddle TERM
    converges to `4G`, THEN so does the scaled log of the inner sum — immediate
    from the capstone (`inner = (inner − saddle) + saddle`, and the difference
    → 0).  This isolates the single genuinely-open input (the saddle-value =
    `4G` identification, van der Veen's Clausen/Lobachevsky evaluation) as an
    explicit hypothesis rather than a `sorry`; discharging that hypothesis via
    the landed `Clausen` machinery closes the Whitehead VC. -/
theorem whitehead_vc_of_saddle_value
    (nseq kseq : ℕ → ℕ)
    (hvalid : ∀ N, 2 ≤ N →
        (whiteheadS N (nseq N) (kseq N) ≤ whiteheadInnerSum N (nseq N) ∧
         whiteheadInnerSum N (nseq N) ≤ (N - nseq N) • whiteheadS N (nseq N) (kseq N)))
    (hnlt : ∀ N, 2 ≤ N → nseq N < N)
    (hpos : ∀ N, 2 ≤ N → 0 < whiteheadS N (nseq N) (kseq N))
    (hsaddle : Filter.Tendsto
        (fun N : ℕ => (2 * π / N) * Real.log (whiteheadS N (nseq N) (kseq N)))
        Filter.atTop (nhds (4 * catalanG))) :
    Filter.Tendsto
      (fun N : ℕ => (2 * π / N) * Real.log (whiteheadInnerSum N (nseq N)))
      Filter.atTop (nhds (4 * catalanG)) := by
  have hdiff := innerSum_saddle_scaledLog_diff_tendsto_zero nseq kseq hvalid hnlt hpos
  have hsum := hdiff.add hsaddle
  rw [zero_add] at hsum
  exact hsum.congr (fun N => by ring)

/-- The scaled-log limit of the van der Veen inner sum at the saddle level
    `n = ⌊N/2⌋`: `(2π/N)·log(Σ_k S_{⌊N/2⌋,k}) → 4G`.

    This is the magnitude half of the Whitehead volume conjecture, not the
    conjecture for `J_N(W)` itself: that also needs the non-cancellation of the
    phased outer sum (`VdVWhiteheadLemma4`).  An instance is proved
    unconditionally in `QOU.Knot.WhiteheadSaddle` from
    `whitehead_vc_innerSum_half`. -/
class WhiteheadVolumeConjectureLimit (kashaev : ℕ → ℝ) (hk : ∀ N, kashaev N = whiteheadInnerSum N (N / 2)) : Prop where
  /-- The limit holds. -/
  limit : Filter.Tendsto (fun N : ℕ => (2 * π / N) * Real.log (kashaev N)) Filter.atTop (nhds (4 * catalanG))


end QOU.Knot.WhiteheadVC
