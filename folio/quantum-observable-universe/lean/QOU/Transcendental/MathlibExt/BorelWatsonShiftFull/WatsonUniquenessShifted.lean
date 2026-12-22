import QOU.Transcendental.MathlibExt.BorelWatsonShiftFull.IsBigOExpShift
import QOU.Transcendental.MathlibExt.BorelWatsonUniqueness
import MathlibExt.BorelWatsonBoundary
import QOU.Transcendental.MathlibExt.BorelWatsonShift

/-!
# `BorelWatsonShiftFull`, step 4 of 5: `watson_uniqueness_shifted`

Split from `QOU.Transcendental.MathlibExt.BorelWatsonShiftFull` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 watson_uniqueness_shifted
-/


namespace Borel

open Filter Bornology Topology Complex Set Asymptotics
open scoped Topology


/-- **Shifted Watson uniqueness.** Brick 3's `watson_uniqueness_rhp`, transported
    to the shifted half-plane `{re ≥ ε}` by applying it to `w ↦ f(w+ε)`,
    `w ↦ g(w+ε)` on `{re > 0}`. All six hypotheses move across the shift: the
    `DiffContOnCl` regularity via `diffContOnCl_comp_add_const`, the growth
    bounds via `isBigO_exp_shift`, and (directly, matching the shifted
    evaluation points) the imaginary-axis→vertical-line `{re = ε}` boundedness
    and the shifted positive-real-axis stretched-exp decay. The conclusion is
    pulled back from `{re ≥ 0}` to `{re ≥ ε}` by `w = z − ε`. -/
theorem watson_uniqueness_shifted {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℂ E] {f g : ℂ → E} {C b s ε : ℝ} (hb : 0 < b) (hs : 1 < s)
    (hfd : DiffContOnCl ℂ f {z : ℂ | ε < z.re})
    (hgd : DiffContOnCl ℂ g {z : ℂ | ε < z.re})
    (hfexp : ∃ c < (2 : ℝ), ∃ B, f =O[cobounded ℂ ⊓ 𝓟 {z : ℂ | ε < z.re}]
      fun z => Real.exp (B * ‖z‖ ^ c))
    (hgexp : ∃ c < (2 : ℝ), ∃ B, g =O[cobounded ℂ ⊓ 𝓟 {z : ℂ | ε < z.re}]
      fun z => Real.exp (B * ‖z‖ ^ c))
    (hfim : ∃ C, ∀ x : ℝ, ‖f ((x : ℂ) * Complex.I + (ε : ℂ))‖ ≤ C)
    (hgim : ∃ C, ∀ x : ℝ, ‖g ((x : ℂ) * Complex.I + (ε : ℂ))‖ ≤ C)
    (hre : ∀ᶠ x : ℝ in atTop,
      ‖f ((x : ℂ) + (ε : ℂ)) - g ((x : ℂ) + (ε : ℂ))‖ ≤ C * Real.exp (-b * x ^ s)) :
    Set.EqOn f g {z : ℂ | ε ≤ z.re} := by
  have key : Set.EqOn (fun w => f (w + (ε : ℂ))) (fun w => g (w + (ε : ℂ)))
      {z : ℂ | 0 ≤ z.re} :=
    watson_uniqueness_rhp hb hs (diffContOnCl_comp_add_const hfd)
      (diffContOnCl_comp_add_const hgd) (isBigO_exp_shift hfexp)
      (isBigO_exp_shift hgexp) hfim hgim hre
  intro z hz
  have hw : (z - (ε : ℂ)) ∈ {w : ℂ | 0 ≤ w.re} := by
    simp only [mem_setOf_eq, Complex.sub_re, Complex.ofReal_re]
    simp only [mem_setOf_eq] at hz; linarith
  have := key hw
  simpa using this


end Borel
