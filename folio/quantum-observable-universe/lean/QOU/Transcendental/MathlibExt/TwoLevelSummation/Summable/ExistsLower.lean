import QOU.Transcendental.MathlibExt.TwoLevelSummation.Summable.SquareSummableRay

/-!
# The square of the `q`-Euler series is summable at two levels: `exists_lower`

A step of `Summable`.

Archimedean step: T2 exists_lower
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology MeasureTheory LaplaceKernel
open MathlibExt.QBorel (theta)
open QOU.Core.QPochhammerThetaTerm (tri)

theorem exists_lower {P c : ℂ} (hP : 1 < ‖P‖) (hc : c ≠ 0) (h : ∀ k : ℤ, c * P ^ k ≠ 1) :
    ∃ δ > 0, ∀ k : ℤ, δ ≤ ‖1 - c * P ^ k‖ := by
  have hc' := norm_pos_iff.2 hc
  obtain ⟨N, hN⟩ := pow_unbounded_of_one_lt (2 / ‖c‖ + 2 * ‖c‖) hP
  have hne : (Finset.Icc (-(N : ℤ)) N).Nonempty := ⟨0, by simp⟩
  obtain ⟨k₀, -, hk₀⟩ := Finset.exists_min_image _ (fun k : ℤ => ‖1 - c * P ^ k‖) hne
  have hpos : 0 < ‖1 - c * P ^ k₀‖ := norm_pos_iff.2 (sub_ne_zero.2 (h k₀).symm)
  refine ⟨min (1 / 2) ‖1 - c * P ^ k₀‖, by positivity, fun k => ?_⟩
  by_cases hk : k ∈ Finset.Icc (-(N : ℤ)) N
  · exact (min_le_right _ _).trans (hk₀ k hk)
  refine (min_le_left _ _).trans ?_
  rw [Finset.mem_Icc, not_and_or, not_le, not_le] at hk
  have e : ‖c * P ^ k‖ = ‖c‖ * ‖P‖ ^ k := by rw [norm_mul, norm_zpow]
  have hP0 : (0 : ℝ) < ‖P‖ := by linarith
  have h2 : 0 < 2 / ‖c‖ := by positivity
  rcases hk with hk | hk
  · have h1 : ‖P‖ ^ k ≤ (‖P‖ ^ N)⁻¹ := by
      rw [← zpow_natCast, ← zpow_neg]; exact zpow_le_zpow_right₀ hP.le hk.le
    have h3 : ‖c‖ * ‖P‖ ^ k ≤ 1 / 2 := by
      refine (mul_le_mul_of_nonneg_left h1 hc'.le).trans ?_
      rw [← div_eq_mul_inv, div_le_iff₀ (by positivity)]; linarith
    have := norm_sub_norm_le 1 (c * P ^ k)
    rw [e, norm_one] at this; linarith
  · have h1 : ‖P‖ ^ N ≤ ‖P‖ ^ k := by
      rw [← zpow_natCast]; exact zpow_le_zpow_right₀ hP.le hk.le
    have h3 : 2 ≤ ‖c‖ * ‖P‖ ^ k := by
      have : 2 / ‖c‖ ≤ ‖P‖ ^ k := by linarith
      rwa [div_le_iff₀' hc'] at this
    have := norm_sub_norm_le (c * P ^ k) 1
    rw [e, norm_one, norm_sub_rev] at this; linarith

end MathlibExt.TwoLevel
