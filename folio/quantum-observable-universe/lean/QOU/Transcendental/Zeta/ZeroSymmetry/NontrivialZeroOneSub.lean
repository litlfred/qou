import QOU.Transcendental.Zeta.ZeroSymmetry.NontrivialZeroInStrip
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.NumberTheory.LSeries.Nonvanishing

/-!
# `ZeroSymmetry`, step 4 of 5: `nontrivialZero_one_sub`

Split from `QOU.Transcendental.Zeta.ZeroSymmetry` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ZeroSymmetry.lean`, which holds step 1.

Archimedean step: T1 nontrivialZero_one_sub
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta
open Complex Real

/-- **The functional-equation pairing.** If `s` is a non-trivial zero, so is
`1 − s`. Together with the strip, the non-trivial zeros are symmetric about
`Re s = 1/2`. -/
theorem nontrivialZero_one_sub {s : ℂ} (h : IsNontrivialZero s) :
    IsNontrivialZero (1 - s) := by
  obtain ⟨h0, h1⟩ := nontrivialZero_in_strip h
  have hsn : ∀ n : ℕ, s ≠ -n := by
    intro n hn
    have : s.re = -(n : ℝ) := by rw [hn]; simp
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    linarith
  have hs1 : s ≠ 1 := by intro e; rw [e] at h1; simp at h1
  refine ⟨?_, ?_⟩
  · rw [riemannZeta_one_sub hsn hs1, h.1, mul_zero]
  · rintro ⟨n, hn⟩
    have e : 1 - s.re = -2 * ((n : ℝ) + 1) := by
      have := congrArg Complex.re hn; simpa using this
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    linarith

end QOU.Transcendental.Zeta
