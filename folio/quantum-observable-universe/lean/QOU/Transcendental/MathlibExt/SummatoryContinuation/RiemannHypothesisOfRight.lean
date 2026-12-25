import Mathlib.NumberTheory.LSeries.RiemannZeta

/-!
# The right half of the critical strip suffices

By the functional equation, a zero with `Re s < 1/2` that is not trivial gives one with
`Re s > 1/2`.

Step of `QOU.Transcendental.MathlibExt.SummatoryContinuation`; bean qou-pddf.

Archimedean step: T2 riemannHypothesis_of_right
-/

set_option autoImplicit false

namespace SummatoryContinuation

open Complex

/-- `ζ` without zeros right of the critical line gives the Riemann hypothesis. -/
theorem riemannHypothesis_of_right
    (h : ∀ s : ℂ, 1 / 2 < s.re → s ≠ 1 → riemannZeta s ≠ 0) : RiemannHypothesis := by
  intro s hs htriv h1
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have h0 : s ≠ 0 := fun h => by simp [h, riemannZeta_zero] at hs
    have hre : 1 / 2 < (1 - s).re := by simp only [sub_re, one_re]; linarith
    have hfe := riemannZeta_one_sub (s := 1 - s) (fun n hn => by
      rw [hn] at hre; simp only [neg_re, natCast_re] at hre
      have := n.cast_nonneg (α := ℝ); linarith) (by simpa using h0)
    rw [sub_sub_cancel, hs] at hfe
    have hz := h (1 - s) hre (by simpa using h0)
    have hG : Complex.Gamma (1 - s) ≠ 0 := Complex.Gamma_ne_zero_of_re_pos (by linarith)
    have hp : (2 * (Real.pi : ℂ)) ^ (-(1 - s)) ≠ 0 := by
      rw [Ne, cpow_eq_zero_iff]; simp [Real.pi_ne_zero]
    have hc : Complex.cos ((Real.pi : ℂ) * (1 - s) / 2) = 0 := by
      simpa [hz, hG, hp] using hfe.symm
    obtain ⟨k, hk⟩ := Complex.cos_eq_zero_iff.1 hc
    have hpi : (Real.pi : ℂ) ≠ 0 := by simp [Real.pi_ne_zero]
    have hsk : s = -2 * (k : ℂ) := by
      field_simp at hk
      linear_combination -hk
    have hk0 : 0 < k := by
      have hre2 : s.re = -2 * (k : ℝ) := by rw [hsk]; simp
      have : (-1 : ℝ) < k := by linarith
      have : -1 < k := by exact_mod_cast this
      rcases (by omega : k = 0 ∨ 0 < k) with rfl | h
      · exact absurd hsk (by simpa using h0)
      · exact h
    refine htriv ⟨(k - 1).toNat, ?_⟩
    have : (((k - 1).toNat : ℤ) : ℂ) = ((k - 1 : ℤ) : ℂ) := by rw [Int.toNat_of_nonneg (by omega)]
    rw [hsk]
    push_cast at this
    rw [this]; ring
  · exact h s hgt h1 hs

end SummatoryContinuation
