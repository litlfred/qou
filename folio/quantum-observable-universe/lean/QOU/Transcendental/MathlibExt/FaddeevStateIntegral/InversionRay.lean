import QOU.Transcendental.MathlibExt.FaddeevStateIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevStateIntegral.InversionProducts
import QOU.Transcendental.MathlibExt.FaddeevStateIntegral.InversionCube

/-!
# `FaddeevStateIntegral`, step 3 of 4: `inversion_ray`

One archimedean step per module; the overview is in `FaddeevStateIntegral.lean`.

Archimedean step: T2 inversion_ray
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)
open MathlibExt.JacobiTripleProductAnalytic (jacobiTripleProduct)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)


variable {b w : ℂ}

/-- The inversion relation on the rays `w = sQ`, `0 < s < 1`. -/
theorem inversion_ray (hb : 0 < b.re) {s : ℝ} (h0 : 0 < s) (h1 : s < 1) :
    extension b (s * (b + b⁻¹)) * extension b (b + b⁻¹ - s * (b + b⁻¹)) =
      gauss b (s * (b + b⁻¹)) := by
  have hre : ∀ c : ℂ, 0 < c.re → 0 < (c + c⁻¹).re := fun c hc => by
    have hc0 : c ≠ 0 := by rintro rfl; simp at hc
    rw [add_re, inv_re]; have := normSq_pos.2 hc0; positivity
  have hne : ∀ c : ℂ, 0 < c.re → ∀ r : ℝ, 0 < r → ∀ m n : ℕ,
      (r * (c + c⁻¹)) * c ≠ -(m + n * (c * c)) := fun c hc r hr m n h => by
    have hc0 : c ≠ 0 := by rintro rfl; simp at hc
    have h2 : (r * (c + c⁻¹)) = -(m * c⁻¹ + n * c) := by
      field_simp at h ⊢; linear_combination h
    have h3 := congrArg re h2
    rw [re_ofReal_mul] at h3
    have h4 : 0 < c⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hc0; positivity
    have h5 : (-(m * c⁻¹ + n * c)).re = -(m * c⁻¹.re + n * c.re) := by simp
    rw [h5] at h3
    have := mul_pos hr (hre c hc)
    have : 0 ≤ m * c⁻¹.re + n * c.re := by positivity
    linarith
  let U : Set ℂ := {c | 0 < c.re}
  have hU : IsOpen U := isOpen_lt continuous_const continuous_re
  have hUc : Convex ℝ U := convex_halfSpace_re_gt 0
  let f : ℂ → ℂ := fun c => extension c (s * (c + c⁻¹)) * extension c ((1 - s : ℝ) * (c + c⁻¹)) /
    gauss c (s * (c + c⁻¹))
  have hfa : ∀ c ∈ U, AnalyticAt ℂ f c := by
    intro c hc
    have hc0 : c ≠ 0 := by rintro rfl; simp [U] at hc
    have i1 : AnalyticAt ℂ (fun c : ℂ => c + c⁻¹) c := analyticAt_id.add (analyticAt_id.inv hc0)
    have hx : ∀ r : ℝ, 0 < r → AnalyticAt ℂ (fun c => extension c (r * (c + c⁻¹))) c :=
      fun r hr => AnalyticAt.comp' (g := fun p : ℂ × ℂ => extension p.2 p.1)
        (f := fun c : ℂ => (r * (c + c⁻¹), c)) (analyticAt_extension hc (hne c hc r hr))
        ((analyticAt_const.mul i1).prod analyticAt_id)
    have hg : AnalyticAt ℂ (fun c => gauss c (s * (c + c⁻¹))) c := by
      unfold gauss
      have hw := (analyticAt_const (v := (s : ℂ))).mul i1
      exact (analyticAt_const.mul (((hw.pow 2).sub (i1.mul hw)).add
        ((((analyticAt_id.pow 2).add ((analyticAt_id.inv hc0).pow 2)).add
          analyticAt_const).div (analyticAt_const (v := (6 : ℂ))) (by norm_num)))).cexp
    exact ((hx s h0).mul (hx (1 - s) (by linarith))).div hg (exp_ne_zero _)
  have hsub : ∀ c : ℂ, ((1 - s : ℝ) : ℂ) * (c + c⁻¹) = c + c⁻¹ - s * (c + c⁻¹) := fun c => by
    push_cast; ring
  have small : ∀ c : ℂ, 0 < c.re → 0 < c.im → ∀ r : ℝ, 0 < r → ‖e (c * (r * (c + c⁻¹)))‖ < 1 := by
    intro c hc hi r hr
    have hc0 : c ≠ 0 := by rintro rfl; simp at hc
    unfold e
    rw [norm_exp, Real.exp_lt_one_iff, show c * (r * (c + c⁻¹)) = r * (c * c + 1) by field_simp]
    have : (2 * Real.pi * I * (r * (c * c + 1))).re = -(4 * Real.pi * r * (c.re * c.im)) := by
      simp; ring
    rw [this]; have := Real.pi_pos; have := mul_pos hc hi
    have : 0 < 4 * Real.pi * r * (c.re * c.im) := by positivity
    linarith
  have cube : ∀ c, 0 < c.re → 0 < c.im → f c ^ 3 = 1 := by
    intro c hc hi
    have h := inversion_cube hc hi (small c hc hi s h0)
      (hsub c ▸ small c hc hi (1 - s) (by linarith))
    simp only [f, hsub]
    rw [div_pow, h, div_self (pow_ne_zero 3 (show gauss c (s * (c + c⁻¹)) ≠ 0 from exp_ne_zero _))]
  -- the base point `b² = i`
  let β : ℂ := exp (Real.pi / 4 * I)
  have hβ2 : β ^ 2 = I := by
    refine Eq.trans ?_ exp_pi_div_two_mul_I
    simp only [β]; rw [← exp_nat_mul]; congr 1; push_cast; ring
  have hβr : 0 < β.re := by
    simp only [β]
    rw [show (Real.pi / 4 * I : ℂ) = ((Real.pi / 4 : ℝ) : ℂ) * I by push_cast; ring, exp_ofReal_mul_I_re]
    exact Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩
  have hβi : 0 < β.im := by
    simp only [β]
    rw [show (Real.pi / 4 * I : ℂ) = ((Real.pi / 4 : ℝ) : ℂ) * I by push_cast; ring, exp_ofReal_mul_I_im]
    exact Real.sin_pos_of_pos_of_lt_pi (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])
  have hf3 : ∀ c ∈ U, f c ^ 3 = 1 := by
    have hA : AnalyticOnNhd ℂ (fun c => f c ^ 3) U := fun c hc => (hfa c hc).pow 3
    refine hA.eqOn_of_preconnected_of_eventuallyEq (g := fun _ => 1) (fun _ _ => analyticAt_const)
      hUc.isPreconnected (show β ∈ U from hβr) ?_
    filter_upwards [hU.mem_nhds hβr, (isOpen_lt continuous_const continuous_im).mem_nhds hβi]
      with c h1 h2 using cube c h1 h2
  have hder : ∀ c ∈ U, deriv f c = 0 := by
    intro c hc
    have hd := (hfa c hc).differentiableAt.hasDerivAt
    have h3 := hd.pow 3
    have h4 : HasDerivAt (fun c => f c ^ 3) 0 c :=
      (hasDerivAt_const c (1 : ℂ)).congr_of_eventuallyEq
        (eventually_of_mem (hU.mem_nhds hc) hf3)
    have h5 := h3.unique h4
    have h6 : f c ≠ 0 := fun h => by have := hf3 c hc; rw [h] at this; norm_num at this
    simpa [h6] using h5
  have hconst : f b = f β := by
    refine hU.is_const_of_deriv_eq_zero hUc.isPreconnected
      (fun c hc => (hfa c hc).differentiableAt.differentiableWithinAt) hder hb hβr
  have hval : f β = 1 := by
    have h := inversion_products hβr hβi (small β hβr hβi s h0)
      (hsub β ▸ small β hβr hβi (1 - s) (by linarith))
    have hβ0 : β ≠ 0 := exp_ne_zero _
    have hII : (-1 : ℂ) / I = I := by rw [div_eq_iff I_ne_zero, I_mul_I]
    have hinv : β⁻¹ ^ 2 = -I := by rw [inv_pow, hβ2, inv_I]
    have hq : ‖e I‖ < 1 := by
      unfold e; rw [norm_exp, Real.exp_lt_one_iff]; simp; exact Real.pi_pos
    have hP : qPochInf (e I) (e I) ≠ 0 := MathlibExt.QEulerSeries.pochInf_ne_zero hq hq
    rw [hβ2, hII] at h
    have h' := mul_right_cancel₀ hP h
    simp only [f, hsub]
    have hg0 : ∀ v, gauss β v ≠ 0 := fun v => exp_ne_zero _
    rw [h', div_eq_one_iff_eq (hg0 _)]
    rw [show -I * I = 1 by rw [neg_mul, I_mul_I, neg_neg], one_cpow, one_mul]
    have ei : ∀ x, e (-x) = (e x)⁻¹ := fun x =>
      eq_inv_of_mul_eq_one_left (by rw [← e_add, neg_add_cancel]; simp [e])
    rw [← ei, neg_mul, ← e_add]
    generalize hv : (s : ℂ) * (β + β⁻¹) = v
    unfold gauss e
    rw [← neg_one_mul, ← exp_pi_mul_I, ← exp_add, hβ2, hinv]
    congr 1
    have hb1 : β⁻¹ = -I * β := by
      rw [inv_eq_iff_eq_inv, mul_inv, inv_neg, inv_I, neg_neg, eq_mul_inv_iff_mul_eq₀ hβ0, ← sq, hβ2]
    have hsq : (β * v + (I - 1) / 2) ^ 2 / (2 * I) = v ^ 2 / 2 + β * v * (1 + I) / 2 - 1 / 4 := by
      rw [div_eq_iff (mul_ne_zero two_ne_zero I_ne_zero)]
      linear_combination v ^ 2 * hβ2 + (1 / 4 - β * v) * I_sq
    rw [hb1, hsq]
    ring
  have hfb := hconst.trans hval
  have hg0 : gauss b (s * (b + b⁻¹)) ≠ 0 := exp_ne_zero _
  simp only [f, hsub] at hfb
  exact (div_eq_one_iff_eq hg0).1 hfb

end Complex.Faddeev
