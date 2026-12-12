import QOU.Transcendental.Zeta.ZeroSymmetry
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.NumberTheory.LSeries.Nonvanishing

/-!
# `ZeroSymmetry`, step 2 of 5: `re_pos_of_nontrivialZero`

Split from `QOU.Transcendental.Zeta.ZeroSymmetry` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ZeroSymmetry.lean`, which holds step 1.

Archimedean step: T1 re_pos_of_nontrivialZero
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta
open Complex Real

/-- A non-trivial zero has `Re s > 0`. -/
theorem re_pos_of_nontrivialZero {s : ℂ} (h : IsNontrivialZero s) : 0 < s.re := by
  obtain ⟨hz, hnt⟩ := h
  by_contra hc
  push_neg at hc
  -- `t = 1 − s` has `Re t ≥ 1`
  set t : ℂ := 1 - s with ht
  have hre : 1 ≤ t.re := by simp [ht]; linarith
  have hs0 : s ≠ 0 := by
    intro h0; rw [h0, riemannZeta_zero] at hz; norm_num at hz
  have ht1 : t ≠ 1 := by
    intro h1; apply hs0; have : s = 1 - t := by rw [ht]; ring
    rw [this, h1]; ring
  have htn : ∀ n : ℕ, t ≠ -n := by
    intro n hn
    have : t.re = -(n : ℝ) := by rw [hn]; simp
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    linarith
  have hfe := riemannZeta_one_sub htn ht1
  have hst : 1 - t = s := by rw [ht]; ring
  rw [hst, hz] at hfe
  have hG : Gamma t ≠ 0 := Gamma_ne_zero htn
  have hZ : riemannZeta t ≠ 0 := riemannZeta_ne_zero_of_one_le_re hre
  have hP : (2 * (π : ℂ)) ^ (-t) ≠ 0 := by
    have ht0 : -t ≠ 0 := by
      intro h0
      have : t = 0 := by linear_combination -h0
      rw [this] at hre; norm_num at hre
    apply (cpow_ne_zero_iff_of_exponent_ne_zero ht0).mpr
    exact mul_ne_zero two_ne_zero (ofReal_ne_zero.mpr Real.pi_ne_zero)
  have hcos : cos (π * t / 2) = 0 := by
    have := hfe.symm
    simp only [mul_eq_zero, hG, hZ, hP, two_ne_zero, false_or, or_false] at this
    exact this
  obtain ⟨k, hk⟩ := cos_eq_zero_iff.mp hcos
  have hpi : (π : ℂ) ≠ 0 := ofReal_ne_zero.mpr Real.pi_ne_zero
  have htk : t = 2 * k + 1 := by
    have e : (π : ℂ) * t = π * (2 * k + 1) := by linear_combination 2 * hk
    exact mul_left_cancel₀ hpi e
  -- so `s = −2k`, with `k ≥ 1` since `Re t ≥ 1` and `t ≠ 1`
  have hsk : s = -2 * (k : ℂ) := by rw [← hst, htk]; ring
  have hk1 : 1 ≤ k := by
    have hre' : t.re = 2 * k + 1 := by rw [htk]; simp
    have h0 : (0 : ℝ) ≤ k := by linarith
    have hk0 : (0 : ℤ) ≤ k := by exact_mod_cast h0
    rcases (show k = 0 ∨ 1 ≤ k by omega) with h | h
    · exfalso; apply ht1; rw [htk, h]; simp
    · exact h
  apply hnt
  refine ⟨(k - 1).toNat, ?_⟩
  have : ((k - 1).toNat : ℤ) = k - 1 := Int.toNat_of_nonneg (by omega)
  have hc : (((k - 1).toNat : ℕ) : ℂ) = (k : ℂ) - 1 := by
    have := congrArg (fun z : ℤ => (z : ℂ)) this
    push_cast at this ⊢
    exact this
  rw [hc, hsk]; ring

end QOU.Transcendental.Zeta
