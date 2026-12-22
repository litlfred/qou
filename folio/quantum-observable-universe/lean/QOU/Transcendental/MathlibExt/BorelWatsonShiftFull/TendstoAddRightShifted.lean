import QOU.Transcendental.MathlibExt.BorelWatsonShiftFull
import QOU.Transcendental.MathlibExt.BorelWatsonUniqueness
import MathlibExt.BorelWatsonBoundary
import QOU.Transcendental.MathlibExt.BorelWatsonShift

/-!
# `BorelWatsonShiftFull`, step 2 of 5: `tendsto_addRight_shifted`

Split from `QOU.Transcendental.MathlibExt.BorelWatsonShiftFull` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_addRight_shifted
-/


namespace Borel

open Filter Bornology Topology Complex Set Asymptotics
open scoped Topology


/-- The filter of brick 3's growth hypothesis, `cobounded ⊓ 𝓟 {re > 0}`, is
    carried by `w ↦ w + ε` to `cobounded ⊓ 𝓟 {re > ε}`: coboundedness is
    preserved and the open half-plane `{re > 0}` maps into `{re > ε}`. -/
theorem tendsto_addRight_shifted (ε : ℝ) :
    Tendsto (fun w : ℂ => w + (ε : ℂ))
      (cobounded ℂ ⊓ 𝓟 {z : ℂ | 0 < z.re})
      (cobounded ℂ ⊓ 𝓟 {z : ℂ | ε < z.re}) := by
  refine (tendsto_addRight_cobounded _).inf ?_
  rw [tendsto_principal_principal]
  intro w hw
  simp only [mem_setOf_eq, Complex.add_re, Complex.ofReal_re] at hw ⊢
  linarith


end Borel
