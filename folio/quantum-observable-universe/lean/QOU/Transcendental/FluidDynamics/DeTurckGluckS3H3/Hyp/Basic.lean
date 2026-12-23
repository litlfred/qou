import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell
import Mathlib.Analysis.NormedSpace.Connected

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields

`BS(∇f) = 0` needs that a function with a gradient of compact support is constant outside a ball: the outside of a ball is connected.

Archimedean step: T3 the equations of magnetostatics on `H³`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- The coordinates in the half-space of a point of the hyperboloid. -/
noncomputable def hyInv (Y : T3) : T3 :=
  (√(1 + ‖Y‖ ^ 2) - Y 2)⁻¹ • !₂[Y 0, Y 1, 1]

lemma sub_pos_hy (Y : T3) : 0 < √(1 + ‖Y‖ ^ 2) - Y 2 := by
  have h1 : Y 2 ^ 2 ≤ ‖Y‖ ^ 2 := by
    rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_three]; simp; positivity
  have h2 : √(Y 2 ^ 2) < √(1 + ‖Y‖ ^ 2) := sqrt_lt_sqrt (sq_nonneg _) (by linarith)
  rw [sqrt_sq_eq_abs] at h2
  linarith [le_abs_self (Y 2)]

lemma continuous_hyInv : Continuous hyInv := by
  have h : Continuous fun Y : T3 => (√(1 + ‖Y‖ ^ 2) - Y 2)⁻¹ := Continuous.inv₀ (by fun_prop) fun Y => (sub_pos_hy Y).ne'
  exact h.smul ((PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop))

lemma hyInv_hy (x : H3) : hyInv (hy x) = pos' x := by
  have h1 : √(1 + ‖hy x‖ ^ 2) = ch x := by rw [norm_hy_sq, add_sub_cancel, sqrt_sq (ch_pos x).le]
  have h2 : (ch x - hy x 2)⁻¹ = x.t := by rw [← tinv_eq, inv_inv]
  rw [hyInv, h1, h2]
  ext i; fin_cases i <;> simp [pos', re_eq x, im_eq x]

lemma hyInv_mem (Y : T3) : hyInv Y ∈ half := by
  have := inv_pos.2 (sub_pos_hy Y); simpa [half, hyInv] using sub_pos_hy Y

lemma hy_hyInv (Y : T3) : hy (ofPos (hyInv Y)) = Y := by
  have h := sub_pos_hy Y
  have h1 : √(1 + ‖Y‖ ^ 2) ^ 2 = 1 + (Y 0 ^ 2 + Y 1 ^ 2 + Y 2 ^ 2) := by
    rw [sq_sqrt (by positivity), EuclideanSpace.norm_sq_eq, Fin.sum_univ_three]; simp
  have hm : 0 < hyInv Y 2 := hyInv_mem Y
  rw [ofPos, dif_pos hm]
  have e0 : hyInv Y 0 = (√(1 + ‖Y‖ ^ 2) - Y 2)⁻¹ * Y 0 := by simp [hyInv]
  have e1 : hyInv Y 1 = (√(1 + ‖Y‖ ^ 2) - Y 2)⁻¹ * Y 1 := by simp [hyInv]
  have e2 : hyInv Y 2 = (√(1 + ‖Y‖ ^ 2) - Y 2)⁻¹ := by simp [hyInv]
  have h' := h.ne'
  refine PiLp.ext fun i => ?_
  fin_cases i <;> simp [hy, e0, e1, e2]
  · field_simp
  · field_simp
  · field_simp
    generalize √(1 + ‖Y‖ ^ 2) = c at *
    linear_combination h1 * (-1)

/-- The outside of a ball is connected. -/
lemma isPreconnected_outside (R : ℝ) (hR : 0 ≤ R) : IsPreconnected (pos' '' {x : H3 | R < ‖hy x‖}) := by
  have hrank : 1 < Module.rank ℝ T3 := by
    rw [← Module.finrank_eq_rank]; simp
  have h1 : IsPreconnected {Y : T3 | R < ‖Y‖} := by
    have h2 : {Y : T3 | R < ‖Y‖} = (fun p : ℝ × T3 => p.1 • p.2) '' (Ioi R ×ˢ Metric.sphere 0 1) := by
      ext Y; constructor
      · intro hY
        have h0 : ‖Y‖ ≠ 0 := (hR.trans_lt hY).ne'
        refine ⟨(‖Y‖, ‖Y‖⁻¹ • Y), ⟨hY, ?_⟩, ?_⟩
        · rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ h0]
        · simp only [smul_smul, mul_inv_cancel₀ h0, one_smul]
      · rintro ⟨p, ⟨h3, h4⟩, rfl⟩
        rw [mem_sphere_zero_iff_norm] at h4
        change R < ‖p.1 • p.2‖
        rw [norm_smul, h4, mul_one]
        exact lt_of_lt_of_le h3 (le_abs_self _)
    rw [h2]
    exact (isPreconnected_Ioi.prod (isPreconnected_sphere hrank 0 1)).image _ (by fun_prop)
  have h3 : pos' '' {x : H3 | R < ‖hy x‖} = hyInv '' {Y : T3 | R < ‖Y‖} := by
    ext p; constructor
    · rintro ⟨x, hx, rfl⟩; exact ⟨hy x, hx, hyInv_hy x⟩
    · rintro ⟨Y, hY, rfl⟩
      exact ⟨ofPos (hyInv Y), by change R < ‖hy (ofPos (hyInv Y))‖; rwa [hy_hyInv], pos'_ofPos (hyInv_mem Y)⟩
  rw [h3]; exact h1.image _ continuous_hyInv.continuousOn

lemma exists_const_outside {f : H3 → ℝ} (h : CDiff 1 f) {R : ℝ} (hR : 0 ≤ R) (hg : ∀ x, R < ‖hy x‖ → grad f x = 0) :
    ∃ a, ∀ x, R < ‖hy x‖ → f x = a := by
  have ho : IsOpen (pos' '' {x : H3 | R < ‖hy x‖}) :=
    isOpenEmbedding_pos'.isOpenMap _ (isOpen_lt continuous_const continuous_hy.norm)
  obtain ⟨a, ha⟩ := ho.exists_is_const_of_fderiv_eq_zero (𝕜 := ℝ) (f := fun p => f (ofPos p)) (isPreconnected_outside R hR)
    ((h.differentiableOn le_rfl).mono (by rintro _ ⟨x, -, rfl⟩; exact pos'_mem x)) (by
      rintro _ ⟨x, hx, rfl⟩
      have h1 : ∀ i, D f x (bas i) = 0 := fun i => by
        have := congrArg (fun v : T3 => v i) (hg x hx)
        simp only [grad, Fin.sum_univ_three, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, bas_apply] at this
        fin_cases i <;> simpa using this
      ext b
      have h2 : D f x (x.t⁻¹ • b) = 0 := by rw [D_eq_sum]; simp [h1]
      rw [D, smul_smul, mul_inv_cancel₀ x.pos.ne', one_smul] at h2
      exact h2)
  exact ⟨a, fun x hx => by simpa only [ofPos_pos'] using ha _ ⟨x, hx, rfl⟩⟩

section linear

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma CDiff.sub {V W : H3 → E} {n : ℕ∞} (h : CDiff n V) (h' : CDiff n W) : CDiff n fun y => V y - W y := ContDiffOn.sub h h'

lemma CDiff.clm {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {V : H3 → E} {n : ℕ∞} (h : CDiff n V) (L : E →L[ℝ] F) :
    CDiff n fun y => L (V y) := L.contDiff.comp_contDiffOn h

lemma D_sub {V W : H3 → E} (hV : CDiff 1 V) (hW : CDiff 1 W) (y : H3) (a : Fin 3) :
    D (fun y => V y - W y) y (bas a) = D V y (bas a) - D W y (bas a) :=
  ((hV.sub hW).hasDerivAt_mul_flow a y).unique ((hV.hasDerivAt_mul_flow a y).sub (hW.hasDerivAt_mul_flow a y))

lemma D_const_smul {V : H3 → E} (hV : CDiff 1 V) (r : ℝ) (y : H3) (a : Fin 3) : D (fun y => r • V y) y (bas a) = r • D V y (bas a) :=
  ((hV.clm (r • ContinuousLinearMap.id ℝ E)).hasDerivAt_mul_flow a y).unique ((hV.hasDerivAt_mul_flow a y).const_smul r)

end linear

lemma div_sub {V W : H3 → T3} (hV : CDiff 1 V) (hW : CDiff 1 W) (y : H3) : div (fun y => V y - W y) y = div V y - div W y := by
  simp only [div_eq, D_sub hV hW, PiLp.sub_apply, Finset.sum_sub_distrib]; ring

lemma curl_sub {V W : H3 → T3} (hV : CDiff 1 V) (hW : CDiff 1 W) (y : H3) : curl (fun y => V y - W y) y = curl V y - curl W y := by
  refine PiLp.ext fun i => ?_
  simp only [curl_eq, D_sub hV hW, Fin.sum_univ_three, PiLp.sub_apply, PiLp.add_apply, cross_apply3]
  ring

lemma div_smul {V : H3 → T3} (hV : CDiff 1 V) (r : ℝ) (y : H3) : div (fun y => r • V y) y = r * div V y := by
  simp only [div_eq, D_const_smul hV, PiLp.smul_apply, smul_eq_mul, ← Finset.mul_sum]; ring

lemma curl_smul {V : H3 → T3} (hV : CDiff 1 V) (r : ℝ) (y : H3) : curl (fun y => r • V y) y = r • curl V y := by
  refine PiLp.ext fun i => ?_
  simp only [curl_eq, D_const_smul hV, Fin.sum_univ_three, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  ring

lemma grad_smul {f : H3 → ℝ} (hf : CDiff 1 f) (r : ℝ) (y : H3) : grad (fun y => r • f y) y = r • grad f y := by
  simp only [grad, D_const_smul hf, Finset.smul_sum, smul_assoc]

variable {V : H3 → T3}

lemma CDiff.BS {n : ℕ∞} (h : CDiff n V) (hs : HasCompactSupport V) : CDiff n (BS V) := by
  rw [BS_eq]; exact (h.conv locallyIntegrable_kerL hs).clm ((1 / (4 * π)) • ContinuousLinearMap.id ℝ T3)

lemma pot_fun (h : CDiff 1 V) (hs : HasCompactSupport V) : pot V = fun y => -(1 / (4 * π)) • conv (dotL kq) V y := funext (conv_pot h hs)

lemma CDiff.pot (h : CDiff 1 V) (hs : HasCompactSupport V) : CDiff 1 (pot V) := by
  rw [pot_fun h hs]
  exact (h.conv locallyIntegrable_dotL hs).clm (-(1 / (4 * π)) • ContinuousLinearMap.id ℝ ℝ)

lemma div_BS (h : CDiff 1 V) (hs : HasCompactSupport V) (y : H3) : div (BS V) y = 0 := by
  rw [BS_eq, div_smul (h.conv locallyIntegrable_kerL hs), sum_div h hs, mul_zero]

/-- **Maxwell's equation.** -/
theorem maxwell (h : CDiff 1 V) (hs : HasCompactSupport V) (y : H3) : curl (BS V) y = V y - grad (pot V) y := by
  have hp := pi_ne_zero
  have := sum_maxwell h hs y
  rw [BS_eq, curl_smul (h.conv locallyIntegrable_kerL hs), pot_fun h hs, grad_smul (h.conv locallyIntegrable_dotL hs),
    sub_eq_iff_eq_add.1 this, smul_add, smul_smul, one_div_mul_cancel (by positivity), one_smul]
  module

lemma grad_pot_zero (h : ∀ x, div V x = 0) (y : H3) : grad (pot V) y = 0 := by
  have : pot V = fun _ => 0 := funext fun y => by simp [pot, h]
  rw [this]; simp [grad, D]

/-- **The integral vanishes on gradients.** -/
theorem BS_grad {f : H3 → ℝ} (hc : CDiff 1 V) (hs : HasCompactSupport V) (h : CDiff 1 f) (hV : ∀ x, V x = grad f x) (y : H3) :
    BS V y = 0 := by
  obtain ⟨R, hR⟩ := hs.exists_bound_of_continuousOn continuous_hy.continuousOn
  obtain ⟨a, ha⟩ := exists_const_outside h (abs_nonneg R) fun x hx => by
    rw [← hV]; exact image_eq_zero_of_notMem_tsupport fun hx' => by linarith [hR x hx', le_abs_self R]
  have h0 : CDiff 1 fun _ : H3 => a := contDiffOn_const
  have hg : ∀ x, V x = grad (fun x => f x - a) x := fun x => by
    have h1 : ∀ i, D (fun x => f x - a) x (bas i) = D f x (bas i) := fun i => by
      rw [D_sub h h0]; simp [D]
    rw [hV]; simp only [grad, h1]
  have hsf : HasCompactSupport fun x => f x - a := by
    refine HasCompactSupport.intro (isCompact_ch_le √(1 + |R| ^ 2)) fun x hx => sub_eq_zero.2 (ha x ?_)
    have h1 : √(1 + |R| ^ 2) < ch x := not_le.1 hx
    rw [sqrt_lt' (ch_pos x)] at h1
    refine lt_of_pow_lt_pow_left₀ 2 (norm_nonneg _) ?_
    rw [norm_hy_sq]; linarith
  rw [BS_eq]; beta_reduce; rw [conv_grad (h.sub h0) hg hc.continuous hs hsf, smul_zero]

end QOU.FluidDynamics.H3
