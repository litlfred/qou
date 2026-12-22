import QOU.Transcendental.MathlibExt.MultiplicativeEllipticLiouville.IsPreconnectedPuncturedBall
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.Liouville
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Calculus.DSlope
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding.AnnulusDivisorSumEqZero

/-!
# `MultiplicativeEllipticLiouville`, step 3 of 8: `const_of_differentiableOn_puncturedBall_mul_periodic`

Split from `QOU.Transcendental.MathlibExt.MultiplicativeEllipticLiouville` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 const_of_differentiableOn_puncturedBall_mul_periodic
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open ArgumentPrincipleAnnulus
open EllipticAnnulusWinding
namespace MultiplicativeEllipticLiouville

/-- **Local-to-global multiplicative constancy on a punctured disc:** if `U` is holomorphic on
`ball 0 R \ {0}` (`0 < R`) and satisfies `U (p * z) = U z` (`1 < ‖p‖`) whenever `z ≠ 0` and
`‖p * z‖ < R`, then `U` is constant on `ball 0 R \ {0}`. -/
theorem const_of_differentiableOn_puncturedBall_mul_periodic {U : ℂ → ℂ} {p : ℂ} {R : ℝ}
    (hR : 0 < R) (hp : 1 < ‖p‖)
    (hU : DifferentiableOn ℂ U (Metric.ball (0 : ℂ) R \ {(0 : ℂ)}))
    (hper : ∀ z : ℂ, z ≠ 0 → ‖p * z‖ < R → U (p * z) = U z) :
    ∃ c : ℂ, ∀ z ∈ Metric.ball (0 : ℂ) R \ {(0 : ℂ)}, U z = c := by
  have hp0 : 0 < ‖p‖ := lt_trans zero_lt_one hp
  have hp_ne : p ≠ 0 := norm_pos_iff.mp hp0
  set D : Set ℂ := Metric.ball (0 : ℂ) R \ {(0 : ℂ)} with hDdef
  have hDopen : IsOpen D := isOpen_ball.sdiff isClosed_singleton
  set ρ : ℝ := R / (2 * ‖p‖) with hρdef
  have hρ0 : 0 < ρ := div_pos hR (by positivity)
  have hpρ : ‖p‖ * ρ = R / 2 := by rw [hρdef]; field_simp
  set K : Set ℂ := closedAnnulus ρ (‖p‖ * ρ) with hKdef
  have hKD : K ⊆ D := by
    intro w hw
    obtain ⟨hw1, hw2⟩ := mem_closedAnnulus.mp hw
    refine ⟨?_, ?_⟩
    · rw [mem_ball, dist_zero_right]; linarith [hpρ]
    · simp only [Set.mem_singleton_iff]; intro h0; rw [h0, norm_zero] at hw1; linarith
  have hKne : K.Nonempty := ⟨(ρ : ℂ), mem_closedAnnulus.mpr ⟨by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ0], by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ0]; nlinarith⟩⟩
  obtain ⟨z₀, hz₀K, hz₀max⟩ :=
    (isCompact_closedAnnulus ρ (‖p‖ * ρ)).exists_isMaxOn hKne (hU.continuousOn.mono hKD).norm
  have hnat : ∀ (m : ℕ) (v : ℂ), v ≠ 0 → ‖p ^ m * v‖ < R → U (p ^ m * v) = U v := by
    intro m
    induction m with
    | zero => intro v _ _; simp
    | succ n ih =>
      intro v hv hlt
      have hstep : p ^ (n + 1) * v = p * (p ^ n * v) := by rw [pow_succ', mul_assoc]
      have hne_n : p ^ n * v ≠ 0 := mul_ne_zero (pow_ne_zero n hp_ne) hv
      have hlt_n : ‖p ^ n * v‖ < R := by
        rw [hstep, norm_mul] at hlt
        nlinarith [norm_nonneg (p ^ n * v)]
      rw [hstep, hper _ hne_n (hstep ▸ hlt), ih v hv hlt_n]
  have hmaxD : IsMaxOn (norm ∘ U) D z₀ := by
    intro z hzD
    have hzR : ‖z‖ < R := by simpa [hDdef, mem_ball, dist_zero_right] using hzD.1
    have hz0 : z ≠ 0 := by simpa [hDdef] using hzD.2
    obtain ⟨k, hk1, hk2⟩ := exists_mem_Ico_zpow (div_pos (norm_pos_iff.mpr hz0) hρ0) hp
    have hpk : 0 < ‖p‖ ^ k := zpow_pos hp0 k
    set w : ℂ := p ^ (-k) * z with hwdef
    have hw0 : w ≠ 0 := mul_ne_zero (zpow_ne_zero _ hp_ne) hz0
    have hwK : w ∈ K := by
      refine mem_closedAnnulus.mpr ⟨?_, ?_⟩
      · rw [hwdef, norm_mul, norm_zpow, zpow_neg, inv_mul_eq_div, le_div_iff₀ hpk]
        rwa [le_div_iff₀ hρ0, mul_comm] at hk1
      · rw [hwdef, norm_mul, norm_zpow, zpow_neg, inv_mul_eq_div, div_le_iff₀ hpk]
        rw [div_lt_iff₀ hρ0, zpow_add_one₀ hp0.ne'] at hk2
        linarith
    have hUw : U z = U w := by
      rcases le_or_gt 0 k with hk | hk
      · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le hk
        have hmw : p ^ m * w = z := by
          rw [hwdef, ← zpow_natCast, ← mul_assoc, ← zpow_add₀ hp_ne, add_neg_cancel, zpow_zero,
            one_mul]
        rw [← hmw]
        exact hnat m w hw0 (hmw ▸ hzR)
      · obtain ⟨m, hm⟩ : ∃ m : ℕ, -k = (m : ℤ) := Int.eq_ofNat_of_zero_le (by omega)
        have hmz : p ^ m * z = w := by rw [hwdef, hm, zpow_natCast]
        have hwR : ‖w‖ < R := by simpa [hDdef, mem_ball, dist_zero_right] using (hKD hwK).1
        have h1 := hnat m z hz0 (hmz.symm ▸ hwR)
        rw [hmz] at h1
        exact h1.symm
    have hle := hz₀max hwK
    simpa [Function.comp_apply, hUw] using hle
  have heq := Complex.eqOn_of_isPreconnected_of_isMaxOn_norm (isPreconnected_puncturedBall hR)
    hDopen hU (hKD hz₀K) hmaxD
  exact ⟨U z₀, fun z hz => heq hz⟩
end MultiplicativeEllipticLiouville
