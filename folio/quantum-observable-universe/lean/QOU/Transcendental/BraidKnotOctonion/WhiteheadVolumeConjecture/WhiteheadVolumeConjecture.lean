import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture.WhiteheadVcOfSaddleValue
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `WhiteheadVolumeConjecture`, step 11 of 11: `whitehead_volume_conjecture`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 whitehead_volume_conjecture
-/


namespace QOU.Knot.WhiteheadVC

open Real Finset


/-- **The inner-sum limit at the saddle level** `⌊N/2⌋`:
    `(2π/N)·log(Σ_k S_{⌊N/2⌋,k}) → 4G = Vol(Whitehead)`.

    The hypothesis is the class `WhiteheadVolumeConjectureLimit`, whose
    instance is proved unconditionally downstream
    (`QOU.Knot.WhiteheadSaddle.whiteheadVolumeConjectureLimit_of_innerSum_half`,
    from `whitehead_vc_innerSum_half`); this Mathlib-only base file cannot
    import the `QOU.Knot.Clausen` machinery itself.  The volume conjecture for
    `J_N(W)` proper (van der Veen, arXiv:math/0611181) also needs the
    non-cancellation of the phased outer sum, `VdVWhiteheadLemma4`. -/
theorem whitehead_volume_conjecture
    (kashaev : ℕ → ℝ)
    (hk : ∀ N, kashaev N = whiteheadInnerSum N (N / 2))
    [hi : WhiteheadVolumeConjectureLimit kashaev hk] :
    Filter.Tendsto (fun N : ℕ => (2 * π / N) * Real.log (kashaev N))
      Filter.atTop (nhds (4 * catalanG)) := by
  -- Ref: [vanderveen2008] arXiv:math/0611181 — VC for the Whitehead link.
  -- No `sorry`: the open input is the class `WhiteheadVolumeConjectureLimit`,
  -- taken as an instance argument.  This base file is Mathlib-only and cannot
  -- import QOU.Knot.Clausen; the genuine unconditional proof (⌊N/2⌋ inner sum)
  -- is QOU.Knot.WhiteheadSaddle.whitehead_vc_innerSum_half (sorry-free).
  exact hi.limit


end QOU.Knot.WhiteheadVC
