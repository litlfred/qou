import QOU.Transcendental.MassTheory.VolumeIndependenceAudit.NotHyperbolicVolumeIndependence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.RingTheory.AlgebraicIndependent.Defs

/-!
# `VolumeIndependenceAudit`, step 4 of 4: `not_borelZagierQOU`

Split from `QOU.Transcendental.MassTheory.VolumeIndependenceAudit` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 not_borelZagierQOU
-/


open QOU.KnotTheory QOU.KnotRegistry

namespace QOU.Archimedean

open _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint
open _root_.BlochWignerLobachevsky


/-- `BorelZagierQOU` is false: with `r₁ = vol_4_1`, `r₂ = vol_5_2` rational,
`r₂ · vol_4_1 − r₁ · vol_5_2 + 0 · vol_B3 = 0` is a non-trivial rational relation. -/
theorem not_borelZagierQOU : ¬ BorelZagierQOU := by
  intro h
  have h₂pos : (282812208833078 / 10 ^ 14 : ℚ) ≠ 0 := by norm_num
  have key := h.linear_independent (282812208833078 / 10 ^ 14)
    (-(2029883212819307250042405 / 10 ^ 24)) 0 (by
      rw [vol_4_1_eq_ratCast, vol_5_2_eq_ratCast]
      push_cast
      ring)
  exact h₂pos key.1

/-- **The intended conjecture, with symbolic volumes.** For every root `z` of the `5₂` shape
cubic `z³ − z² + 1` with `0 < Im z`, the reals `2·Cl₂(π/3)`, `3·D(z)`, `8·G` are algebraically
independent over `ℚ`. No instance is given: this is an open problem (it implies, for example,
that Catalan's constant is irrational, which is unknown). -/
def VolumeTripleAlgebraicallyIndependent : Prop :=
  ∀ z : ℂ, fiveTwoShapeCubic z = 0 → 0 < z.im →
    AlgebraicIndependent ℚ
      ![2 * Cl_2 (Real.pi / 3), 3 * BlochWigner_lob z, 8 * catalan_G]

/-- **Tower-noncollapse → independence — typeclass.**

    Conjectural Nesterenko-type bridge: any Yekutieli lifting
    condition implies algebraic independence of hyperbolic volumes.
    Bound to a specific Yekutieli witness so the conjectural
    content is visible at the call site. -/
class TowerNoncollapseImpliesIndependence
    (_ylc : QOU.Torsion.YekutieliLiftingCondition ℝ) : Prop where
  /-- The independence witness produced by the bridge. -/
  independence : VolumeTripleAlgebraicallyIndependent

end QOU.Archimedean
