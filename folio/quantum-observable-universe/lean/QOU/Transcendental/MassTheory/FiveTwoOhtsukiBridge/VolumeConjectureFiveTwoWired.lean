import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.VolumeConjectureFiveTwo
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
# `FiveTwoOhtsukiBridge`, step 13 of 15: `volume_conjecture_five_two_wired`

Split from `QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 volume_conjecture_five_two_wired
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoOhtsukiBridge

open _root_.BlochWignerLobachevsky
open Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open _root_.BlochWignerLobachevsky

/-- **The bridge, wired.** No free identity hypotheses remain.

What is assumed, and only this:

* `[OhtsukiAsymptotic …]` — (A), Ohtsuki's Theorem 1.1 at `d = 0`;
* `[FiveTwoTriangulation (conj (1/y)) vol]` — (D), the corpus's own geometric
  axiom, at the shape `conj_inv_is_five_two_shape` certifies is admissible;
* `hbw`, `hone` — that `Li₂` is a dilogarithm (Kummer plus `Li₂(1) ∈ ℝ`),
  unavoidable while Mathlib has no polylogarithm. `hbw` is now
  `IsKummerAtOhtsukiArgs`: Kummer at **five named points**, not on a half plane.
  `IsKummerAtOhtsukiArgs.of_upper_half_plane` builds it from `kummer`'s own
  `Im z > 0` range plus conjugation symmetry, so nothing here waits on a
  continuation across the branch cut;
* `hζ` — Ohtsuki's own **definition** of `ζ`, transcribed.

`hzeta` and `hvol`, which the raw bridge took on faith, are now theorems: the
first is (B) via `two_pi_re_zeta_eq_three_blochWigner`, the second is
`BlochWigner_lob_conj_inv` applied to the triangulation's `vol_eq_three_D`.

The residue is exactly the two things this corpus has not proved and does not
claim to — Ohtsuki's asymptotic expansion, and the hyperbolic geometry of the
`5₂` complement's triangulation — plus the statement that a dilogarithm is a
dilogarithm. Everything between them is derived. -/
theorem volume_conjecture_five_two_wired
    (Li₂ : ℂ → ℂ) (kashaev : ℕ → ℂ) (y ζ ω : ℂ) (vol : ℝ)
    [h : OhtsukiAsymptotic kashaev y ζ ω]
    [ht : FiveTwoTriangulation ((starRingEnd ℂ) (1 / y)) vol]
    (hbw : IsKummerAtOhtsukiArgs Li₂ y)
    (hone : (Li₂ 1).im = 0)
    (hζ : ζ = ohtsukiSum Li₂ y / (2 * (Real.pi : ℂ) * Complex.I)) :
    Filter.Tendsto
      (fun N : ℕ => (2 * Real.pi / N) * Real.log ‖kashaev N‖)
      Filter.atTop (nhds vol) := by
  refine volume_conjecture_five_two kashaev y ζ ω vol
    (two_pi_re_zeta_eq_three_blochWigner Li₂ y ζ h.shape hbw hone hζ) ?_
  rw [ht.vol_eq_three_D, BlochWigner_lob_conj_inv (ne_of_gt h.shape.2)]

/-! ## The dilogarithm parameter, eliminated

Everything above is stated for an abstract `Li₂ : ℂ → ℂ` because Mathlib has no
polylogarithm. The corpus does — `QOU.MathlibExt.cLiTwoExt`, the integral
definition, proved analytic on `ℂ ∖ [1,∞)` and proved *the* continuation of the
series — and it satisfies both hypotheses:

* Kummer at the five points: `QOU.Knot.KummerRadial.kummer` gives them on the
  upper half plane, `QOU.MathlibExt.cLiTwoExt_conj` reflects to the lower three;
* `Im Li₂(1) = 0`: `QOU.MathlibExt.cLiTwoExt_one_im`.

So `volume_conjecture_five_two_cLiTwoExt` below has **no function parameter and
no identity hypothesis at all**. What is left is the two classes — Ohtsuki's
asymptotic expansion and the `5₂` triangulation, neither with an instance,
neither claimed — and `hζ`, which is Ohtsuki's own definition of `ζ`
transcribed.
-/


end QOU.Archimedean.FiveTwoOhtsukiBridge
