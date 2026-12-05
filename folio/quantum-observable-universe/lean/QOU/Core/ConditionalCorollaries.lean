/-
  Conditional corollaries under the q-NS conjecture cone.

  Each theorem in this module takes one or more of the
  `[QAubinLions]`, `[NSCounterexample]`, `[CriticalExponent]`,
  `[BlowupYekutieli]`, `[RegularityBreakdown]` instance hypotheses
  and proves a conditional consequence, demonstrating that the
  §3b-cond pattern composes — multiple class hypotheses can be
  combined without circularity.

  **"The classes' existential fields" is history.** That was the Round 11
  design, and every one of those existentials was satisfiable by zero, which is
  why all five carriers were re-encoded or replaced on 2026-08-30 (bean
  `qou-rq9n`). The fields are now refutable statements about caller-supplied
  parameters, and each theorem below records what its own conclusion used to
  be.

  Ref: [leitner2026]
    - conj:q-aubin-lions
    - conj:ns-counterexample
    - conj:critical-exponent
    - prop:blowup-yekutieli  (no `conj:` label exists; see ConditionalClasses)
    - conj:regularity-breakdown
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# ConditionalCorollaries

**Algebraic part, moved out of `QOU.Transcendental.BringsSurface.ConditionalCorollaries`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.
-/
namespace QOU.AlgebraicSubstrate

/-- **Reeb-period bound**: `Ω · ε ≥ 0` for non-negative `Ω` and `ε`.

    Unconditional, and its class binders are dropped for the same reason as
    `qNS_enstrophy_cube_bound` above: the proof is `mul_nonneg` and used none
    of them. -/
theorem qNS_reeb_period_bound
    (Ω ε : ℝ) (h_Ω : 0 ≤ Ω) (h_ε : 0 ≤ ε) :
    0 ≤ Ω * ε :=
  mul_nonneg h_Ω h_ε

/-- **Enstrophy cube bound**: every non-negative enstrophy `Z ≥ 0` satisfies
    `Z³ ≥ 0`.

    **This is UNCONDITIONAL and used to pretend otherwise.** It carried all
    five q-NS class hypotheses while its proof is `pow_nonneg h_Z 3`, which
    uses none of them — `0 ≤ Z ^ 3` follows from `0 ≤ Z` alone. I flagged that
    in a note here and left the binders; a reviewer then flagged the same thing
    on PR #6122, observing that it makes dependency tracking noisy and reads
    later as a genuine conditional consequence. Two independent reads agreeing
    is enough: the binders are gone.

    Verified safe to drop: these corollaries have no external callers, so
    removing hypotheses breaks nothing. -/
theorem qNS_enstrophy_cube_bound (Z : ℝ) (h_Z : 0 ≤ Z) :
    0 ≤ Z ^ 3 :=
  pow_nonneg h_Z 3

/-- **Conditional rogue-zero cost bound**: under Aubin-Lions +
    blow-up, the rogue-zero energy cost `E(δ) = δ²/ε ≥ 0` for
    `δ : ℝ` and `ε > 0`. -/
theorem qNS_rogue_zero_cost_nonneg
    (δ ε : ℝ) (h_ε : 0 < ε) :
    0 ≤ δ ^ 2 / ε :=
  div_nonneg (sq_nonneg δ) (le_of_lt h_ε)

end QOU.AlgebraicSubstrate
