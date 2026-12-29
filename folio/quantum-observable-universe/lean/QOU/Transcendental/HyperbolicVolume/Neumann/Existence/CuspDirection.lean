import QOU.BraidsAndKnots.NeumannFrames.FlatOrigin
import QOU.Transcendental.HyperbolicVolume.Neumann.BoostDeriv

/-!
# The turning function turns in the positive direction around the curve in a cusp

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 cusp_direction
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The index is positive.** The derivatives of the turning function in the directions of the second and the third vector of the horizontal frame at
a point of the curve are a positively oriented basis. -/
theorem cusp_direction {T Y : ℝ} (hY : 0 < Y) (h5 : 0 < 5 * T) {w : (Fin 3 → ℝ) → ℂ}
    (hw1 : ∀ p ∈ upperHalfSpace, p 2 ≤ 10 * T → w p = 1 - ((5 * T / p 2 : ℝ) : ℂ) * Complex.exp (2 * Real.pi * Complex.I * ((p 1 / Y : ℝ) : ℂ)))
    (x : ℝ) : 0 < (star (deriv (fun t => w ((linearFrame x 0 (5 * T) h5 * flat * boost₂ t) • origin)) 0) *
      deriv (fun t => w ((linearFrame x 0 (5 * T) h5 * flat * boost₃ t) • origin)) 0).im := by
  let c : ℝ → ℝ := fun t => Real.cosh (t / 2)
  let s : ℝ → ℝ := fun t => Real.sinh (t / 2)
  have hcs : ∀ t, c t ^ 2 - s t ^ 2 = 1 := fun t => Real.cosh_sq_sub_sinh_sq _
  have hc' : ∀ t : ℝ, Complex.cosh (t / 2) = c t := fun t => by simp [c]
  have hs' : ∀ t : ℝ, Complex.sinh (t / 2) = s t := fun t => by simp [s]
  have hdc : HasDerivAt c 0 0 := by
    have := (Real.hasDerivAt_cosh ((0 : ℝ) / 2)).comp (0 : ℝ) ((hasDerivAt_id (0 : ℝ)).div_const 2)
    simpa [c, Function.comp_def] using this
  have hds : HasDerivAt s (1 / 2) 0 := by
    have := (Real.hasDerivAt_sinh ((0 : ℝ) / 2)).comp (0 : ℝ) ((hasDerivAt_id (0 : ℝ)).div_const 2)
    simpa [s, Function.comp_def] using this
  have hc0 : c 0 = 1 := by simp [c]
  have hs0 : s 0 = 0 := by simp [s]
  have hT : 0 < T := by linarith
  -- the second direction
  have p2 : ∀ t, (linearFrame x 0 (5 * T) h5 * flat * boost₂ t) • origin =
      ![x, 5 * T * (2 * s t * c t / (c t ^ 2 + s t ^ 2)), 5 * T * (1 / (c t ^ 2 + s t ^ 2))] := fun t => by
    obtain ⟨b0, b1, b2, b3⟩ := slMk_entries (Complex.cosh ((t : ℂ) / 2)) (Complex.sinh (t / 2)) (Complex.sinh (t / 2)) (Complex.cosh (t / 2)) (by
      linear_combination Complex.cosh_sq_sub_sinh_sq (t / 2 : ℂ))
    have hpos : 0 < c t ^ 2 + s t ^ 2 := by nlinarith [hcs t, sq_nonneg (s t)]
    rw [mul_assoc, mul_smul, flat_mul_smul_origin₂ (g := boost₂ t) (hcs t) (b0.trans (hc' t)) (b1.trans (hs' t)) (b2.trans (hs' t)) (b3.trans (hc' t)),
      linearFrame_smul x 0 h5 (show 0 < 1 / (c t ^ 2 + s t ^ 2) by positivity)]
    funext i; fin_cases i <;> simp
  have w2 : ∀ t, w ((linearFrame x 0 (5 * T) h5 * flat * boost₂ t) • origin) = 1 - ((c t ^ 2 + s t ^ 2 : ℝ) : ℂ) *
      Complex.exp (2 * Real.pi * Complex.I * ((5 * T * (2 * s t * c t / (c t ^ 2 + s t ^ 2)) / Y : ℝ) : ℂ)) := fun t => by
    have hpos : 1 ≤ c t ^ 2 + s t ^ 2 := by nlinarith [hcs t, sq_nonneg (s t)]
    have hpos' : 0 < c t ^ 2 + s t ^ 2 := one_pos.trans_le hpos
    rw [p2, hw1 _ (show 0 < 5 * T * (1 / (c t ^ 2 + s t ^ 2)) by positivity) (by
      show 5 * T * (1 / (c t ^ 2 + s t ^ 2)) ≤ 10 * T
      have : 1 / (c t ^ 2 + s t ^ 2) ≤ 1 := (div_le_one hpos').2 hpos
      nlinarith)]
    show 1 - ((5 * T / (5 * T * (1 / (c t ^ 2 + s t ^ 2))) : ℝ) : ℂ) * Complex.exp (2 * Real.pi * Complex.I * ((5 * T * (2 * s t * c t / (c t ^ 2 + s t ^ 2)) / Y : ℝ) : ℂ)) = _
    rw [show 5 * T / (5 * T * (1 / (c t ^ 2 + s t ^ 2))) = c t ^ 2 + s t ^ 2 by field_simp]
  have hN : HasDerivAt (fun t => c t ^ 2 + s t ^ 2) 0 0 := by
    have := (hdc.fun_pow 2).fun_add (hds.fun_pow 2)
    simpa [hs0] using this
  have hA : HasDerivAt (fun t => 5 * T * (2 * s t * c t / (c t ^ 2 + s t ^ 2)) / Y) (5 * T / Y) 0 := by
    have := ((((hds.const_mul 2).mul hdc).div hN (by rw [hc0, hs0]; norm_num)).const_mul (5 * T)).div_const Y
    refine this.congr_deriv ?_
    rw [hc0, hs0]; norm_num
  have d2 : HasDerivAt (fun t => w ((linearFrame x 0 (5 * T) h5 * flat * boost₂ t) • origin)) (-(2 * Real.pi * Complex.I * ((5 * T / Y : ℝ) : ℂ))) 0 := by
    have h1 := ((hN.ofReal_comp.mul ((hA.ofReal_comp.const_mul (2 * Real.pi * Complex.I)).cexp)).const_sub 1)
    refine (h1.congr_of_eventuallyEq (.of_forall w2)).congr_deriv ?_
    simp [hc0, hs0]
  -- the third direction
  have p3 : ∀ t, (linearFrame x 0 (5 * T) h5 * flat * boost₃ t) • origin = ![x, 0, 5 * T * (1 / (c t - s t) ^ 2)] := fun t => by
    obtain ⟨b0, b1, b2, b3⟩ := slMk_entries (Complex.cosh ((t : ℂ) / 2)) (Complex.I * Complex.sinh (t / 2)) (-(Complex.I * Complex.sinh (t / 2)))
      (Complex.cosh (t / 2)) (by linear_combination Complex.cosh_sq_sub_sinh_sq (t / 2 : ℂ) + Complex.sinh (t / 2) ^ 2 * Complex.I_sq)
    have hpos : c t - s t ≠ 0 := fun e => by
      have := hcs t; rw [show c t ^ 2 - s t ^ 2 = (c t - s t) * (c t + s t) by ring, e, zero_mul] at this; exact zero_ne_one this
    rw [mul_assoc, mul_smul, flat_mul_smul_origin₃ (g := boost₃ t) (b0.trans (hc' t)) (b1.trans (by rw [hs' t])) (b2.trans (by rw [hs' t])) (b3.trans (hc' t)),
      linearFrame_smul x 0 h5 (show 0 < 1 / (c t - s t) ^ 2 by positivity)]
    funext i; fin_cases i <;> simp
  have hM : HasDerivAt (fun t => (c t - s t) ^ 2) (-1) 0 := by
    refine ((hdc.sub hds).pow 2).congr_deriv ?_
    simp [hc0, hs0]
  have w3 : ∀ᶠ t in 𝓝 0, w ((linearFrame x 0 (5 * T) h5 * flat * boost₃ t) • origin) = 1 - (((c t - s t) ^ 2 : ℝ) : ℂ) := by
    have h1 : ∀ᶠ t in 𝓝 (0 : ℝ), 1 / 2 < (c t - s t) ^ 2 := hM.continuousAt.eventually_const_lt (by show 1 / 2 < (c 0 - s 0) ^ 2; rw [hc0, hs0]; norm_num)
    filter_upwards [h1] with t ht
    have hpos : 0 < (c t - s t) ^ 2 := by linarith
    rw [p3, hw1 _ (show 0 < 5 * T * (1 / (c t - s t) ^ 2) by positivity) (by
      show 5 * T * (1 / (c t - s t) ^ 2) ≤ 10 * T
      have : 1 / (c t - s t) ^ 2 ≤ 2 := (div_le_iff₀ hpos).2 (by linarith)
      nlinarith)]
    show 1 - ((5 * T / (5 * T * (1 / (c t - s t) ^ 2)) : ℝ) : ℂ) * Complex.exp (2 * Real.pi * Complex.I * ((0 / Y : ℝ) : ℂ)) = _
    rw [show 5 * T / (5 * T * (1 / (c t - s t) ^ 2)) = (c t - s t) ^ 2 by field_simp, zero_div, Complex.ofReal_zero, mul_zero, Complex.exp_zero, mul_one]
  have d3 : HasDerivAt (fun t => w ((linearFrame x 0 (5 * T) h5 * flat * boost₃ t) • origin)) 1 0 :=
    ((hM.ofReal_comp.const_sub 1).congr_of_eventuallyEq w3).congr_deriv (by simp)
  rw [d2.deriv, d3.deriv, mul_one]
  have : (star (-(2 * (Real.pi : ℂ) * Complex.I * ((5 * T / Y : ℝ) : ℂ)))) = ((2 * Real.pi * (5 * T / Y) : ℝ) : ℂ) * Complex.I := by
    simp; ring
  rw [this, Complex.im_ofReal_mul, Complex.I_im, mul_one]
  have := Real.pi_pos
  positivity

end QOU.HyperbolicVolume.Neumann
