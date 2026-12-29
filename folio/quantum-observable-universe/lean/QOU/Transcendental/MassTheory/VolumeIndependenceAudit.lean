import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.RingTheory.AlgebraicIndependent.Defs

/-!
# Audit of the hyperbolic-volume independence classes (conjecture audit M1, 2026-11-28)

`conj:hyperbolic-volume-transcendence` asks that `Vol(4₁)`, `Vol(5₂)`, `Vol(𝓑₃)` be
algebraically independent over `ℚ`. Its Lean carrier
`QOU.Archimedean.HyperbolicVolumeIndependence` states this for the constants `vol_4_1`,
`vol_5_2`, `vol_B3` of `HyperbolicVolumeTranscendence.lean`. Two of those constants are
**decimal literals** (`vol_4_1 = 2.029883212819307250042405`, `vol_5_2 = 2.82812208833078`),
hence rational numbers, so the class as written is **false**, and so are
`SingleVolumeIrrational` and `BorelZagierQOU` of the same file. This file proves that, and
states the intended conjecture with the volumes written symbolically.

## What is proved (no `sorry`, no axiom)

* `vol_4_1_eq_ratCast`, `vol_5_2_eq_ratCast`: the two literals are rationals.
* `not_singleVolumeIrrational`, `not_hyperbolicVolumeIndependence`, `not_borelZagierQOU`.

## What is stated (a `def … : Prop`, no instance)

`VolumeTripleAlgebraicallyIndependent`: for every root `z` of `z³ − z² + 1` in the upper half
plane, the three reals `2·Cl₂(π/3)`, `3·D(z)` and `8·G` are algebraically independent over `ℚ`.
Here `Cl₂` is the Clausen series, `D` is the Bloch–Wigner function in Lobachevsky form
(`BlochWigner_lob`), and `G` is Catalan's constant as a series (`catalan_G`). By classical
hyperbolic geometry (Thurston; Adams 1985) these three numbers are `Vol(4₁)`, `Vol(5₂)` and
`Vol(𝓑₃)`; that identification is not in Lean and is not used here.

Its consequences (each volume is transcendental and irrational, and the three are linearly
independent) are in `QOU/Transcendental/MassTheory/VolumeTriple/`.

Archimedean step: T3 `vol_4_1_eq_ratCast`. The remaining 3 statement(s) of this file are one per module in the `VolumeIndependenceAudit/` chain; import `QOU.Transcendental.MassTheory.VolumeIndependenceAudit.NotBorelZagierQOU` for all of them.

-/

open QOU.KnotTheory QOU.KnotRegistry

namespace QOU.Archimedean
open _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint
open _root_.BlochWignerLobachevsky

/-- The figure-eight literal is a rational number. -/
theorem vol_4_1_eq_ratCast :
    vol_4_1 = ((2029883212819307250042405 / 10 ^ 24 : ℚ) : ℝ) := by
  unfold vol_4_1 figureEightEntry vol_figure_eight
  push_cast
  norm_num

/-- The three-twist literal is a rational number. -/
theorem vol_5_2_eq_ratCast :
    vol_5_2 = ((282812208833078 / 10 ^ 14 : ℚ) : ℝ) := by
  unfold vol_5_2
  push_cast
  norm_num


end QOU.Archimedean
