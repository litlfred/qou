import QOU.Transcendental.MathlibExt.PowerStateIntegral.Coef2Comp
import QOU.Transcendental.MathlibExt.PowerStateIntegral.DslopeExpJet
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PochInfJet
import QOU.Transcendental.MathlibExt.PowerStateIntegral.Coef2Mul
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStatePole.StatePole

/-!
# The Taylor coefficients of the regularised function

One step of `PowerStateIntegral.lean`.

Near `0` it is a quotient of two infinite products and `(eˣ − 1)/x`.

Archimedean step: T3 regExtension_jet
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add)
open MathlibExt.QPochhammerTheta (qPochInf)

/-- The value of `w φ_b(w)` at `w = 0`. -/
theorem regExtension_jet {b : ℂ} (hb : 0 < b.re) (hi : 0 < b.im) :
    AnalyticAt ℂ (regExtension b) 0 ∧
    regExtension b 0 = -(qPochInf (e (-1 / b ^ 2)) (e (-1 / b ^ 2)) /
      (qPochInf (e (b ^ 2)) (e (b ^ 2)) * (2 * Real.pi * I * b))) ∧ regExtension b 0 ≠ 0 ∧
    deriv (regExtension b) 0 = regExtension b 0 * (2 * Real.pi * I) *
      (b * lamOneInf (e (b ^ 2)) - b⁻¹ * lamOneInf (e (-1 / b ^ 2)) - b / 2) ∧
    coef2 (regExtension b) = regExtension b 0 * (2 * Real.pi * I) ^ 2 *
      ((b * lamOneInf (e (b ^ 2)) - b⁻¹ * lamOneInf (e (-1 / b ^ 2)) - b / 2) ^ 2 +
        (b ^ 2 * lamTwoInf (e (b ^ 2)) - b⁻¹ ^ 2 * lamTwoInf (e (-1 / b ^ 2)) - b ^ 2 / 12)) / 2 := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have hn : nome b = e (b ^ 2) := by unfold nome e; rw [sq]
  have hd : dualNome b = e (-1 / b ^ 2) := by
    unfold dualNome e; congr 1; field_simp
  have hq : ‖e (b ^ 2)‖ < 1 := hn ▸ norm_nome_lt_one hb hi
  have hq' : ‖e (-1 / b ^ 2)‖ < 1 := hd ▸ norm_dualNome_lt_one hb hi
  have hP : qPochInf (e (b ^ 2)) (e (b ^ 2)) ≠ 0 := MathlibExt.QEulerSeries.pochInf_ne_zero hq hq
  have hP' : qPochInf (e (-1 / b ^ 2)) (e (-1 / b ^ 2)) ≠ 0 :=
    MathlibExt.QEulerSeries.pochInf_ne_zero hq' hq'
  have ra : AnalyticAt ℂ (regExtension b) 0 :=
    AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => regExtension p.1 p.2) (f := fun w => (b, w))
      (regExtension_analyticAt hb (by simpa using hb) (by simpa using hbi))
      (analyticAt_const.prod analyticAt_id)
  obtain ⟨K, hK⟩ : ∃ K : ℂ, K = 2 * Real.pi * I := ⟨_, rfl⟩
  have K0 : K ≠ 0 := hK ▸ two_pi_I_ne_zero
  -- the product formula near `0`
  have hR : ∀ᶠ w in 𝓝 (0 : ℂ), regExtension b w * (qPochInf (e (b ^ 2) * exp (K * b * w)) (e (b ^ 2)) *
      dslope exp 0 (K * b * w)) = -(K * b)⁻¹ * qPochInf (e (-1 / b ^ 2) * exp (K * b⁻¹ * w)) (e (-1 / b ^ 2)) := by
    have c : ContinuousAt (fun w => ‖e (b ^ 2) * e (b * w)‖) 0 := by unfold e; fun_prop
    have c' : ∀ᶠ w in 𝓝 (0 : ℂ), |w.re| < b⁻¹.re :=
      (show ContinuousAt (fun w : ℂ => |w.re|) 0 by fun_prop).eventually_lt continuousAt_const (by simpa using hbi)
    filter_upwards [c.eventually (gt_mem_nhds (by simpa [e] using hq : _ < (1 : ℝ))), c'] with w hw hw'
    have m1 : expMul b (w + b) = e (b ^ 2) * e (b * w) := by
      rw [← e_add]; unfold expMul e; congr 1; ring
    have m2 : expMul b⁻¹ (w + b) = e (w / b) := by
      have : e (w / b) = e (w / b + 1) := by
        rw [e_add, QOU.QCalculus.GaroufalidisWheelerSlash.e_one, mul_one]
      rw [this]; unfold expMul e; congr 1; field_simp
    have n1 := MathlibExt.QEulerSeries.pochInf_ne_zero hq hw
    have n2 := dslope_ne_zero hb hw'
    rw [regExtension, extension_eq_div hb hi (by rw [m1, hn]; exact n1), m1, m2, hn, hd]
    have x1 : exp (K * b * w) = e (b * w) := by unfold e; rw [hK]; congr 1; ring
    have x2 : exp (K * b⁻¹ * w) = e (w / b) := by unfold e; rw [hK]; congr 1; ring
    rw [x1, x2, hK]
    have t := two_pi_I_ne_zero
    rw [← hK] at n2 t ⊢
    change MathlibExt.QEulerSeries.pochInf _ _ ≠ 0 at n1
    change _ / MathlibExt.QEulerSeries.pochInf _ _ * _ * (MathlibExt.QEulerSeries.pochInf _ _ * _) = _
    generalize dslope exp 0 _ = D at n2 ⊢
    generalize MathlibExt.QEulerSeries.pochInf _ (e (b ^ 2)) = Q at n1 ⊢
    field_simp
  obtain ⟨p1, p2, p3⟩ := pochInf_jet hq
  obtain ⟨p1', p2', p3'⟩ := pochInf_jet hq'
  obtain ⟨s1, s2, s3⟩ := coef2_comp_mul (K * b) p1
  obtain ⟨s1', s2', s3'⟩ := coef2_comp_mul (K * b⁻¹) p1'
  obtain ⟨d1, d0, d2, d3⟩ := dslope_exp_jet
  obtain ⟨t1, t2, t3⟩ := coef2_comp_mul (K * b) d1
  have R0 := hR.self_of_nhds
  have R1 := (EventuallyEq.deriv_eq hR)
  have R2 : coef2 (fun w => regExtension b w * (qPochInf (e (b ^ 2) * exp (K * b * w)) (e (b ^ 2)) *
      dslope exp 0 (K * b * w))) = coef2 fun w => -(K * b)⁻¹ *
        qPochInf (e (-1 / b ^ 2) * exp (K * b⁻¹ * w)) (e (-1 / b ^ 2)) := by
    unfold coef2; rw [(EventuallyEq.deriv hR).deriv_eq]
  rw [deriv_fun_mul ra.differentiableAt (s1.fun_mul t1).differentiableAt, deriv_fun_mul s1.differentiableAt
    t1.differentiableAt, deriv_const_mul _ s1'.differentiableAt, s2, t2, s2', p2, p2', d2] at R1
  rw [coef2_mul ra (s1.fun_mul t1), coef2_mul s1 t1, deriv_fun_mul s1.differentiableAt
    t1.differentiableAt, coef2_mul analyticAt_const s1', s2, t2, s3, t3, s3', p2, p3, p3', d2, d3] at R2
  simp only [mul_zero, exp_zero, mul_one, d0, deriv_const, zero_mul, add_zero] at R0 R1 R2
  have cz : ∀ c : ℂ, coef2 (fun _ => c) = 0 := fun c => by simp [coef2]
  rw [cz] at R2
  refine ⟨ra, ?_⟩
  rw [← hK]
  generalize regExtension b 0 = r0 at *
  generalize deriv (regExtension b) 0 = r1 at *
  generalize coef2 (regExtension b) = r2 at *
  generalize lamOneInf (e (b ^ 2)) = L1 at *
  generalize lamTwoInf (e (b ^ 2)) = L2 at *
  generalize lamOneInf (e (-1 / b ^ 2)) = M1 at *
  generalize lamTwoInf (e (-1 / b ^ 2)) = M2 at *
  generalize qPochInf (e (b ^ 2)) (e (b ^ 2)) = P at *
  generalize qPochInf (e (-1 / b ^ 2)) (e (-1 / b ^ 2)) = P' at *
  have e0 : r0 = -(P' / (P * (K * b))) := by
    refine mul_right_cancel₀ hP (R0.trans ?_)
    field_simp
  have PQ : P' = -(r0 * P * (K * b)) := by rw [e0]; field_simp
  have e1 : r1 = r0 * K * (b * L1 - b⁻¹ * M1 - b / 2) := by
    refine mul_right_cancel₀ hP ?_
    rw [PQ] at R1
    field_simp at R1 ⊢
    linear_combination R1
  refine ⟨e0, ?_, e1, ?_⟩
  · rw [e0]; exact neg_ne_zero.2 (div_ne_zero hP' (mul_ne_zero hP (mul_ne_zero K0 hb0)))
  · refine mul_right_cancel₀ hP ?_
    rw [PQ, e1] at R2
    field_simp at R2 ⊢
    linear_combination 4 * R2

end Complex.Faddeev
