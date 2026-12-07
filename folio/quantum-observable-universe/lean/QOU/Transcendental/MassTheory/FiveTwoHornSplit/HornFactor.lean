import QOU.Transcendental.MassTheory.FiveTwoHornSplit.ZetaNEq

/-!
# `FiveTwoHornSplit`, step 5 of 20: `hornFactor`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T1 hornFactor
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

/-- The per-factor identity of `Core/FiveTwoHornGeneric` for `w = e^{iπ/(2N)}` and
`s j = 2 sin(jπ/N)`: `1 − (w⁴)^j = −i · 2 sin(jπ/N) · w^{2j}`. This is the module's one
analytic input to the Ohtsuki phase algebra. -/
theorem hornFactor (N j : ℕ) :
    1 - (hornUnit N ^ 4) ^ j
      = -Complex.I * ((2 * Real.sin ((j : ℝ) * π / N) : ℝ) : ℂ) * hornUnit N ^ (2 * j) := by
  have one_sub_exp_two_mul_I : ∀ φ : ℝ, 1 - Complex.exp (((2 * φ : ℝ) : ℂ) * Complex.I)
      = -Complex.I * ((2 * Real.sin φ : ℝ) : ℂ) * Complex.exp ((φ : ℂ) * Complex.I) := by
    intro φ
    set E := Complex.exp ((φ : ℂ) * Complex.I) with hE
    set a := Complex.exp (-(φ : ℂ) * Complex.I) with ha
    have e1 : Complex.exp (((2 * φ : ℝ) : ℂ) * Complex.I) = E ^ 2 := by
      rw [hE, ← Complex.exp_nat_mul]; push_cast; ring_nf
    have e2 : a * E = 1 := by
      rw [ha, hE, ← Complex.exp_add]; ring_nf; exact Complex.exp_zero
    have hs : ((2 * Real.sin φ : ℝ) : ℂ) = 2 * ((a - E) * Complex.I / 2) := by
      push_cast; rw [Complex.sin]
    rw [e1, hs]
    linear_combination (-1 : ℂ) * e2 + (a * E - E ^ 2) * Complex.I_sq
  have hz : (hornUnit N ^ 4) ^ j
      = Complex.exp (((2 * ((j : ℝ) * π / N) : ℝ) : ℂ) * Complex.I) := by
    rw [← pow_mul, hornUnit_pow]; congr 1; push_cast; ring
  have hw : hornUnit N ^ (2 * j) = Complex.exp ((((j : ℝ) * π / N : ℝ) : ℂ) * Complex.I) := by
    rw [hornUnit_pow]; congr 1; push_cast; ring
  rw [hz, hw, one_sub_exp_two_mul_I]

end QOU.Knot.FiveTwoHorn
