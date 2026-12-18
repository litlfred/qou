import QOU.Transcendental.Zeta.ZeroSymmetry.NontrivialZeroOneSub
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.NumberTheory.LSeries.Nonvanishing

/-!
# `ZeroSymmetry`, step 5 of 5: `riemannHypothesis_iff_re_le_half`

Split from `QOU.Transcendental.Zeta.ZeroSymmetry` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ZeroSymmetry.lean`, which holds step 1.

Archimedean step: T1 riemannHypothesis_iff_re_le_half
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta
open Complex Real

/-- Mathlib's `RiemannHypothesis` restricted to what this module proves: the
two statements differ exactly by `Re s ≤ 1/2` versus `Re s = 1/2`. Given the
pairing, RH is equivalent to `Re s ≤ 1/2` for every non-trivial zero. -/
theorem riemannHypothesis_iff_re_le_half :
    RiemannHypothesis ↔ ∀ s : ℂ, IsNontrivialZero s → s.re ≤ 1 / 2 := by
  constructor
  · intro hRH s hs
    have hs1 : s ≠ 1 := by
      intro e; have := re_lt_one_of_zero hs.1; rw [e] at this; simp at this
    exact le_of_eq (hRH s hs.1 hs.2 hs1)
  · intro hle s hz hnt _
    have hs : IsNontrivialZero s := ⟨hz, hnt⟩
    have a := hle s hs
    have b := hle (1 - s) (nontrivialZero_one_sub hs)
    simp at b
    linarith

end QOU.Transcendental.Zeta
