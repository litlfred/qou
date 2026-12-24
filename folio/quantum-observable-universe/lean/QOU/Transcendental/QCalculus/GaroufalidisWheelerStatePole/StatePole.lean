import QOU.Transcendental.QCalculus.GaroufalidisWheelerStatePole.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStatePole.HasDerivAtPochInf
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStatePole.HasDerivAtDslopeExp

/-!
# `GaroufalidisWheelerStatePole`, step 3 of 5: `state_pole`

One archimedean step per module; the overview is in `GaroufalidisWheelerStatePole.lean`.

Archimedean step: T2 state_pole
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

/-- **The residue at `w = 0`.** -/
theorem state_pole {b : ℂ} (hb : 0 < b.re) (hi : 0 < b.im) (ζ : ℂ) :
    2 * Real.pi * deriv (stateNumer b ζ) 0 = kap b * lam (ζ * b) (b ^ 2) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hn : nome b = e (b ^ 2) := by unfold nome e; rw [sq]
  have hd : dualNome b = e (-1 / b ^ 2) := by
    unfold dualNome e; congr 1; field_simp
  have hq : ‖e (b ^ 2)‖ < 1 := hn ▸ norm_nome_lt_one hb hi
  have hq' : ‖e (-1 / b ^ 2)‖ < 1 := hd ▸ norm_dualNome_lt_one hb hi
  have hP : qPochInf (e (b ^ 2)) (e (b ^ 2)) ≠ 0 := MathlibExt.QEulerSeries.pochInf_ne_zero hq hq
  have hP' : qPochInf (e (-1 / b ^ 2)) (e (-1 / b ^ 2)) ≠ 0 :=
    MathlibExt.QEulerSeries.pochInf_ne_zero hq' hq'
  have dq := hasDerivAt_pochInf hq
  have dq' := hasDerivAt_pochInf hq'
  have hE : E1 (e (b ^ 2)) = 1 - 4 * ∑' j : ℕ, e (b ^ 2) ^ (j + 1) / (1 - e (b ^ 2) ^ (j + 1)) := rfl
  have hE' : E1 (e (-1 / b ^ 2)) =
    1 - 4 * ∑' j : ℕ, e (-1 / b ^ 2) ^ (j + 1) / (1 - e (-1 / b ^ 2) ^ (j + 1)) := rfl
  -- the product formula near `0`
  have hR : regExtension b =ᶠ[𝓝 0] fun w =>
      qPochInf (e (-1 / b ^ 2) * e (w / b)) (e (-1 / b ^ 2)) /
        qPochInf (e (b ^ 2) * e (b * w)) (e (b ^ 2)) *
        (-(2 * Real.pi * I * b) * dslope exp 0 (2 * Real.pi * I * b * w))⁻¹ := by
    have c : ContinuousAt (fun w => ‖e (b ^ 2) * e (b * w)‖) 0 := by unfold e; fun_prop
    filter_upwards [c.eventually (gt_mem_nhds (by simpa [e] using hq : _ < (1 : ℝ)))] with w hw
    have m1 : expMul b (w + b) = e (b ^ 2) * e (b * w) := by
      rw [← e_add]; unfold expMul e; congr 1; ring
    have m2 : expMul b⁻¹ (w + b) = e (w / b) := by
      have : e (w / b) = e (w / b + 1) := by
        rw [e_add, QOU.QCalculus.GaroufalidisWheelerSlash.e_one, mul_one]
      rw [this]; unfold expMul e; congr 1; field_simp
    rw [regExtension, extension_eq_div hb hi (by
      rw [m1, hn]; exact MathlibExt.QEulerSeries.pochInf_ne_zero hq hw), m1, m2, hn, hd]
  have e0 : e 0 = 1 := by simp [e]
  have de : ∀ c : ℂ, HasDerivAt (fun w => e (c * w)) (2 * Real.pi * I * c) 0 := fun c => by
    have := (((hasDerivAt_id (0 : ℂ)).const_mul c).const_mul (2 * Real.pi * I)).cexp
    simpa [e] using this
  have d1 : HasDerivAt (fun w => qPochInf (e (-1 / b ^ 2) * e (w / b)) (e (-1 / b ^ 2)))
      (-qPochInf (e (-1 / b ^ 2)) (e (-1 / b ^ 2)) * ((1 - E1 (e (-1 / b ^ 2))) / 4) *
        (2 * Real.pi * I * b⁻¹)) 0 := by
    have h1 : HasDerivAt (fun w => e (w / b)) (2 * Real.pi * I * b⁻¹) 0 := by
      simpa only [div_eq_mul_inv, mul_comm] using de b⁻¹
    have := HasDerivAt.comp (0 : ℂ) (h₂ := fun x => qPochInf (e (-1 / b ^ 2) * x) (e (-1 / b ^ 2)))
      (by simpa only [zero_div, e0] using dq') h1
    refine this.congr_deriv ?_
    rw [hE']; ring
  have d2 : HasDerivAt (fun w => qPochInf (e (b ^ 2) * e (b * w)) (e (b ^ 2)))
      (-qPochInf (e (b ^ 2)) (e (b ^ 2)) * ((1 - E1 (e (b ^ 2))) / 4) * (2 * Real.pi * I * b)) 0 := by
    have := HasDerivAt.comp (0 : ℂ) (h₂ := fun x => qPochInf (e (b ^ 2) * x) (e (b ^ 2)))
      (by simpa only [mul_zero, e0] using dq) (de b)
    refine this.congr_deriv ?_
    rw [hE]; ring
  have s0 : dslope exp 0 0 = 1 := by rw [dslope_same, Complex.deriv_exp, exp_zero]
  have d3 : HasDerivAt (fun w => -(2 * Real.pi * I * b) * dslope exp 0 (2 * Real.pi * I * b * w))
      (-(2 * Real.pi * I * b) * (1 / 2 * (2 * Real.pi * I * b))) 0 := by
    have h1 : HasDerivAt (fun w : ℂ => 2 * Real.pi * I * b * w) (2 * Real.pi * I * b) 0 := by
      simpa using (hasDerivAt_id (0 : ℂ)).const_mul (2 * Real.pi * I * b)
    exact (HasDerivAt.comp (0 : ℂ) (h₂ := dslope exp 0)
      (by simpa only [mul_zero] using hasDerivAt_dslope_exp) h1).const_mul _
  have hpi : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have hc : -(2 * Real.pi * I * b) ≠ 0 := neg_ne_zero.2 (mul_ne_zero two_pi_I_ne_zero hb0)
  have z2 : qPochInf (e (b ^ 2) * e (b * 0)) (e (b ^ 2)) ≠ 0 := by
    rw [mul_zero, e0, mul_one]; exact hP
  have z3 : -(2 * Real.pi * I * b) * dslope exp 0 (2 * Real.pi * I * b * 0) ≠ 0 := by
    rw [mul_zero, s0, mul_one]; exact hc
  have dR := (((d1.div d2 z2).mul (d3.inv z3)).congr_of_eventuallyEq hR).deriv
  have R0 := hR.self_of_nhds
  have x0 : extension b b = qPochInf (e (-1 / b ^ 2)) (e (-1 / b ^ 2)) /
      qPochInf (e (b ^ 2)) (e (b ^ 2)) := by
    have m1 : expMul b b = e (b ^ 2) := by unfold expMul e; congr 1; ring
    have m2 : expMul b⁻¹ b = 1 := by
      rw [← QOU.QCalculus.GaroufalidisWheelerSlash.e_one]; unfold expMul e; congr 1; field_simp
    rw [extension_eq_div hb hi (by rw [m1, hn]; exact hP), m1, m2, hn, hd, mul_one]
  rw [deriv_stateNumer hb, R0, dR, kap, x0, lam]
  simp only [Pi.div_apply, Pi.inv_apply, mul_zero, zero_div, e0, mul_one, s0]
  generalize qPochInf (e (-1 / b ^ 2)) (e (-1 / b ^ 2)) = P' at hP' ⊢
  generalize qPochInf (e (b ^ 2)) (e (b ^ 2)) = P at hP ⊢
  generalize E1 (e (-1 / b ^ 2)) = X'
  generalize E1 (e (b ^ 2)) = X
  have hI : I ≠ 0 := I_ne_zero
  field_simp
  ring_nf
  simp only [I_sq]
  ring

end QOU.QCalculus.GaroufalidisWheelerFigureEight
