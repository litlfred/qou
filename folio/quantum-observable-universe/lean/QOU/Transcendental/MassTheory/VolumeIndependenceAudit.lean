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

/-- `SingleVolumeIrrational` is false: its first field asks that a decimal literal be
irrational. -/
theorem not_singleVolumeIrrational : ¬ SingleVolumeIrrational := fun h =>
  h.vol_4_1_irrational ⟨_, vol_4_1_eq_ratCast.symm⟩

/-- `HyperbolicVolumeIndependence` is false, since it implies `SingleVolumeIrrational`. -/
theorem not_hyperbolicVolumeIndependence : ¬ HyperbolicVolumeIndependence := fun h =>
  not_singleVolumeIrrational (@implies_single_irrational h)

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

end QOU.Archimedean
