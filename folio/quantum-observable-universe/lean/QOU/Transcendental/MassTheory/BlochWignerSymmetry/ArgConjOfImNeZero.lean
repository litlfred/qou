import QOU.Transcendental.MassTheory.BlochWignerSymmetry
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import QOU.Core.IdealTetrahedronShapeCycle

/-!
# `BlochWignerSymmetry`, step 2 of 4: `arg_conj_of_im_ne_zero`

Split from `QOU.Transcendental.MassTheory.BlochWignerSymmetry` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 arg_conj_of_im_ne_zero
-/


namespace QOU.Archimedean

open _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky
open Complex


/-! ## And the third: conjugation

`z ↦ z̄` is the *other* orientation reversal. Unlike inversion it does not
permute the three angles at all — it negates each one where it stands — so the
proof is one line shorter and the sign is the same. Both are needed: the `5₂`
bridge reaches the corpus's triangulation shape `y₊` from Ohtsuki's `y₀` by
composing them, `y₊ = conj (1/y₀)`. -/

/-- `arg z̄ = −arg z` off the real axis, discharging the same branch-cut `if`. -/
theorem arg_conj_of_im_ne_zero {z : ℂ} (hz : z.im ≠ 0) :
    ((starRingEnd ℂ) z).arg = -z.arg := by
  rw [Complex.arg_conj, if_neg (arg_ne_pi_of_im_ne_zero hz)]


end QOU.Archimedean
