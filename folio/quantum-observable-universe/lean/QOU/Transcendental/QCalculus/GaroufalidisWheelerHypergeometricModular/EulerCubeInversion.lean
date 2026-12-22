import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion
import QOU.Transcendental.MathlibExt.JacobiTripleProductAnalytic
import QOU.Transcendental.MathlibExt.QGamma.DifferentiablePochInf

/-!
# `GaroufalidisWheelerHypergeometricModular`, step 1 of 3: `euler_cube_S`

-- Ref: [garoufalidis-wheeler-modular] §3, eq. (18); §2.1, eq. (46).

By the Jacobi triple product `θ(e(x); q) = (1 − e(−x)) · (q e(x); q)_∞ (q e(−x); q)_∞ (q; q)_∞`, so
`θ` vanishes at `x = 0` with derivative `2πi (q; q)_∞³`. Differentiating the inversion law of `θ`
at `x = 0` gives the inversion law of `(q; q)_∞³`, of weight `3/2`.

Archimedean step: T3 euler_cube_S
-/

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometric

open MathlibExt.QPochhammerTheta QOU.QCalculus.GaroufalidisWheelerSlash Complex
open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)

noncomputable section

/-- **`(q; q)_∞³` under `τ ↦ −1/τ`**, with the same automorphy factors as `th_S`. -/
theorem euler_cube_S {τ : ℂ} (hτ : 0 < τ.im) :
    qPochInf (e (-1 / τ)) (e (-1 / τ)) ^ 3 =
      τ * ((-I * τ) ^ (1 / 2 : ℂ) * e (((τ - 1) / 2) ^ 2 / (2 * τ))) *
        qPochInf (e τ) (e τ) ^ 3 := by
  have hτ0 : τ ≠ 0 := fun h => by simp [h] at hτ
  have he : ∀ x : ℂ, HasDerivAt e (2 * Real.pi * I * e x) x := fun x => by
    have h := ((hasDerivAt_id x).const_mul (2 * (Real.pi : ℂ) * I)).cexp
    refine (h.congr_deriv ?_ : HasDerivAt e _ x)
    simp [e, mul_comm]
  have e0 : e 0 = 1 := by simp [e]
  have hnorm : ∀ σ : ℂ, 0 < σ.im → ‖e σ‖ < 1 := by
    intro σ hσ
    unfold e; rw [Complex.norm_exp, Real.exp_lt_one_iff]
    have : (2 * Real.pi * I * σ).re = -(2 * Real.pi * σ.im) := by simp
    rw [this]; have := Real.pi_pos; nlinarith [mul_pos this hσ]
  -- the derivative of `θ` at its zero
  have hder : ∀ σ : ℂ, 0 < σ.im →
      HasDerivAt (fun x => th x σ) (2 * Real.pi * I * qPochInf (e σ) (e σ) ^ 3) 0 := by
    intro σ hσ
    have hq := hnorm σ hσ
    have hd : Differentiable ℂ fun x => qPochInf x (e σ) :=
      MathlibExt.QGamma.differentiable_pochInf hq
    have hfac : (fun x => th x σ) = fun x => (1 - e (-x)) *
        (qPochInf (e σ * e x) (e σ) * qPochInf (e (-x) * e σ) (e σ) * qPochInf (e σ) (e σ)) := by
      funext x
      have hinv : (e x)⁻¹ = e (-x) := by
        refine inv_eq_of_mul_eq_one_right ?_
        rw [← e_add, add_neg_cancel, e0]
      rw [th, MathlibExt.JacobiTripleProductAnalytic.jacobiTripleProduct _ _ (e_ne_zero x)
        (e_ne_zero σ) hq, hinv, qPochInf_eq_mul_shift (e (-x)) hq]
      ring
    have hneg : HasDerivAt (fun x : ℂ => e (-x)) (-(2 * Real.pi * I)) 0 := by
      have h := (he (-0)).scomp (0 : ℂ) (hasDerivAt_neg (0 : ℂ))
      simpa [Function.comp_def, e0] using h
    have hed : Differentiable ℂ e := fun x => (he x).differentiableAt
    have hG : DifferentiableAt ℂ (fun x : ℂ => qPochInf (e σ * e x) (e σ) *
        qPochInf (e (-x) * e σ) (e σ) * qPochInf (e σ) (e σ)) 0 := by
      have h1 : Differentiable ℂ fun x : ℂ => qPochInf (e σ * e x) (e σ) :=
        hd.comp (hed.const_mul _)
      have h2 : Differentiable ℂ fun x : ℂ => qPochInf (e (-x) * e σ) (e σ) :=
        hd.comp ((hed.comp differentiable_neg).mul_const _)
      exact ((h1.mul h2).mul_const _) 0
    rw [hfac]
    refine ((hneg.const_sub 1).mul hG.hasDerivAt).congr_deriv ?_
    simp [e0]; ring
  have him : 0 < (-1 / τ).im := by
    rw [Complex.div_im]
    simpa [neg_div] using div_pos hτ (Complex.normSq_pos.mpr hτ0)
  -- differentiate the inversion law at `0`
  have hL : HasDerivAt (fun x => th (x / τ) (-1 / τ))
      (2 * Real.pi * I * qPochInf (e (-1 / τ)) (e (-1 / τ)) ^ 3 * (1 / τ)) 0 := by
    have h1 : HasDerivAt (fun x : ℂ => x / τ) (1 / τ) 0 := (hasDerivAt_id (0 : ℂ)).div_const τ
    have h2 := hder _ him
    rw [show (0 : ℂ) = 0 / τ by simp] at h2
    exact h2.comp (0 : ℂ) h1
  have hE : DifferentiableAt ℂ
      (fun x : ℂ => (-I * τ) ^ (1 / 2 : ℂ) * e ((x + (τ - 1) / 2) ^ 2 / (2 * τ))) 0 := by
    unfold e; fun_prop
  have hR := hE.hasDerivAt.mul (hder τ hτ)
  have h0 : th 0 τ = 0 := by rw [th, e0, jacobiTheta_one]
  have hfun : (fun x => th (x / τ) (-1 / τ)) = fun x =>
      (-I * τ) ^ (1 / 2 : ℂ) * e ((x + (τ - 1) / 2) ^ 2 / (2 * τ)) * th x τ :=
    funext fun x => th_S x hτ0
  rw [hfun] at hL
  have h := hL.unique hR
  rw [h0, mul_zero, zero_add, zero_add] at h
  have hpi : (2 * Real.pi * I : ℂ) ≠ 0 := by simp [Real.pi_ne_zero, I_ne_zero]
  refine mul_left_cancel₀ hpi ?_
  rw [mul_one_div, div_eq_iff hτ0] at h
  rw [h]; ring

end

end QOU.QCalculus.GaroufalidisWheelerHypergeometric
