import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.IsKummerAtOhtsukiArgsOfForall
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
# `FiveTwoOhtsukiBridge`, step 3 of 15: `isKummerAt_of_conj`

Split from `QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isKummerAt_of_conj
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoOhtsukiBridge

open _root_.BlochWignerLobachevsky
open Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint
open _root_.BlochWignerLobachevsky

/-- **Kummer transports across the real axis by conjugation.**

Every ingredient of the identity is odd under `z ↦ z̄` in the same way:
`D(z̄) = −D(z)` (`BlochWigner_lob_conj`), `Im Li₂(z̄) = −Im Li₂(z)` (the
hypothesis), `arg(1 − z̄) = −arg(1 − z)` (`arg_conj_of_im_ne_zero`, and
`1 − z` is off the axis exactly when `z` is), and `‖z̄‖ = ‖z‖`. So the identity
at `z̄` is `(−1)×` the identity at `z`, and `linear_combination -h` is the
whole proof.

The hypothesis is one equation at one point, not a functional equation: this is
Schwarz reflection reduced to what the bridge actually needs. -/
theorem isKummerAt_of_conj {Li₂ : ℂ → ℂ} {z : ℂ} (hz : z.im ≠ 0)
    (hconj : Li₂ ((starRingEnd ℂ) z) = (starRingEnd ℂ) (Li₂ z))
    (h : IsKummerAt Li₂ ((starRingEnd ℂ) z)) :
    IsKummerAt Li₂ z := by
  have h1z : ((1 : ℂ) - z).im ≠ 0 := by simpa using hz
  have hc1 : (1 : ℂ) - (starRingEnd ℂ) z = (starRingEnd ℂ) (1 - z) := by simp
  have hnorm : ‖(starRingEnd ℂ) z‖ = ‖z‖ := by simp
  unfold IsKummerAt at h ⊢
  rw [BlochWigner_lob_conj hz, hconj, hc1, arg_conj_of_im_ne_zero h1z, hnorm,
    Complex.conj_im] at h
  linear_combination -h


end QOU.Archimedean.FiveTwoOhtsukiBridge
