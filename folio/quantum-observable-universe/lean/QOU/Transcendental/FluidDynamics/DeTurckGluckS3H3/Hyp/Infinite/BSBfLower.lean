import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.BuSupport
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.CdiffBf
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.CdiffBu
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.ChInv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.ChMulPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.DhyKv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.GchInv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.HasCompactSupportBf
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.IsCompactTsupportBu
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.KerBf
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.NormBas
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.NormCofLe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.NormMainSq

/-!
# A Biot–Savart field of infinite energy: `BS_bf_lower`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `BS_bf_lower`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

/-- **The lower bound.** -/
lemma BS_bf_lower : ∃ κ : ℝ, 0 < κ ∧ ∀ (i : Fin 3) (y : H3), 8 ≤ ch y → hy y i ^ 2 ≤ (ch y ^ 2 - 1) / 2 → κ / ch y ≤ ‖BS (bf i) y‖ := by
  have cb := (cdiff_bu 1).continuous
  have hI : 0 < ∫ p, bu p ∂vol := by
    haveI := vol_isOpenPos
    refine (integral_pos_iff_support_of_nonneg (fun p => smoothTransition.nonneg _) (cb.integrable_of_hasCompactSupport isCompact_tsupport_bu)).2 ?_
    refine (cb.isOpen_support).measure_pos vol ⟨1, ?_⟩
    rw [Function.mem_support, bu, ch_one]
    exact (smoothTransition.pos_of_pos (by norm_num)).ne'
  refine ⟨1 / (4 * π) * ((∫ p, bu p ∂vol) / 36), by positivity, fun i y hy8 hyi => ?_⟩
  have hC := ch_pos y
  set w : H3 → ℝ := fun x => kp (ch x) * bu (y * x) with hw
  set M := cross (hy y⁻¹) (dhy y⁻¹ (bas i)) with hM
  set E : H3 → T3 := fun x => cross (dhy y⁻¹ (hy (y * x))) (dhy y⁻¹ (dhy (y * x) (kv i (y * x)))) with hE
  have bu0 : ∀ p, 0 ≤ bu p := fun p => smoothTransition.nonneg _
  -- on the support
  have sup : ∀ x, bu (y * x) ≠ 0 → 2 ≤ ch x ∧ ch x ≤ 3 * ch y ∧ ‖E x‖ ≤ ch y / 8 := fun x hx => by
    have h1 := bu_support hx
    have h2 := one_le_ch (y * x)
    have h3 := ch_inv_le y x
    have h0 := ch_pos x
    rw [ch_inv] at h3
    have hP : ‖hy (y * x)‖ ≤ 1 / 32 := by
      refine abs_le_of_sq_le_sq' ?_ (by norm_num) |>.2
      rw [norm_hy_sq]; nlinarith
    have hPi : |hy (y * x) i| ≤ 1 / 32 := (PiLp.norm_apply_le (hy (y * x)) i).trans hP
    have hN : ‖gch y⁻¹‖ ≤ ch y := by
      refine abs_le_of_sq_le_sq' ?_ hC.le |>.2
      rw [norm_gch, norm_hy_sq, ch_inv]; linarith
    refine ⟨by nlinarith, ?_, ?_⟩
    · have h4 := ch_mul' y⁻¹ (y * x)
      rw [inv_mul_cancel_left, ch_inv] at h4
      have h5 := (le_abs_self _).trans (abs_real_inner_le_norm (gch y⁻¹) (hy (y * x)))
      have h6 : ‖gch y⁻¹‖ * ‖hy (y * x)‖ ≤ ch y * (1 / 32) := mul_le_mul hN hP (norm_nonneg _) hC.le
      nlinarith
    · have hQ : ‖dhy (y * x) (kv i (y * x))‖ ≤ 2 := by
        rw [dhy_kv, norm_smul, norm_inv, Real.norm_of_nonneg (ch_pos _).le]
        have h4 : ‖bas i + hy (y * x) i • hy (y * x)‖ ≤ 2 := by
          refine (norm_add_le _ _).trans ?_
          rw [norm_bas, norm_smul, Real.norm_eq_abs]
          have := mul_le_mul hPi hP (norm_nonneg _) (by norm_num)
          linarith
        exact (mul_le_of_le_one_left (norm_nonneg _) (inv_le_one_of_one_le₀ h2)).trans h4
      refine (norm_cof_le _ _ _).trans ?_
      rw [ch_inv]
      calc _ ≤ 2 * ch y * (1 / 32 * 2) := by gcongr
        _ = _ := by ring
  have w1 : ∀ x, 0 ≤ w x ∧ w x ≤ 2 * bu (y * x) ∧ bu (y * x) / (9 * ch y ^ 2) ≤ w x := fun x => by
    by_cases hx : bu (y * x) = 0
    · simp [hw, hx]
    obtain ⟨h1, h2, -⟩ := sup x hx
    have h0 := ch_pos x
    obtain ⟨q1, q2⟩ := kq_le h1
    have hk : kp (ch x) = ch x ^ 3 * kq (ch x) / ch x ^ 2 := by rw [kp]; field_simp
    have h4 : 4 / ch x ^ 2 ≤ 1 := by rw [div_le_one (by positivity)]; nlinarith
    have h5 : 1 / ch x ^ 2 ≤ kp (ch x) := by rw [hk]; gcongr
    have h6 : kp (ch x) ≤ 2 := by
      rw [hk, div_le_iff₀ (by positivity)]; nlinarith
    have h7 : 1 / (9 * ch y ^ 2) ≤ 1 / ch x ^ 2 := one_div_le_one_div_of_le (by positivity) (by nlinarith)
    refine ⟨mul_nonneg (le_trans (by positivity) h5) (bu0 _), mul_le_mul_of_nonneg_right h6 (bu0 _), ?_⟩
    rw [div_eq_mul_one_div, mul_comm]
    exact mul_le_mul_of_nonneg_right (h7.trans h5) (bu0 _)
  have cby : Continuous fun x => bu (y * x) := cb.comp (continuous_const.mul continuous_id)
  have ib : Integrable (fun x => bu (y * x)) vol := cby.integrable_of_hasCompactSupport (isCompact_tsupport_mul isCompact_tsupport_bu y)
  have iw : Integrable w vol := (ib.const_mul 2).mono' ((aesm_of_continuousOn continuousOn_kp).mul cby.aestronglyMeasurable)
    (Eventually.of_forall fun x => by rw [Real.norm_of_nonneg (w1 x).1]; exact (w1 x).2.1)
  have hs := hasCompactSupport_bf i
  have i1 := integrable_apply locallyIntegrable_kerL ((cdiff_bf 1 i).hasFlow y).cont (isCompact_tsupport_mul hs y)
  have e1 : ∀ x, kerL x (bf i (y * x)) = w x • M + w x • E x := fun x => by rw [kerL_apply, ker_bf]
  have iE : Integrable (fun x => w x • E x) vol :=
    (i1.sub (iw.smul_const M)).congr (Eventually.of_forall fun x => by simp only [Pi.sub_apply, e1, add_sub_cancel_left])
  have e2 : BS (bf i) y = (1 / (4 * π)) • ((∫ x, w x ∂vol) • M + ∫ x, w x • E x ∂vol) := by
    rw [BS_eq]; beta_reduce; rw [H3.conv, ← integral_smul_const, ← integral_add (iw.smul_const M) iE]
    simp only [e1]
  have s0 : 0 ≤ ∫ x, w x ∂vol := integral_nonneg fun x => (w1 x).1
  have s1 : (∫ p, bu p ∂vol) / (9 * ch y ^ 2) ≤ ∫ x, w x ∂vol := by
    rw [← integral_mul_left_eq_self bu y, ← MeasureTheory.integral_div]
    exact integral_mono (ib.div_const _) iw fun x => (w1 x).2.2
  have b1 : ‖∫ x, w x • E x ∂vol‖ ≤ (∫ x, w x ∂vol) * (ch y / 8) := by
    rw [← integral_mul_const]
    refine norm_integral_le_of_norm_le (iw.mul_const _) (Eventually.of_forall fun x => ?_)
    rw [norm_smul, Real.norm_of_nonneg (w1 x).1]
    by_cases hx : bu (y * x) = 0
    · simp [hw, hx]
    · exact mul_le_mul_of_nonneg_left (sup x hx).2.2 (w1 x).1
  have b2 : ch y / 2 ≤ ‖M‖ := by
    refine abs_le_of_sq_le_sq' ?_ (norm_nonneg _) |>.2
    have : (inner ℝ (gch y⁻¹) (bas i) : ℝ) = -hy y i := by
      rw [gch_inv, inner_neg_left, inner3]; fin_cases i <;> simp [bas_apply]
    rw [hM, norm_main_sq _ _ (norm_bas i), ch_inv, this]
    nlinarith
  have b3 : (∫ x, w x ∂vol) * (ch y / 2) - (∫ x, w x ∂vol) * (ch y / 8) ≤ ‖(∫ x, w x ∂vol) • M + ∫ x, w x • E x ∂vol‖ := by
    have h1 := norm_sub_le ((∫ x, w x ∂vol) • M + ∫ x, w x • E x ∂vol) (∫ x, w x • E x ∂vol)
    rw [add_sub_cancel_right, norm_smul, Real.norm_of_nonneg s0] at h1
    have h2 := mul_le_mul_of_nonneg_left b2 s0
    linarith
  rw [e2, norm_smul, Real.norm_of_nonneg (by positivity), mul_div_assoc]
  refine mul_le_mul_of_nonneg_left (le_trans ?_ b3) (by positivity)
  calc _ = (∫ p, bu p ∂vol) / (9 * ch y ^ 2) * (ch y / 4) := by field_simp; norm_num
    _ ≤ (∫ x, w x ∂vol) * (ch y / 4) := by gcongr
    _ ≤ _ := by nlinarith [mul_nonneg s0 hC.le]

end QOU.FluidDynamics.H3
