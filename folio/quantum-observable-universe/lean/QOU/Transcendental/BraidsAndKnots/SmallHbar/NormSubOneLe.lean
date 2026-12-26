import QOU.Transcendental.BraidsAndKnots.SmallHbar.NormTpowHalfSubOne
import QOU.Transcendental.BraidsAndKnots.KZPentagon

/-!
# `SmallHbar`, step 10 of 12: `norm_Φ_sub_one_le`

Split from `QOU.Transcendental.BraidsAndKnots.SmallHbar` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 norm_Φ_sub_one_le
-/

namespace QOU.KZ.SmallHbar
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.AssociatorKZ
section Associator
open QOU.KZ.KZPentagon
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R] [NormOneClass R]

/-- **Quantitative bound on the KZ associator for small residues.** If `‖A‖, ‖B‖ ≤ a < 1/4`,
then `‖Φ(A, B) − 1‖ ≤ e^{2 a log 2}·(1 + a/(1 − 3a))(1 + a/(1 − 4a)) − 1`
(written as `(1 + δₑ)² (1 + δ)(1 + δ') − 1`). -/
theorem norm_Φ_sub_one_le (A B : R) (hA : NonResonant A) (hB : NonResonant B) {a : ℝ}
    (hAa : ‖A‖ ≤ a) (hBa : ‖B‖ ≤ a) (ha : 4 * a < 1) :
    ‖Φ A B hA hB - 1‖ ≤ (1 + (Real.exp (Real.log 2 * a) - 1)) * (1 + a / (1 - 4 * a)) *
      (1 + a / (1 - 3 * a)) * (1 + (Real.exp (Real.log 2 * a) - 1)) - 1 := by
  have ha0 : 0 ≤ a := (norm_nonneg _).trans hAa
  have h3 : 3 * a < 1 := by linarith
  obtain ⟨-, hΦ⟩ := phiKZ_spec A B (H0 A B hA) (H0 B A hB) (H0_zero _ _ hA) (H0_gauge _ _ hA)
    (H0_zero _ _ hB) (H0_gauge _ _ hB)
  have ht : (1 / 2 : ℝ) ∈ Set.Ioo (0 : ℝ) 1 := ⟨by norm_num, by norm_num⟩
  have hG := hΦ (1 / 2) ht
  set S₀ := series (H0 A B hA) (1 / 2)
  set S₁ := series (H0 B A hB) (1 / 2)
  set TA := NormedSpace.exp (Real.log (1 / 2) • A)
  set TB := NormedSpace.exp (Real.log (1 / 2) • B)
  set TB' := NormedSpace.exp ((-Real.log (1 / 2)) • B)
  have hG' : S₀ * TA = S₁ * TB * Φ A B hA hB := by
    have e : (1 : ℝ) - 1 / 2 = 1 / 2 := by norm_num
    simp only [G₀, G₁, tpow, e] at hG
    exact hG
  have hlog : |Real.log (1 / 2)| = Real.log 2 := by
    rw [one_div, Real.log_inv, abs_neg, abs_of_nonneg (Real.log_nonneg one_le_two)]
  have hlog' : |-Real.log (1 / 2)| = Real.log 2 := by rw [abs_neg, hlog]
  have hTB : TB' * TB = 1 := by
    rw [← NormedSpace.exp_add_of_commute_of_mem_ball (𝕂 := ℝ) ((Commute.refl B).smul_left _ |>.smul_right _)
      (by rw [NormedSpace.expSeries_radius_eq_top]; exact edist_lt_top _ _) (by rw [NormedSpace.expSeries_radius_eq_top]; exact edist_lt_top _ _), neg_smul,
      neg_add_cancel, NormedSpace.exp_zero]
  -- the four bounds
  have b₀ : ‖S₀ - 1‖ ≤ a / (1 - 3 * a) :=
    norm_series_half_sub_one A B _ (H0_zero _ _ hA) (H0_gauge _ _ hA) hAa hBa h3
  have b₁ : ‖S₁ - 1‖ ≤ a / (1 - 3 * a) :=
    norm_series_half_sub_one B A _ (H0_zero _ _ hB) (H0_gauge _ _ hB) hBa hAa h3
  have hδ1 : a / (1 - 3 * a) < 1 := by rw [div_lt_one (by linarith)]; linarith
  obtain ⟨hU₁, b₁'⟩ := norm_inverse_sub_one_le S₁ (b₁.trans_lt hδ1)
  have b₁'' : ‖Ring.inverse S₁ - 1‖ ≤ a / (1 - 4 * a) := by
    refine b₁'.trans ?_
    have hn := norm_nonneg (S₁ - 1)
    have hd3 : 0 < 1 - 3 * a := by linarith
    have hd4 : 0 < 1 - 4 * a := by linarith
    calc ‖S₁ - 1‖ / (1 - ‖S₁ - 1‖) ≤ (a / (1 - 3 * a)) / (1 - a / (1 - 3 * a)) := by
          gcongr
          all_goals linarith
    _ = a / (1 - 4 * a) := by
          rw [show (1 : ℝ) - a / (1 - 3 * a) = (1 - 4 * a) / (1 - 3 * a) by
            rw [eq_div_iff hd3.ne', sub_mul, div_mul_cancel₀ _ hd3.ne']; ring,
            div_div_div_cancel_right₀ hd3.ne']
  have bA := norm_tpow_half_sub_one A hAa _ hlog
  have bB := norm_tpow_half_sub_one B hBa _ hlog'
  -- the factorisation `Φ = (1/2)^{−B} H₁(1/2)^{−1} H₀(1/2) (1/2)^A`
  have hfac : Φ A B hA hB = TB' * Ring.inverse S₁ * S₀ * TA := by
    calc Φ A B hA hB = TB' * (Ring.inverse S₁ * S₁) * TB * Φ A B hA hB := by
          rw [Ring.inverse_mul_cancel _ hU₁, mul_one, hTB, one_mul]
      _ = TB' * Ring.inverse S₁ * (S₀ * TA) := by rw [hG']; noncomm_ring
      _ = _ := by noncomm_ring
  rw [hfac]
  exact (norm_mul_sub_one_le' (norm_mul_sub_one_le' (norm_mul_sub_one_le' bB b₁'') b₀) bA).trans
    (le_of_eq (by ring))
end Associator
end QOU.KZ.SmallHbar
