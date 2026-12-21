/-
# The Whitehead-link VC needs only a ONE-SIDED rate (bean qou-u1b5)

`WhiteheadLinkScaffold` states the remaining gap as the conditional class
`VdVWhiteheadLemma4`:

    ∃ p, ∀ᶠ N, whiteheadLinkMajorant N ≤ N^p · ‖whiteheadLinkKashaev N‖

a two-sided polynomial comparison between the majorant and the modulus.  That
is van der Veen's Lemma 4 as stated, and it is more than the volume conjecture
needs.

**The upper half is already closed, sorry-free**, by two results on `main`:

* `norm_whiteheadLinkKashaev_le`      — `‖J_N‖ ≤ majorant N`  (triangle ineq.)
* `tendsto_log_whiteheadLinkMajorant_vol` — `(2π/N)·log(majorant N) → 4G`

so `limsup (2π/N)·log‖J_N‖ ≤ 4G` is a fact, not a hypothesis.  Everything still
open lives on the **other** side. This file makes that precise: it introduces

    WhiteheadLinkLowerRate :   ∀ ε > 0, ∀ᶠ N,  4G − ε ≤ (2π/N)·log‖J_N‖

— a one-sided asymptotic lower bound, no majorant, no exponent `p` — proves the
volume conjecture from it (`whiteheadLink_volume_of_lowerRate`, sorry-free), and
proves `VdVWhiteheadLemma4 → WhiteheadLinkLowerRate` so that nothing is lost:
anyone who discharges Lemma 4 still gets the conclusion, and anyone attacking
the problem now has a strictly weaker target.

Why the narrowing is worth having: Lemma 4 asks for a comparison uniform in the
exponent `p` against the *whole* majorant, which is a statement about the phased
sum's cancellation structure at every scale.  The lower rate asks only that the
sum not lose exponential order — the single quantitative fact the squeeze
consumes.  It is also the half that the sibling programme
(`QOU/Knot/WhiteheadSaddleClausen.lean`, `qou-t2sc`, sorry-free) is closest to,
having already proved the *inner sum at the saddle slice* attains `4G`; what
remains there is non-cancellation of the outer phased `n`-sum.  See
`docs/coordination/whitehead-link-volume-conjecture-join.md`.

**No claim is made here that either class is proved.**  `VdVWhiteheadLemma4`
has no instance in the corpus, and neither does `WhiteheadLinkLowerRate`; this
file only relocates the open problem to the weakest form that suffices.

Archimedean (ℝ).
-- Ref: [vanderveen2008] arXiv:math/0611181, Lemma 4
-/

import QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate
import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds

namespace QOU.Knot.FigureEightVolume

/-! Archimedean step: T3 `vol_borromean_half_pos`. The remaining 3 statement(s) of this file are one per module in the `WhiteheadLowerRate/` chain; import `QOU.Transcendental.BraidKnotOctonion.WhiteheadLowerRate.LowerRateOfLemma4` for all of them. -/

open Real

/-- The volume target is positive — needed to turn the lower rate into
    positivity of `‖J_N‖`, since `Real.log` is junk-valued at `0`. -/
theorem vol_borromean_half_pos : 0 < ClausenFunctionMathlibFiller.Vol_Borromean / 2 := by
  have hV : ClausenFunctionMathlibFiller.Vol_Borromean
      = 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) := rfl
  have hG : 0 < ClausenFunctionMathlibFiller.Cl_2 (π / 2) := Cl_2_pi_div_two_pos
  rw [hV]; linarith

/-- **The one-sided rate the volume conjecture actually needs.**

    Strictly weaker than `VdVWhiteheadLemma4` (see `lowerRate_of_lemma4`): it
    mentions neither the majorant nor a polynomial exponent, only that the
    scaled log-modulus is not asymptotically below the volume.

    OPEN: no instance exists in this corpus. -/
class WhiteheadLinkLowerRate : Prop where
  /-- For every `ε > 0`, eventually `4G − ε ≤ (2π/N)·log‖J_N‖`. -/
  lower : ∀ ε : ℝ, 0 < ε → ∀ᶠ N : ℕ in Filter.atTop,
    ClausenFunctionMathlibFiller.Vol_Borromean / 2 - ε
      ≤ (2 * π / (N : ℝ)) * Real.log ‖whiteheadLinkKashaev N‖


end QOU.Knot.FigureEightVolume
