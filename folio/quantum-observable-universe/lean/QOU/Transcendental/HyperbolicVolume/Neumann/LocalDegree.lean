import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.MeasureTheory.Measure.Haar.OfBasis

/-!
# The local degree at a regular zero is `1` or `-1`

Archimedean step: T3 exists_localDegree
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology

/-- **The local degree.** Let `z` be a regular zero of `G`. For a small ball `B` around `z` and every function `g` with support close to
`0`, the integral of `g ∘ G · det DG` over `B` is `± ∫ g`. -/
theorem exists_localDegree {G : (Fin 3 → ℝ) → Fin 3 → ℝ} {O : Set (Fin 3 → ℝ)} (hO : IsOpen O) (hG : ContDiffOn ℝ 1 G O)
    {z : Fin 3 → ℝ} (hz : z ∈ O) (hz0 : G z = 0) (hdet : (fderiv ℝ G z).det ≠ 0) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ), ball z r ⊆ O ∧ ∃ s : ℤ, ∃ δ > 0, ∀ g : (Fin 3 → ℝ) → ℝ, Continuous g → (∀ y, δ ≤ ‖y‖ → g y = 0) →
      IntegrableOn (fun p => g (G p) * (fderiv ℝ G p).det) (ball z r) ∧
        ∫ p in ball z r, g (G p) * (fderiv ℝ G p).det = s * ∫ y, g y := by
  have hcG := hG.contDiffAt (hO.mem_nhds hz)
  have hcd : ContinuousOn (fun p => (fderiv ℝ G p).det) O :=
    ContinuousLinearMap.continuous_det.comp_continuousOn (hG.continuousOn_fderiv_of_isOpen hO le_rfl)
  let e : (Fin 3 → ℝ) ≃L[ℝ] (Fin 3 → ℝ) := (fderiv ℝ G z).toContinuousLinearEquivOfDetNeZero hdet
  have he : HasStrictFDerivAt G (e : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ)) z := by
    have : (e : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ)) = fderiv ℝ G z := by ext; rfl
    rw [this]; exact hcG.hasStrictFDerivAt one_ne_zero
  let P := he.toOpenPartialHomeomorph G
  have hP : ∀ p, P p = G p := fun p => rfl
  have hzP : z ∈ P.source := he.mem_toOpenPartialHomeomorph_source
  -- the sign of the determinant is constant near `z`
  obtain ⟨s, hs, hsd⟩ : ∃ s : ℤ, |(s : ℝ)| = 1 ∧ ∀ᶠ p in 𝓝 z, (fderiv ℝ G p).det = s * |(fderiv ℝ G p).det| := by
    have hc := hcd.continuousAt (hO.mem_nhds hz)
    rcases lt_or_gt_of_ne hdet with h | h
    · refine ⟨-1, by simp, ?_⟩
      filter_upwards [hc.eventually_lt continuousAt_const h] with p hp
      rw [abs_of_neg hp]; simp
    · refine ⟨1, by simp, ?_⟩
      filter_upwards [continuousAt_const.eventually_lt hc h] with p hp
      rw [abs_of_pos hp]; simp
  obtain ⟨ε, h0, hε⟩ := Metric.mem_nhds_iff.1 (inter_mem (inter_mem (hO.mem_nhds hz) (P.open_source.mem_nhds hzP)) hsd)
  filter_upwards [Ioo_mem_nhdsGT h0] with r hr
  have hsub : closedBall z r ⊆ ball z ε := closedBall_subset_ball hr.2
  have hB : ball z r ⊆ ball z ε := ball_subset_closedBall.trans hsub
  refine ⟨fun p hp => (hε (hB hp)).1.1, s, ?_⟩
  have himg : G '' ball z r ∈ 𝓝 (0 : Fin 3 → ℝ) := by
    have h1 := (P.isOpen_image_of_subset_source isOpen_ball fun p hp => (hε (hB hp)).1.2).mem_nhds
      (mem_image_of_mem P (mem_ball_self hr.1))
    rw [hP z, hz0] at h1
    exact h1
  obtain ⟨δ, hδ, hδ'⟩ := Metric.mem_nhds_iff.1 himg
  refine ⟨δ, hδ, fun g hg hg0 => ⟨?_, ?_⟩⟩
  · refine IntegrableOn.mono_set (ContinuousOn.integrableOn_compact (isCompact_closedBall z r) ?_) ball_subset_closedBall
    have h2 : closedBall z r ⊆ O := fun p hp => (hε (hsub hp)).1.1
    exact (hg.comp_continuousOn (hG.continuousOn.mono h2)).mul (hcd.mono h2)
  · have h1 := integral_image_eq_integral_abs_det_fderiv_smul volume (measurableSet_ball (x := z) (ε := r)) (f := G)
      (f' := fun p => fderiv ℝ G p) (fun p hp => ((hG.contDiffAt (hO.mem_nhds (hε (hB hp)).1.1)).differentiableAt
        one_ne_zero).hasFDerivAt.hasFDerivWithinAt) (fun p hp q hq hpq => P.injOn (hε (hB hp)).1.2 (hε (hB hq)).1.2 hpq) g
    have h2 : ∫ y in G '' ball z r, g y = ∫ y, g y := setIntegral_eq_integral_of_forall_compl_eq_zero fun y hy => hg0 y (by
      by_contra hc
      exact hy (hδ' (mem_ball_zero_iff.2 (not_le.1 hc))))
    rw [← h2, h1, ← integral_const_mul]
    refine setIntegral_congr_fun measurableSet_ball fun p hp => ?_
    show g (G p) * (fderiv ℝ G p).det = s * (|(fderiv ℝ G p).det| • g (G p))
    rw [smul_eq_mul, ← mul_assoc, ← (hε (hB hp)).2, mul_comm]

end QOU.HyperbolicVolume.Neumann
