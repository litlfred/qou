import QOU.Transcendental.Nuclear.C1SeriesConvergence.NormZeroSideTailLe
import QOU.Transcendental.Nuclear.C1SeriesConvergence.NormZeroSideRatioLe
import Mathlib.Tactic
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.C1SeriesCoeffs

/-!
# `C1SeriesConvergence`, step 9 of 9: `summable_zeroSideCoeff`

Split from `QOU.Transcendental.Nuclear.C1SeriesConvergence` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 summable_zeroSideCoeff
-/

namespace QOU.QBeta.C1Series

/-- **The `0`-side power series converges on the open unit disc.**

The radius of convergence of `∑ gₖ zᵏ` is at least `1`. The ratio
`g_{k+2}/g_k = t²p^{2k}/(t²p^{2k} + (q−1)tp^k + (q−1))` tends to `1` like
`1 + O(‖p‖^{-k})`, so the coefficients are bounded, which is all radius `≥ 1`
needs. -/
theorem summable_zeroSideCoeff (p q t : ℂ) (ht : t ≠ 0) (hp : 1 < ‖p‖)
    {z : ℂ} (hz : ‖z‖ < 1) :
    Summable (fun k => zeroSideCoeff p q t k * z ^ k) := by
  have hp0 : p ≠ 0 := by
    intro h; rw [h] at hp; simp at hp; linarith
  set ρ : ℝ := ‖p‖⁻¹ with hρdef
  have hpn : (0:ℝ) < ‖p‖ := lt_trans zero_lt_one hp
  have hρ0 : 0 ≤ ρ := by positivity
  have hρ1 : ρ < 1 := by rw [hρdef, inv_lt_one_iff₀]; right; exact hp
  set C₀ : ℝ := ‖q - 1‖ / ‖t‖ + ‖q - 1‖ / ‖t‖ ^ 2 with hC₀
  have hC₀0 : 0 ≤ C₀ := by
    have : (0:ℝ) < ‖t‖ := norm_pos_iff.mpr ht
    positivity
  -- a threshold beyond which the tail is at most 1/2
  have htend : Filter.Tendsto (fun k : ℕ => C₀ * ρ ^ k) Filter.atTop (nhds 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hρ0 hρ1).const_mul C₀
  have hev : ∀ᶠ k in Filter.atTop, C₀ * ρ ^ k < 1 / 2 :=
    htend.eventually (gt_mem_nhds (by norm_num))
  obtain ⟨K, hK⟩ := Filter.eventually_atTop.mp hev
  -- the ratio hypothesis of the general boundedness lemma
  have hstep : ∀ k, K ≤ k →
      ‖zeroSideCoeff p q t (k + 2)‖ ≤ (1 + (2 * C₀) * ρ ^ k) * ‖zeroSideCoeff p q t k‖ := by
    intro k hk
    have htail2 : ‖zeroSideTail p q t (k + 2)‖ ≤ C₀ * ρ ^ (k + 2) :=
      norm_zeroSideTail_le p q t ht hp (k + 2)
    have hsmall : ‖zeroSideTail p q t (k + 2)‖ ≤ 1 / 2 :=
      htail2.trans (le_of_lt (hK (k + 2) (by omega)))
    have hr := norm_zeroSideRatio_le p q t ht hp0 (k + 2) hsmall
    have hmono : ρ ^ (k + 2) ≤ ρ ^ k := pow_le_pow_of_le_one hρ0 hρ1.le (by omega)
    have hrb : ‖zeroSideRatio p q t (k + 2)‖ ≤ 1 + (2 * C₀) * ρ ^ k := by
      have : 2 * ‖zeroSideTail p q t (k + 2)‖ ≤ 2 * (C₀ * ρ ^ (k + 2)) := by linarith
      nlinarith [hC₀0, pow_nonneg hρ0 (k + 2)]
    have heq : zeroSideCoeff p q t (k + 2)
        = zeroSideRatio p q t (k + 2) * zeroSideCoeff p q t k := rfl
    rw [heq, norm_mul]
    exact mul_le_mul_of_nonneg_right hrb (norm_nonneg _)
  have hbdd := norm_le_of_ratio_le_one_add_geometric (a := zeroSideCoeff p q t)
    (C := 2 * C₀) (ρ := ρ) (K := K) (by linarith) hρ0 hρ1 hstep
  exact summable_of_norm_coeff_le hbdd hz
end QOU.QBeta.C1Series
