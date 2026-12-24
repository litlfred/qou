import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.IsKummerAtOhtsukiArgsOfUpperHalfPlane
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import QOU.Transcendental.MassTheory.BlochWignerSymmetry
import QOU.Transcendental.MassTheory.BlochWignerSymmetry.BlochWignerLobConjInv
import QOU.Transcendental.MathlibExt.ExponentialGrowthRate
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerRadial.Kummer
import QOU.Core.FiveTwoFormalGaussian
import QOU.MassTheory.FiveTwoOhtsukiAlgebra

/-!
# `FiveTwoOhtsukiBridge`, step 6 of 15: `ohtsuki_sum_im_eq_three_blochWigner`

Split from `QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ohtsuki_sum_im_eq_three_blochWigner
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoOhtsukiBridge

open _root_.BlochWignerLobachevsky
open Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open _root_.BlochWignerLobachevsky

/-- **(B) — PROVED.**

`Im` of Ohtsuki's five-term dilogarithm sum is `3·D(y₀)`, with no geometry and
no asymptotics.

## What the hypotheses are, and why they are not the theorem in disguise

Mathlib has no polylogarithm, so `Li₂` is a parameter. It is constrained by
exactly two facts, both of which the corpus proves for its **own** dilogarithm
`QOU.MathlibExt.cLiTwoExt`:

* `hbw` is **Kummer's identity**, `D(z) = Im Li₂(z) + arg(1−z)·log‖z‖` — the
  statement that the Λ-built `BlochWigner_lob` and the `Li₂`-built Bloch–Wigner
  function are the same function — asserted at the **five points** this proof
  applies it to and nowhere else (`IsKummerAtOhtsukiArgs`, above).
  `QOU.Knot.KummerRadial.kummer` proves it sorry-free for `Im z > 0`, which
  covers two of the five; the other three are `1/y₀`, `1/x₀` and `1/(x₀y₀)`, in
  the *lower* half plane, and `IsKummerAtOhtsukiArgs.of_upper_half_plane`
  reaches them from the upper ones given only that `Li₂` commutes with
  conjugation off the real axis. So no continuation across the cut is needed.
* `hone` is `Im Li₂(1) = 0`, i.e. `Li₂(1) = π²/6` is real. It is stated
  separately because `hbw` is deliberately *not* assumed at `z = 1`, where
  `arg(1 − z) = arg 0` and the identity holds only through Lean's `arg 0 = 0`
  convention.

Neither hypothesis mentions `5₂`, the cubic, or a volume.

## ⚠ The hypothesis this replaces was FALSE

Until this proof was written the statement also carried

```
hinv : ∀ z ≠ 0, Im Li₂(z) + Im Li₂(1/z) = −2·arg(1−z)·log‖z‖
```

advertised as "the inversion formula". **It is not the inversion formula and it
is not true.** Euler's inversion `Li₂(z) + Li₂(1/z) = −π²/6 − ½log(−z)²` has
imaginary part `−log‖z‖·arg(−z)`, and `arg(−z) ≠ 2·arg(1−z)`. Measured against
`mpmath` at 40 digits, the discharged form is off by `−2.97e-1` at `y₀`,
`−9.17e-2` at `x₀` and `−7.25e-3` at `x₀y₀` — not a branch ambiguity, a wrong
identity. Worse, it is inconsistent with `hbw`, which already determines
`Im Li₂` completely; so the old statement was a `sorry` guarding a hypothesis
set no dilogarithm satisfies. It is gone, and nothing replaced it: the correct
inversion is *derivable* here from `hbw` plus `D(1/z) = −D(z)`, so the theorem
now needs one identity where it claimed to need two.

**The check that failure teaches: are the surviving hypotheses satisfiable?**
A theorem whose hypotheses no object satisfies is vacuous, and that is exactly
what the old one was. `hbw` and `hone` are independent — `hbw` is asserted only
at the five non-unit arguments, `hone` only at `z = 1` — and the
principal-branch `Li₂` satisfies both: `Im Li₂(1) = Im(π²/6) = 0`, and `hbw` was
checked at 40 digits at fourteen random points in **both** half planes (worst
deviation `7.8e-41`) as well as at all five arguments this proof actually uses.
Any new hypothesis added here should get the same treatment before it is
trusted — as the conjugation hypothesis of `of_upper_half_plane` was, where the
check caught that the *unrestricted* form is unsatisfiable.

## The proof, in one line per term

Apply `hbw` at each of the five non-unit arguments, then use
`BlochWigner_lob_inv` (`D(1/z) = −D(z)`) and `blochWigner_xOf_eq`
(`D(x₀) = D(y₀)`). The `D` terms give

```
D(−w) − D(−w) + D(y) + D(y) + D(x₀) = 3·D(y)
```

— note `D(x₀y₀)` cancels against itself between the first two terms, so the
`D(x₀y₀) = D(y₀)/2` that an earlier version of this docstring listed as
required is **not needed**. (It is true — measured to 50 digits — but it is not
on the path.)

The correction terms are all of the form `(integer · arg w) · (integer · log‖w‖)`
because of the `w`-power identities above, and the integers cancel:

```
arg:   1 − 1/(x₀y₀) contributes +1 ,  1 − y contributes −3 ,
       1 − 1/y = x₀ contributes +6 ,  1 − 1/x₀     contributes −2      →  0
```

The `arg(2 − y₀)` terms — the only ones that are *not* multiples of `arg w` —
cancel in pairs between `Li₂(x₀y₀)` and `Li₂(1/(x₀y₀))` before any of that.

## Errors the typechecker caught, recorded for the next reader

* `Complex.arg_mul` needs `arg a + arg b ∈ Ioc (−π) π`, and for `(2−y)/(1−y)`
  the sum is `arg(2−y) + (−arg w)`, in `(−π/2, π)` — it is *not* symmetric about
  `0`, so the two bounds have genuinely different proofs.
* `arg((1−y)²) = 2·arg(1−y)` is only true because `2·arg w ∈ (−π, 0)`; the naive
  `arg_pow` is a `Real.Angle` statement and does not give it. -/
theorem ohtsuki_sum_im_eq_three_blochWigner
    (Li₂ : ℂ → ℂ) (y : ℂ) (hy : IsOhtsukiShape y)
    (hbw : IsKummerAtOhtsukiArgs Li₂ y)
    (hone : (Li₂ 1).im = 0) :
    (ohtsukiSum Li₂ y).im = 3 * BlochWigner_lob y := by
  obtain ⟨hcubic, hyim⟩ := hy
  have hyim' : y.im ≠ 0 := ne_of_gt hyim
  have hy0 : y ≠ 0 := cubic_ne_zero hcubic
  have hy1 : y ≠ 1 := cubic_ne_one hcubic
  have hw0 : (1 : ℂ) - y ≠ 0 := sub_ne_zero.mpr (Ne.symm hy1)
  have hwim : ((1 : ℂ) - y).im < 0 := by simpa using hyim
  have hwre : 0 < ((1 : ℂ) - y).re := one_sub_re_pos hyim' hcubic
  have hwim' : ((1 : ℂ) - y).im ≠ 0 := ne_of_lt hwim
  have hpi : (0 : ℝ) < Real.pi := Real.pi_pos
  -- `ψ = arg w` lies in `(−π/2, 0)`: `w` is in the fourth quadrant.
  have hψneg : ((1 : ℂ) - y).arg < 0 := Complex.arg_neg_iff.mpr hwim
  have hψlow : -(Real.pi / 2) < ((1 : ℂ) - y).arg := by
    have habs : |((1 : ℂ) - y).arg| < Real.pi / 2 :=
      Complex.abs_arg_lt_pi_div_two_iff.mpr (Or.inl hwre)
    linarith [(abs_lt.mp habs).1]
  ---------------------------------------------------------------- algebra
  have hxy : xOf y * y = -(1 - y) := by rw [xOf_mul_self y hy0]; ring
  have hxe : xOf y = 1 / (1 - y) ^ 2 := xOf_eq_one_div_sq hy0 hy1 hcubic
  have hycube : y = -(1 - y) ^ 3 := eq_neg_one_sub_cube hcubic
  have hx0 : xOf y ≠ 0 := by rw [hxe]; exact one_div_ne_zero (pow_ne_zero 2 hw0)
  have hxim : (xOf y).im ≠ 0 := by
    have hx : (xOf y).im = -(1 / y).im := by unfold xOf; simp
    rw [hx]
    exact neg_ne_zero.mpr (one_div_im_ne_zero hyim')
  have hxyim : (xOf y * y).im ≠ 0 := by rw [hxy]; simpa using hwim'
  ---------------------------------------------------------------- norms
  have hloginv : ∀ v : ℂ, Real.log ‖1 / v‖ = -Real.log ‖v‖ := by
    intro v; rw [norm_div, norm_one, one_div, Real.log_inv]
  have hnormy : ‖y‖ = ‖(1 : ℂ) - y‖ ^ 3 := by
    have h : ‖y‖ = ‖-((1 : ℂ) - y) ^ 3‖ := by rw [← hycube]
    rw [h, norm_neg, norm_pow]
  have hnormxy : ‖xOf y * y‖ = ‖(1 : ℂ) - y‖ := by rw [hxy, norm_neg]
  have hnormx : ‖xOf y‖ = 1 / ‖(1 : ℂ) - y‖ ^ 2 := by
    rw [hxe, norm_div, norm_one, norm_pow]
  have hlogy : Real.log ‖y‖ = 3 * Real.log ‖(1 : ℂ) - y‖ := by
    rw [hnormy, Real.log_pow]; push_cast; ring
  have hlogx : Real.log ‖xOf y‖ = -(2 * Real.log ‖(1 : ℂ) - y‖) := by
    rw [hnormx, one_div, Real.log_inv, Real.log_pow]; push_cast; ring
  ---------------------------------------------------------------- args
  -- `arg (w²) = 2ψ` — legitimate only because `2ψ ∈ (−π, 0)`.
  have hargsq : (((1 : ℂ) - y) ^ 2).arg = 2 * ((1 : ℂ) - y).arg := by
    rw [sq, Complex.arg_mul hw0 hw0 (Set.mem_Ioc.mpr ⟨by linarith, by linarith⟩)]
    ring
  have hargsqne : (((1 : ℂ) - y) ^ 2).arg ≠ Real.pi := by
    rw [hargsq]; intro hc; linarith
  -- `1 − 1/y = x₀ = 1/w²`, so `arg x₀ = −2ψ`.
  have hargx : (xOf y).arg = -(2 * ((1 : ℂ) - y).arg) := by
    rw [hxe, one_div, Complex.arg_inv, if_neg hargsqne, hargsq]
  have harg1y : ((1 : ℂ) - 1 / y).arg = -(2 * ((1 : ℂ) - y).arg) := hargx
  -- `1 − 1/x₀ = 1/w`, so `arg (1 − 1/x₀) = −ψ`.
  have hargx' : ((1 : ℂ) - 1 / xOf y).arg = -((1 : ℂ) - y).arg := by
    rw [one_sub_one_div_xOf hy0 hy1, arg_one_div_of_im_ne_zero hwim']
  -- `1 − x₀y₀ = 2 − y = 1 + w`; only `Re (1 + w) > 0` is needed.
  have h2y : (1 : ℂ) - xOf y * y = 1 + (1 - y) := by rw [hxy]; ring
  have h2yre : 0 < ((1 : ℂ) + (1 - y)).re := by
    simp only [Complex.add_re, Complex.one_re]; linarith
  have h2y0 : (1 : ℂ) + (1 - y) ≠ 0 := by
    intro hc; rw [hc] at h2yre; simp at h2yre
  have hqabs : |((1 : ℂ) + (1 - y)).arg| < Real.pi / 2 :=
    Complex.abs_arg_lt_pi_div_two_iff.mpr (Or.inl h2yre)
  -- `1 − 1/(x₀y₀) = (2 − y)·(1/(1 − y))`, and its arg is `arg (2 − y) − ψ`.
  have hquot : (1 : ℂ) - 1 / (xOf y * y) = (1 + (1 - y)) * (1 / (1 - y)) := by
    rw [hxy]; field_simp; ring
  have hargquot : ((1 : ℂ) - 1 / (xOf y * y)).arg
      = ((1 : ℂ) + (1 - y)).arg - ((1 : ℂ) - y).arg := by
    have hmem : ((1 : ℂ) + (1 - y)).arg + ((1 : ℂ) / (1 - y)).arg ∈
        Set.Ioc (-Real.pi) Real.pi := by
      rw [arg_one_div_of_im_ne_zero hwim']
      exact Set.mem_Ioc.mpr
        ⟨by linarith [(abs_lt.mp hqabs).1], by linarith [(abs_lt.mp hqabs).2]⟩
    rw [hquot, Complex.arg_mul h2y0 (one_div_ne_zero hw0) hmem,
      arg_one_div_of_im_ne_zero hwim']
    ring
  ---------------------------------------------------------------- the five terms
  -- The five Kummer instances, in `ohtsukiSum`'s own argument order. `unfold`
  -- is needed because `IsKummerAt` is a `def`, so `rw … at` cannot see the
  -- equation through it.
  obtain ⟨e1, e2, e3, e4, e5⟩ := hbw
  unfold IsKummerAt at e1 e2 e3 e4 e5
  have hDx : BlochWigner_lob (xOf y) = BlochWigner_lob y := blochWigner_xOf_eq y hy0 hy1
  rw [h2y, hnormxy] at e1
  rw [BlochWigner_lob_inv hxyim, hargquot, hloginv, hnormxy] at e2
  rw [hlogy] at e3
  rw [BlochWigner_lob_inv hyim', harg1y, hloginv, hlogy] at e4
  rw [BlochWigner_lob_inv hxim, hDx, hargx', hloginv, hlogx] at e5
  ---------------------------------------------------------------- assemble
  simp only [ohtsukiSum, Complex.add_im, Complex.sub_im]
  rw [hone]
  linear_combination -e1 - e2 - e3 + e4 + e5

/-! ### From (B) to `2π·Re ζ = 3·D(y₀)`

(B) is about `Im` of the sum. Ohtsuki's `ζ` is that sum divided by `2π√−1`, and
dividing by `i` is exactly what turns an imaginary part into a real one. So the
hypothesis `hzeta` that the bridge used to take for granted is a one-line
consequence of (B) *plus Ohtsuki's own definition of `ζ`* — which is a
transcription, not an assumption. -/


end QOU.Archimedean.FiveTwoOhtsukiBridge
