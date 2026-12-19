import QOU.Transcendental.MassTheory.MobiusMutualChannel.FourPiAbsLkLeEnergy
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 15 of 25: `lk_bound_iff_nonneg_of_lk_zero`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lk_bound_iff_nonneg_of_lk_zero
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace MobiusMutualChannel
variable {M : Type*}

/-- **At `lk = 0` the link bound IS non-negativity.**

    Stated as an `iff` so that "the bound adds nothing" is proved rather than
    asserted: its conclusion is *equivalent* to `0 ≤ E_mutual`, which §3's
    `LinkEmbedding.innerPairEnergy_nonneg` already supplies with no hypotheses.

    Every pairwise linking number of the Borromean link vanishes, so this is the
    case `qou-o6ml` route (2) actually faces. -/
theorem lk_bound_iff_nonneg_of_lk_zero {Ω : Type*}
    (I : (Ω → ℝ) → ℝ) (energy : Ω → ℝ) {lk : ℝ} (hlk : lk = 0) :
    (4 * Real.pi * |lk| ≤ I energy) ↔ 0 ≤ I energy := by
  subst hlk
  simp

/-- A two-component link whose components sit at **constant** separation
    `1 + |R|`. The `1 +` keeps it positive for every real `R`, so the family is
    indexed by all of `ℝ` with no side condition to carry. -/
noncomputable def separatedLink (m : M) (R : ℝ) : LinkEmbedding M 2 where
  component := fun _ => pointKnot m
  sep := fun i _ j _ => if i = j then 0 else 1 + |R|
  sep_symm := by
    intro i s j t
    by_cases h : i = j
    · subst h; simp
    · rw [if_neg h, if_neg (Ne.symm h)]
  sep_nonneg := by
    intro i s j t
    by_cases h : i = j
    · simp [h]
    · rw [if_neg h]; positivity
  disjoint := by
    intro i j hij s t
    rw [if_neg hij]; positivity
  sep_self := by intro i s t; simp [pointKnot]

end MobiusMutualChannel

end QOU
