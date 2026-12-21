import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.InfSideSeriesNegT

/-!
# `C1ConnectionAnalyticDischarge`, step 5 of 33: `exists_norm_zeroSideCoeff_le`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_norm_zeroSideCoeff_le
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Uniform coefficient bound `∃ M, ∀ k, ‖zeroSideCoeff p q t k‖ ≤ M` for `t ≠ 0`, `1 < ‖p‖`. -/
theorem exists_norm_zeroSideCoeff_le (p q t : ℂ) (ht : t ≠ 0) (hp : 1 < ‖p‖) :
    ∃ M : ℝ, ∀ k : ℕ, ‖zeroSideCoeff p q t k‖ ≤ M := by
  have hp0 : p ≠ 0 := by intro h; rw [h, norm_zero] at hp; linarith
  set ρ : ℝ := ‖p‖⁻¹ with hρdef
  have hρ0 : 0 ≤ ρ := by positivity
  have hρ1 : ρ < 1 := by rw [hρdef, inv_lt_one_iff₀]; exact Or.inr hp
  set C₀ : ℝ := ‖q - 1‖ / ‖t‖ + ‖q - 1‖ / ‖t‖ ^ 2 with hC₀
  have hC₀0 : 0 ≤ C₀ := by
    have : (0 : ℝ) < ‖t‖ := norm_pos_iff.mpr ht
    positivity
  have htend : Tendsto (fun k : ℕ => C₀ * ρ ^ k) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hρ0 hρ1).const_mul C₀
  obtain ⟨K, hK⟩ := eventually_atTop.mp (htend.eventually (gt_mem_nhds (by norm_num : (0 : ℝ) < 1 / 2)))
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
      nlinarith [hC₀0, pow_nonneg hρ0 (k + 2)]
    have heq : zeroSideCoeff p q t (k + 2) =
        zeroSideRatio p q t (k + 2) * zeroSideCoeff p q t k := rfl
    rw [heq, norm_mul]
    exact mul_le_mul_of_nonneg_right hrb (norm_nonneg _)
  exact ⟨_, norm_le_of_ratio_le_one_add_geometric (by linarith) hρ0 hρ1 hstep⟩

end QOU.QBeta.C1Analytic
