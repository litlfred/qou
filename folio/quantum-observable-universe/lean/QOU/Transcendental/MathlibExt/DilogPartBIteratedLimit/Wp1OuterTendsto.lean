import QOU.Transcendental.MathlibExt.DilogPartBIteratedLimit.Wp1BulkTendsto
import QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum
import QOU.Transcendental.MathlibExt.DilogReflection.LiTwoSumSubTwoLiTwoHalf

/-!
# `DilogPartBIteratedLimit`, step 3 of 3: `wp1_outer_tendsto`

Split from `QOU.Transcendental.MathlibExt.DilogPartBIteratedLimit` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 wp1_outer_tendsto
-/


namespace DilogPartBIteratedLimit

open _root_.DilogPartAConvergence _root_.DilogReflection _root_.DilogPartBBranchPointSum
open Filter Topology _root_.QPochhammer


/-- **OUTER limit (`ρ → 1⁻`) of the iterated-limit route.**  The INNER bulk value
    `Li₂(x) − Li₂(ρ)` (the limit of `wp1_bulk_tendsto` for each fixed interior `ρ`)
    tends to the W-P1 target `Li₂(x) − π²/6` as `ρ → 1⁻`, by the sorry-free Abel /
    left-continuity brick `tendsto_LiTwo_nhdsWithin_lt_one` (`Li₂ → π²/6`).  Composing
    with `wp1_bulk_tendsto` realises the **iterated limit**

    `lim_{ρ→1⁻} lim_{q→1⁺} −(1−q)·Σ_{k<n(q)} log(1−xqᵏ)  =  Li₂(x) − π²/6`,

    the W-P1 target, with **no Diophantine input**.  (Combined with W-P2, the
    Dedekind-eta asymptotic of `DilogPartBEulerTail`, this gives the Part-B total
    `reg_n → Li₂(x) − π²/3` under the iterated ordering.  The iterated limit is a
    *weaker* statement than the joint `q→1⁺ × n→∞` limit, whose unconditional pointwise
    form is proved-false; see the coordination ledger.) -/
theorem wp1_outer_tendsto (x : ℝ) :
    Tendsto (fun ρ => LiTwo x - LiTwo ρ) (𝓝[<] (1 : ℝ))
      (𝓝 (LiTwo x - Real.pi ^ 2 / 6)) :=
  tendsto_const_nhds.sub tendsto_LiTwo_nhdsWithin_lt_one


end DilogPartBIteratedLimit
