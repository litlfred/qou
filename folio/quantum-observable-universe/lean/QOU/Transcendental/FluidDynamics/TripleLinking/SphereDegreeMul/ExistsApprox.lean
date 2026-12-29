import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.ContDiffAtNrmQ
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.ContDiffMoll
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.HasFDerivAtMoll
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.IsPerBounded
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.MollUnif
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.NormMollLe
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.NormNrmQ
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.NormNrmQSubLe
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.NrmQOfNorm
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul.PerMoll

/-!
# The degree of maps into the 3-sphere is additive: `exists_approx`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeMul`.

Archimedean step: T2 `exists_approx`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion Convolution

namespace QOU.TripleLinking

variable {F : Type*} [NormedAddCommGroup F]

variable [NormedSpace ℝ F]

/-- **Smooth approximation of maps into the 3-sphere.** -/
lemma exists_approx {f : E3 → ℍ[ℝ]} (hf : Continuous f) (p : IsPer f) (h1 : ∀ x, ‖f x‖ = 1) : ∃ G : ℕ → E3 → ℍ[ℝ],
    (∀ n, ContDiff ℝ 2 (G n)) ∧ (∀ n, IsPer (G n)) ∧ (∀ n x, ‖G n x‖ = 1) ∧ (∀ ε > 0, ∀ᶠ n in atTop, ∀ x, ‖G n x - f x‖ ≤ ε) ∧
    (ContDiff ℝ 1 f → (∀ x, Tendsto (fun n => fderiv ℝ (G n) x) atTop (𝓝 (fderiv ℝ f x))) ∧ ∃ C, ∀ n x, ‖fderiv ℝ (G n) x‖ ≤ C) := by
  obtain ⟨K, hK⟩ := eventually_atTop.1 (moll_unif p hf (ε := 1 / 2) (by norm_num))
  let q : ℕ → E3 → ℍ[ℝ] := fun n => moll f (n + K)
  have hq : ∀ n x, ‖q n x - f x‖ ≤ 1 / 2 := fun n x => hK _ (Nat.le_add_left _ _) x
  have hlo : ∀ n x, 1 / 2 ≤ ‖q n x‖ := fun n x => by
    have := norm_sub_norm_le (f x) (q n x)
    rw [norm_sub_rev, h1] at this; linarith [hq n x]
  have hhi : ∀ n x, ‖q n x‖ ≤ 1 := fun n x => norm_moll_le (fun x => (h1 x).le) _ x
  have hne : ∀ n x, q n x ≠ 0 := fun n x => norm_pos_iff.1 (by linarith [hlo n x])
  refine ⟨fun n x => nrmQ (q n x), fun n => ?_, fun n x i => ?_, fun n x => norm_nrmQ (hne n x), fun ε hε => ?_, fun hf1 => ?_⟩
  · exact contDiff_iff_contDiffAt.2 fun x => (contDiffAt_nrmQ (hne n x)).comp x (contDiff_moll hf _).contDiffAt
  · simp only [q, per_moll p _ x i]
  · filter_upwards [(tendsto_add_atTop_nat K).eventually (moll_unif p hf (half_pos hε))] with n hn x
    refine (norm_nrmQ_sub_le (hne n x) (h1 x)).trans ?_
    have := hn x; simp only [q]; linarith
  · have p' : IsPer (fderiv ℝ f) := fun y j => by
      rw [← fderiv_comp_add_right (𝕜 := ℝ) (f := f), funext fun y => p y j]
    have hc' := hf1.continuous_fderiv one_ne_zero
    obtain ⟨C, hC0, hC⟩ := p'.bounded hc'
    have hdN : ∀ y : ℍ[ℝ], y ≠ 0 → HasFDerivAt nrmQ (fderiv ℝ nrmQ y) y := fun y hy =>
      ((contDiffAt_nrmQ hy).differentiableAt (by norm_num)).hasFDerivAt
    have hcN : ∀ y : ℍ[ℝ], y ≠ 0 → ContinuousAt (fderiv ℝ nrmQ) y := fun y hy =>
      ((contDiffAt_nrmQ hy).fderiv_right (m := 0) (by norm_num)).continuousAt
    have e : ∀ n x, fderiv ℝ (fun x => nrmQ (q n x)) x = (fderiv ℝ nrmQ (q n x)).comp (moll (fderiv ℝ f) (n + K) x) := fun n x =>
      ((hdN _ (hne n x)).comp x (hasFDerivAt_moll p hf1 _ x)).fderiv
    refine ⟨fun x => ?_, ?_⟩
    · have hfx : f x ≠ 0 := norm_pos_iff.1 (by rw [h1]; exact one_pos)
      have e2 : fderiv ℝ f x = (fderiv ℝ nrmQ (f x)).comp (fderiv ℝ f x) := by
        have := ((hdN _ hfx).comp x (hf1.differentiable one_ne_zero x).hasFDerivAt).fderiv
        rw [← this]; congr 1; ext1 y; exact (nrmQ_of_norm (h1 y)).symm
      have t : ∀ {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {g : E3 → F}, Continuous g → IsPer g →
          Tendsto (fun n => moll g (n + K) x) atTop (𝓝 (g x)) := fun hg pg => Metric.tendsto_nhds.2 fun ε hε => by
        filter_upwards [(tendsto_add_atTop_nat K).eventually (moll_unif pg hg (half_pos hε))] with n hn
        rw [dist_eq_norm]; exact (hn x).trans_lt (half_lt_self hε)
      simp only [e]
      rw [e2]
      exact ((isBoundedBilinearMap_comp (𝕜 := ℝ) (E := E3) (F := ℍ[ℝ]) (G := ℍ[ℝ])).continuous.tendsto (fderiv ℝ nrmQ (f x), fderiv ℝ f x)).comp
        ((Tendsto.comp (hcN _ hfx) (t hf p)).prodMk_nhds (t hc' p'))
    · have hcomp : IsCompact (Metric.closedBall (0 : ℍ[ℝ]) 1 \ Metric.ball 0 (1 / 2)) := (isCompact_closedBall _ _).diff Metric.isOpen_ball
      obtain ⟨D, hD⟩ := hcomp.exists_bound_of_continuousOn (f := fderiv ℝ nrmQ) fun y hy =>
        (hcN y (by rintro rfl; exact hy.2 (Metric.mem_ball_self (by norm_num)))).continuousWithinAt
      refine ⟨D * C, fun n x => ?_⟩
      have h2 := hD (q n x) ⟨by rw [mem_closedBall_zero_iff]; exact hhi n x, by rw [mem_ball_zero_iff, not_lt]; exact hlo n x⟩
      simp only [e]
      exact (ContinuousLinearMap.opNorm_comp_le _ _).trans
        (mul_le_mul h2 (norm_moll_le hC _ x) (norm_nonneg _) ((norm_nonneg _).trans h2))

end QOU.TripleLinking
