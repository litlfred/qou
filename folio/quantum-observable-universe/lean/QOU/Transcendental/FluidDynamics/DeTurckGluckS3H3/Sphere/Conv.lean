import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SmoothIntegral
import Mathlib.Analysis.SpecialFunctions.SmoothTransition

/-!
# Convolutions on the 3-sphere

`conv K V y = ∫ K(z) V(y z) dz`. It is of class `Cⁿ` with `V`, and its derivative along a frame vector is the integral of the kernel
against the derivative of `z ↦ V(y z)` along a flow.

Archimedean step: T2 derivatives of a convolution on `S³`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

lemma v_ne (x : S3) : x.v ≠ 0 := norm_ne_zero_iff.1 (by rw [x.norm_v]; exact one_ne_zero)

lemma ray_smul {r : ℝ} (hr : 0 < r) (x : S3) : ray (r • x.v) = x := by
  rw [ray, dif_neg (smul_ne_zero hr.ne' x.v_ne)]
  refine S3.ext ?_
  change ‖r • x.v‖⁻¹ • r • x.v = x.v
  rw [norm_smul, x.norm_v, mul_one, Real.norm_of_nonneg hr.le, smul_smul, inv_mul_cancel₀ hr.ne', one_smul]

lemma ray_v (x : S3) : ray x.v = x := by simpa using ray_smul one_pos x

lemma eq_smul_ray {x : E4} (hx : x ≠ 0) : x = ‖x‖ • (ray x).v := by
  rw [ray, dif_neg hx]
  change x = ‖x‖ • ‖x‖⁻¹ • x
  rw [smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.2 hx), one_smul]

lemma qm_smul (r : ℝ) (a b : E4) : qm (r • a) b = r • qm a b := by ext i; fin_cases i <;> simp [qm] <;> ring

lemma ray_qm {p : E4} (hp : p ≠ 0) (z : S3) : ray (qm p z.v) = ray p * z := by
  conv_lhs => rw [eq_smul_ray hp, qm_smul, ← mul_v]
  exact ray_smul (norm_pos_iff.2 hp) _

variable {V : S3 → E}

lemma CDiff.mono {m n : ℕ∞} (h : CDiff n V) (hmn : m ≤ n) : CDiff m V := ContDiffOn.of_le h (by exact_mod_cast hmn)

lemma CDiff.hasFDerivAt (h : CDiff 1 V) (x : S3) : HasFDerivAt (fun x => V (ray x)) (fderiv ℝ (fun x => V (ray x)) x.v) x.v :=
  ((h.differentiableOn le_rfl).differentiableAt (isOpen_compl_singleton.mem_nhds x.v_ne)).hasFDerivAt

lemma continuous_v : Continuous S3.v := isEmbedding_v.continuous

lemma CDiff.continuous {n : ℕ∞} (h : CDiff n V) : Continuous V := by
  have := h.continuousOn.comp_continuous continuous_v fun x => x.v_ne
  simpa only [Function.comp_def, ray_v] using this

lemma continuous_frame : Continuous fun p : E4 × T3 => frame p.1 p.2 :=
  (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp [frame] <;> fun_prop)

lemma CDiff.continuous_D (h : CDiff 1 V) : Continuous fun p : S3 × T3 => D V p.1 p.2 := by
  have h1 : ContinuousOn (fderiv ℝ fun x => V (ray x)) {0}ᶜ := h.continuousOn_fderiv_of_isOpen isOpen_compl_singleton le_rfl
  have h2 : Continuous fun p : S3 × T3 => fderiv ℝ (fun x => V (ray x)) p.1.v :=
    h1.comp_continuous (continuous_v.comp continuous_fst) fun p => p.1.v_ne
  exact h2.clm_apply (continuous_frame.comp ((continuous_v.comp continuous_fst).prodMk continuous_snd))

lemma D_add (V : S3 → E) (y : S3) (a b : T3) : D V y (a + b) = D V y a + D V y b := by simp [D]

lemma D_smul (V : S3 → E) (y : S3) (r : ℝ) (a : T3) : D V y (r • a) = r • D V y a := by simp [D]

/-- The chain rule along a curve on `S³`. -/
lemma CDiff.comp_curve (h : CDiff 1 V) {c : ℝ → S3} {t : ℝ} {b : T3} (hc : HasDerivAt (fun s => (c s).v) (frame (c t).v b) t) :
    HasDerivAt (fun s => V (c s)) (D V (c t) b) t := by
  have := (h.hasFDerivAt (c t)).comp_hasDerivAt t hc
  refine this.congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)
  simp only [Function.comp, ray_v]

lemma hasDerivAt_mul_flow (a : Fin 3) (y : S3) : HasDerivAt (fun s => (y * flow a s).v) (frame y.v (bas a)) 0 := by
  have c := hasDerivAt_cos 0
  have s := hasDerivAt_sin 0
  rw [sin_zero, neg_zero] at c
  rw [cos_zero] at s
  have h := (c.smul_const y.v).add (s.smul_const (frame y.v (bas a)))
  rw [zero_smul, zero_add, one_smul] at h
  refine h.congr_of_eventuallyEq (Eventually.of_forall fun r => ?_)
  refine PiLp.ext fun i => ?_
  fin_cases a <;> fin_cases i <;> simp [mul_v, qm, flow, frame, bas] <;> ring

lemma mul_flow_zero (a : Fin 3) (y : S3) : y * flow a 0 = y := by rw [flows.zero, mul_one]

/-- The derivative along a frame vector. -/
lemma CDiff.hasDerivAt_mul_flow (h : CDiff 1 V) (a : Fin 3) (y : S3) : HasDerivAt (fun s => V (y * flow a s)) (D V y (bas a)) 0 := by
  have := h.comp_curve (c := fun s => y * flow a s) (t := 0) (b := bas a) (by simpa only [mul_flow_zero] using S3.hasDerivAt_mul_flow a y)
  simpa only [mul_flow_zero] using this

lemma re_inv (z : S3) : re z⁻¹ = re z := by simp [re, inv_v, qconj]

lemma im_inv (z : S3) : im z⁻¹ = -im z := by ext i; fin_cases i <;> simp [im, inv_v, qconj]

lemma continuous_rot : Continuous fun p : S3 × T3 => rot p.1 p.2 := by
  have h1 : Continuous fun p : S3 × T3 => re p.1 := continuous_re.comp continuous_fst
  have h2 : Continuous fun p : S3 × T3 => im p.1 := continuous_im.comp continuous_fst
  have h3 : Continuous fun p : S3 × T3 => cross (im p.1) p.2 := continuous_cross.comp (h2.prodMk continuous_snd)
  unfold rot
  fun_prop

/-- `y z (z⁻¹ a z) = y a z`. -/
lemma frame_rot (a : Fin 3) (y z : S3) :
    frame (y * z).v (rot z⁻¹ (bas a)) = qm y.v (qm !₂[0, bas a 0, bas a 1, bas a 2] z.v) := by
  have hs : z.v 0 ^ 2 = 1 - z.v 1 ^ 2 - z.v 2 ^ 2 - z.v 3 ^ 2 := by linear_combination sum_sq z.norm_v
  refine PiLp.ext fun i => ?_
  rw [rot, re_inv, im_inv, inner3, mul_v]
  simp only [re, im, cross_eq]
  fin_cases a <;> fin_cases i <;> simp [qm, frame, bas] <;> generalize z.v 0 = z0 at * <;> generalize z.v 1 = z1 at * <;>
    generalize z.v 2 = z2 at * <;> generalize z.v 3 = z3 at * <;> grind

/-- The derivative of `z ↦ V(y z)` along the flows. -/
lemma CDiff.hasFlow (h : CDiff 1 V) (y : S3) :
    HasFlow flow (fun z => V (y * z)) fun a z => D V (y * z) (rot z⁻¹ (bas a)) where
  cont := h.continuous.comp (continuous_const.mul continuous_id)
  cont' a := h.continuous_D.comp ((continuous_const.mul continuous_id).prodMk
    (continuous_rot.comp (continuous_inv.prodMk continuous_const)))
  deriv a z := by
    have hc : HasDerivAt (fun s => (y * (flow a s * z)).v) (frame (y * z).v (rot z⁻¹ (bas a))) 0 := by
      have h1 : HasDerivAt (fun s => qm y.v (flow a s * z).v) (qm y.v (qm !₂[0, bas a 0, bas a 1, bas a 2] z.v)) 0 :=
        ((leftL y).toContinuousLinearEquiv.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt (0 : ℝ) (hasDerivAt_flow a z))
      refine h1.congr_deriv ?_
      exact (frame_rot a y z).symm
    have := h.comp_curve (c := fun s => y * (flow a s * z)) (t := 0) (b := rot z⁻¹ (bas a)) (by simpa only [flow_zero] using hc)
    simpa only [flow_zero] using this

/-- The convolution. -/
noncomputable def conv (K : S3 → E →L[ℝ] F) (V : S3 → E) (y : S3) : F := ∫ z, K z (V (y * z)) ∂vol

variable {K : S3 → E →L[ℝ] F}

lemma hasDerivAt_conv_flow (hK : Integrable K vol) (h : CDiff 1 V) (a : Fin 3) (y : S3) :
    HasDerivAt (fun s => conv K V (y * flow a s)) (∫ z, K z (D V (y * z) (rot z⁻¹ (bas a))) ∂vol) 0 := by
  have := hasDerivAt_conv (μ := vol) flows (h.hasFlow y) (HasCompactSupport.of_compactSpace _) hK.locallyIntegrable a
  simpa only [conv, mul_assoc] using this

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

/-- **The derivative of the convolution.** -/
theorem D_conv [CompleteSpace F] (hK : Integrable K vol) (h : CDiff 1 V) (a : Fin 3) (y : S3) :
    D (S3.conv K V) y (bas a) = ∫ z, K z (D V (y * z) (rot z⁻¹ (bas a))) ∂vol :=
  ((h.conv hK).hasDerivAt_mul_flow a y).unique (hasDerivAt_conv_flow hK h a y)

end QOU.FluidDynamics.S3
