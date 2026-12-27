import QOU.Transcendental.MassTheory.VolumeTriple.VolFiveTwoBlochEq
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Tactic.LinearCombination

/-!
# The `5₂` volume is `3 D(z)` for a root `z` in the upper half plane

`VolumeTripleAlgebraicallyIndependent` speaks about every root of `z³ − z² + 1` with positive
imaginary part. This module shows that there is one, so the statement is not empty, and that the
volume is `3 D(z)` there.

A real root `x` is smaller than `−1/3`, because the cubic is positive from there on. The other two
roots solve `w² + (x − 1) w + x (x − 1) = 0`. A real solution would give
`(2w + x − 1)² = (x − 1)(−1 − 3x) < 0`, so `w` is not real, and `w` or its conjugate is in the
upper half plane.

Archimedean step: T3 exists_volFiveTwoBloch_eq
-/

namespace QOU.Transcendental.VolumeTriple

open QOU.Core.FiveTwoSaddleCubic BlochWignerLobachevsky

/-- **The cubic `z³ − z² + 1` has a root `z` in the upper half plane, and
`volFiveTwoBloch = 3 D(z)`.** -/
theorem exists_volFiveTwoBloch_eq : ∃ z : ℂ, fiveTwoShapeCubic z = 0 ∧ 0 < z.im ∧
    Volumes.volFiveTwoBloch = 3 * BlochWigner_lob z := by
  have key {w : ℂ} (hw : fiveTwoShapeCubic w = 0) (h : w.im ≠ 0) :
      ∃ z : ℂ, fiveTwoShapeCubic z = 0 ∧ 0 < z.im ∧
        Volumes.volFiveTwoBloch = 3 * BlochWigner_lob z := by
    rcases lt_or_gt_of_ne h with h | h
    · have hc : fiveTwoShapeCubic (starRingEnd ℂ w) = 0 := by
        have := congrArg (starRingEnd ℂ) hw
        simpa [fiveTwoShapeCubic] using this
      have hi : 0 < (starRingEnd ℂ w).im := by simpa using h
      exact ⟨_, hc, hi, volFiveTwoBloch_eq hc hi⟩
    · exact ⟨w, hw, h, volFiveTwoBloch_eq hw h⟩
  have hd : (Polynomial.X ^ 3 - Polynomial.X ^ 2 + 1 : Polynomial ℂ).degree = 3 := by
    compute_degree!
  obtain ⟨z, hz⟩ := Complex.exists_root (f := Polynomial.X ^ 3 - Polynomial.X ^ 2 + 1)
    (by rw [hd]; norm_num)
  have hz : fiveTwoShapeCubic z = 0 := by simpa [Polynomial.IsRoot, fiveTwoShapeCubic] using hz
  by_cases h : z.im = 0
  swap
  · exact key hz h
  obtain ⟨x, rfl⟩ : ∃ x : ℝ, (x : ℂ) = z := ⟨z.re, Complex.ext rfl (by simp [h])⟩
  have hx : x ^ 3 - x ^ 2 + 1 = 0 := by
    unfold fiveTwoShapeCubic at hz; exact_mod_cast hz
  have hx3 : x < -1 / 3 := by
    by_contra hc
    push_neg at hc
    nlinarith [sq_nonneg (x - 1), sq_nonneg x, mul_nonneg (sub_nonneg.mpr hc) (sq_nonneg (x - 1))]
  have hq : (Polynomial.X ^ 2 + Polynomial.C ((x : ℂ) - 1) * Polynomial.X
      + Polynomial.C ((x : ℂ) * (x - 1)) : Polynomial ℂ).degree = 2 := by
    compute_degree!
  obtain ⟨w, hw⟩ := Complex.exists_root (f := Polynomial.X ^ 2
    + Polynomial.C ((x : ℂ) - 1) * Polynomial.X + Polynomial.C ((x : ℂ) * (x - 1)))
    (by rw [hq]; norm_num)
  have hw : w ^ 2 + (x - 1) * w + x * (x - 1) = 0 := by
    simpa [Polynomial.IsRoot] using hw
  refine key (w := w) ?_ fun hi => ?_
  · unfold fiveTwoShapeCubic at hz ⊢
    linear_combination (w - x) * hw + hz
  · obtain ⟨r, rfl⟩ : ∃ r : ℝ, (r : ℂ) = w := ⟨w.re, Complex.ext rfl (by simp [hi])⟩
    have hr : r ^ 2 + (x - 1) * r + x * (x - 1) = 0 := by exact_mod_cast hw
    nlinarith [sq_nonneg (2 * r + x - 1)]

end QOU.Transcendental.VolumeTriple
