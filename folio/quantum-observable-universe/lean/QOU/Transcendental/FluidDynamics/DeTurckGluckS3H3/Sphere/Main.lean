import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: assembly

Archimedean step: T3 the Biot–Savart operator on `S³`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma D_sub {V W : S3 → E} (hV : CDiff 1 V) (hW : CDiff 1 W) (y : S3) (a : Fin 3) :
    D (fun y => V y - W y) y (bas a) = D V y (bas a) - D W y (bas a) :=
  ((hV.sub hW).hasDerivAt_mul_flow a y).unique ((hV.hasDerivAt_mul_flow a y).sub (hW.hasDerivAt_mul_flow a y))

lemma D_const_smul {V : S3 → E} (hV : CDiff 1 V) (r : ℝ) (y : S3) (a : Fin 3) : D (fun y => r • V y) y (bas a) = r • D V y (bas a) :=
  ((hV.clm (r • ContinuousLinearMap.id ℝ E)).hasDerivAt_mul_flow a y).unique ((hV.hasDerivAt_mul_flow a y).const_smul r)

lemma div_sub {V W : S3 → T3} (hV : CDiff 1 V) (hW : CDiff 1 W) (y : S3) : div (fun y => V y - W y) y = div V y - div W y := by
  simp only [div_eq, D_sub hV hW, PiLp.sub_apply, Finset.sum_sub_distrib]

lemma curl_sub {V W : S3 → T3} (hV : CDiff 1 V) (hW : CDiff 1 W) (y : S3) : curl (fun y => V y - W y) y = curl V y - curl W y := by
  refine PiLp.ext fun i => ?_
  simp only [curl_eq, D_sub hV hW, Fin.sum_univ_three, PiLp.sub_apply, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  ring

lemma div_smul {V : S3 → T3} (hV : CDiff 1 V) (r : ℝ) (y : S3) : div (fun y => r • V y) y = r * div V y := by
  simp only [div_eq, D_const_smul hV, PiLp.smul_apply, smul_eq_mul, Finset.mul_sum]

lemma curl_smul {V : S3 → T3} (hV : CDiff 1 V) (r : ℝ) (y : S3) : curl (fun y => r • V y) y = r • curl V y := by
  refine PiLp.ext fun i => ?_
  simp only [curl_eq, D_const_smul hV, Fin.sum_univ_three, PiLp.sub_apply, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  ring

lemma grad_smul {f : S3 → ℝ} (hf : CDiff 1 f) (r : ℝ) (y : S3) : grad (fun y => r • f y) y = r • grad f y := by
  simp only [grad, D_const_smul hf, Finset.smul_sum, smul_assoc]

variable {V : S3 → T3}

lemma CDiff.BS {n : ℕ∞} (h : CDiff n V) : CDiff n (BS V) := by
  rw [BS_eq]; exact (h.conv (integrable_kerL 1)).clm ((1 / (4 * π ^ 2)) • ContinuousLinearMap.id ℝ T3)

lemma pot_fun (h : CDiff 1 V) : pot V = fun y => -(1 / (4 * π ^ 2)) • conv (dotL kQ) V y := funext (conv_pot h)

lemma CDiff.pot {n : ℕ∞} (h : CDiff n V) (hn : 1 ≤ n) : CDiff n (pot V) := by
  rw [pot_fun (h.mono hn)]
  exact (h.conv integrable_Q).clm (-(1 / (4 * π ^ 2)) • ContinuousLinearMap.id ℝ ℝ)

lemma div_BS (h : CDiff 1 V) (y : S3) : div (BS V) y = 0 := by
  rw [BS_eq, div_smul (h.conv (integrable_kerL 1)), sum_div h, mul_zero]

/-- **Maxwell's equation.** -/
theorem maxwell (h : CDiff 1 V) (y : S3) : curl (BS V) y = V y - grad (pot V) y := by
  have hp := pi_ne_zero
  have := sum_maxwell h y
  rw [BS_eq, curl_smul (h.conv (integrable_kerL 1)), pot_fun h, grad_smul (h.conv integrable_Q), sub_eq_iff_eq_add.1 this, smul_add,
    smul_smul, one_div_mul_cancel (by positivity), one_smul]
  module

lemma BS_grad {f : S3 → ℝ} (hc : CDiff 1 V) (h : CDiff 1 f) (hV : ∀ x, V x = grad f x) (y : S3) : BS V y = 0 := by
  rw [BS_eq]; beta_reduce; rw [conv_grad h hV hc.continuous, smul_zero]

lemma grad_pot_zero (h : ∀ x, div V x = 0) (y : S3) : grad (pot V) y = 0 := by
  have : pot V = fun _ => 0 := funext fun y => by simp [pot, h]
  rw [this]; simp [grad, D]

instance : vol.IsOpenPosMeasure := isOpenPosMeasure_of_mulLeftInvariant_of_compact univ isCompact_univ (by
  rw [vol_univ]; have := pi_pos; simp)

/-- **A field without divergence and curl is zero.** -/
theorem eq_zero (h : CDiff 1 V) (hd : ∀ x, div V x = 0) (hc : ∀ x, curl V x = 0) (y : S3) : V y = 0 := by
  have e : ∀ y, curl (BS V) y = V y := fun y => by rw [maxwell h, grad_pot_zero hd, sub_zero]
  have k := integral_curl h.BS h
  simp only [e, hc, inner_zero_left, integral_zero, real_inner_self_eq_norm_sq] at k
  have hcont : Continuous fun z => ‖V z‖ ^ 2 := h.continuous.norm.pow 2
  have k2 := (integral_eq_zero_iff_of_nonneg (fun z => sq_nonneg ‖V z‖) (integrable_of_continuous hcont)).1 k
  have k3 := congrFun ((hcont.ae_eq_iff_eq vol continuous_const).1 k2) y
  exact norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 k3)

end S3

namespace DeTurckGluck

/-- **DeTurck–Gluck, Theorem 2, on `S³`.** -/
theorem biotSavartS3 : BiotSavartS3 := by
  refine ⟨fun n V hn hV => ?_, fun A hadd h1 hdiv hgrad hcurl V hV => ?_⟩
  · have h := hV.mono hn
    refine ⟨hV.BS, ?_, S3.div_BS h, fun ⟨f, hf, e⟩ => S3.BS_grad h hf e, h.pot le_rfl, S3.maxwell h, fun hd y => ?_, S3.sum_leftBS h⟩
    · obtain ⟨C, hC⟩ := (HasCompactSupport.of_compactSpace (S3.BS V)).exists_bound_of_continuous h.BS.continuous
      exact MemLp.of_bound h.BS.continuous.aestronglyMeasurable C (Eventually.of_forall hC)
    · rw [S3.maxwell h, S3.grad_pot_zero hd, sub_zero]
  · have h : S3.CDiff 1 V := hV.mono le_top
    have cB : S3.CDiff ⊤ (S3.curl (S3.BS V)) := hV.BS.curl le_rfl
    have cp : S3.CDiff ⊤ (S3.pot V) := hV.pot le_top
    have e : V = S3.curl (S3.BS V) + S3.grad (S3.pot V) := funext fun y => by
      rw [Pi.add_apply, S3.maxwell h, sub_add_cancel]
    have e2 : A V = A (S3.curl (S3.BS V)) := by
      conv_lhs => rw [e]
      rw [hadd _ _ cB (cp.grad le_rfl), hgrad _ cp, add_zero]
    have hd : ∀ x, S3.div (S3.curl (S3.BS V)) x = 0 := S3.div_curl (hV.BS.mono le_top)
    have hA := h1 _ hV
    refine funext fun y => sub_eq_zero.1 (S3.eq_zero (V := fun y => A V y - S3.BS V y) (hA.sub h.BS) (fun x => ?_) (fun x => ?_) y)
    · rw [S3.div_sub hA h.BS, hdiv V hV, S3.div_BS h, sub_zero]
    · rw [S3.curl_sub hA h.BS, e2, hcurl _ cB hd, sub_self]

end DeTurckGluck

end QOU.FluidDynamics
