import QOU.Transcendental.MathlibExt.BorelWatsonShiftFull.WatsonUniquenessShifted
import QOU.Transcendental.MathlibExt.BorelWatsonUniqueness
import MathlibExt.BorelWatsonBoundary
import QOU.Transcendental.MathlibExt.BorelWatsonShift

/-!
# `BorelWatsonShiftFull`, step 5 of 5: `watson_uniqueness_rhp_open`

Split from `QOU.Transcendental.MathlibExt.BorelWatsonShiftFull` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 watson_uniqueness_rhp_open
-/


namespace Borel

open Filter Bornology Topology Complex Set Asymptotics
open scoped Topology


/-- **Watson uniqueness on the open right half-plane — COMPLETE.** The capstone:
    if the shifted Watson hypotheses hold on every strictly-interior half-plane
    `{re > ε}` (ε > 0), then `f = g` on the whole open half-plane `{re > 0}`.
    Composes `watson_uniqueness_shifted` (each `{re ≥ ε}` instance) with the
    ε-reduction `eqOn_rhp_of_eqOn_shifted` (brick 4b-ii boundary), which lets
    `ε → 0` while never touching the boundary puncture at `0`. This closes the
    Watson / Nevanlinna–Sokal uniqueness gap on the half-plane. -/
theorem watson_uniqueness_rhp_open {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℂ E] {f g : ℂ → E} {b s : ℝ} (hb : 0 < b) (hs : 1 < s)
    (hshift : ∀ ε : ℝ, 0 < ε → ∃ C : ℝ,
      DiffContOnCl ℂ f {z : ℂ | ε < z.re} ∧
      DiffContOnCl ℂ g {z : ℂ | ε < z.re} ∧
      (∃ c < (2 : ℝ), ∃ B, f =O[cobounded ℂ ⊓ 𝓟 {z : ℂ | ε < z.re}]
        fun z => Real.exp (B * ‖z‖ ^ c)) ∧
      (∃ c < (2 : ℝ), ∃ B, g =O[cobounded ℂ ⊓ 𝓟 {z : ℂ | ε < z.re}]
        fun z => Real.exp (B * ‖z‖ ^ c)) ∧
      (∃ Cf, ∀ x : ℝ, ‖f ((x : ℂ) * Complex.I + (ε : ℂ))‖ ≤ Cf) ∧
      (∃ Cg, ∀ x : ℝ, ‖g ((x : ℂ) * Complex.I + (ε : ℂ))‖ ≤ Cg) ∧
      (∀ᶠ x : ℝ in atTop,
        ‖f ((x : ℂ) + (ε : ℂ)) - g ((x : ℂ) + (ε : ℂ))‖ ≤ C * Real.exp (-b * x ^ s))) :
    Set.EqOn f g {z : ℂ | 0 < z.re} := by
  refine eqOn_rhp_of_eqOn_shifted (fun ε hε => ?_)
  obtain ⟨C, hfd, hgd, hfexp, hgexp, hfim, hgim, hre⟩ := hshift ε hε
  exact watson_uniqueness_shifted hb hs hfd hgd hfexp hgexp hfim hgim hre


end Borel
