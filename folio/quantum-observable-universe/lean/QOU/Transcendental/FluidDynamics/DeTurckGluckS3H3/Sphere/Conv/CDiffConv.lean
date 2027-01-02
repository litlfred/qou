import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.CDiffMono
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.ContinuousV
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.RayQm

/-!
# Convolutions on the 3-sphere: `conv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv`.

Archimedean step: T2 `conv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {V : S3 → E}

variable {K : S3 → E →L[ℝ] F}

/-- **The convolution is of class `Cⁿ`.** -/
theorem CDiff.conv [CompleteSpace F] (hK : Integrable K vol) {n : ℕ∞} (h : CDiff n V) : CDiff n (S3.conv K V) := by
  let χ : E4 → ℝ := fun x => smoothTransition (4 * ‖x‖ ^ 2 - 2) * smoothTransition (3 - ‖x‖ ^ 2)
  have hχ : ContDiff ℝ n χ := by
    have h1 : ContDiff ℝ n fun x : E4 => ‖x‖ ^ 2 := contDiff_norm_sq ℝ
    exact (smoothTransition.contDiff.comp ((contDiff_const.mul h1).sub contDiff_const)).mul
      (smoothTransition.contDiff.comp (contDiff_const.sub h1))
  have hq : ContDiff ℝ n fun p : E4 × E4 => qm p.1 p.2 := by
    refine contDiff_euclidean.2 fun i => ?_
    fin_cases i <;> simp [qm] <;> fun_prop
  have key := contDiffOn_integral (μ := vol) (φ := S3.v) (continuous_v.isClosedEmbedding isEmbedding_v.injective).measurableEmbedding hK (n := n) (s := {(0 : E4)}ᶜ)
    isOpen_compl_singleton (K := Metric.closedBall 0 2) (isCompact_closedBall _ _) (Φ := fun p x => χ x • V (ray (qm p x)))
    (fun p x _ hx => ?_) ?_
  · refine ContDiffOn.congr key fun p hp => ?_
    refine integral_congr_ae (Eventually.of_forall fun z => ?_)
    have : χ z.v = 1 := by
      simp only [χ, z.norm_v]; norm_num
      rw [smoothTransition.one_of_one_le (by norm_num), one_mul]
    simp only [this, one_smul, ray_qm hp]
  · have : 2 < ‖x‖ := by simpa using hx
    simp only [χ]
    rw [smoothTransition.zero_of_nonpos (x := 3 - ‖x‖ ^ 2) (by nlinarith), mul_zero, zero_smul]
  · rintro ⟨p, x⟩ ⟨hp, -⟩
    by_cases hx : x = 0
    · subst hx
      have h0 : ∀ᶠ q : E4 × E4 in 𝓝 (p, 0), 4 * ‖q.2‖ ^ 2 - 2 < 0 := by
        have : Continuous fun q : E4 × E4 => 4 * ‖q.2‖ ^ 2 - 2 := by fun_prop
        exact this.continuousAt.eventually_lt continuousAt_const (by simp)
      refine ContDiffAt.contDiffWithinAt ?_
      refine (contDiffAt_const (c := (0 : E))).congr_of_eventuallyEq (h0.mono fun q hq' => ?_)
      simp only [Function.uncurry, χ]
      rw [smoothTransition.zero_of_nonpos hq'.le, zero_mul, zero_smul]
    · have hne : qm p x ≠ 0 := by
        rw [← norm_ne_zero_iff, norm_qm]; exact mul_ne_zero (norm_ne_zero_iff.2 hp) (norm_ne_zero_iff.2 hx)
      have h1 : ContDiffAt ℝ n (fun x => V (ray x)) (qm p x) := h.contDiffAt (isOpen_compl_singleton.mem_nhds hne)
      exact ((hχ.contDiffAt.comp (p, x) contDiffAt_snd).smul (h1.comp (p, x) hq.contDiffAt)).contDiffWithinAt

end QOU.FluidDynamics.S3
