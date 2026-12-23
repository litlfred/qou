import QOU.Transcendental.HyperbolicVolume.Ideal.IVolSymmetry
import QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner

set_option autoImplicit false

/-!
# The signed volume of an ideal tetrahedron with a vertex at infinity, by its shape

Archimedean step: T3 `iVol_infty_shape`
-/

open MeasureTheory Set Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof QOU.Archimedean.Cl2PentagonFromBlochWigner

namespace QOU.HyperbolicVolume

/-- The orientation of `∞, u, v, w` is that of the triangle `u, v, w`. -/
theorem det4_infty (u v w : ℂ) : det4 (liftB ∘ ![none, some u, some v, some w])
    = (v.re - u.re) * (w.im - u.im) - (v.im - u.im) * (w.re - u.re) := by
  simp [det4, d4, liftB]; ring

/-- **The shape `ε i`, `ε ∈ {1, 0, -1}`, with first vertex at infinity**, where `0` stands for the flat
shape `-1`: the signed volume is `ε G`, with `G = Cl₂(π/2)` Catalan's constant. -/
theorem iVol_infty_shape {u v w : ℂ} (h : u ≠ v) :
    (w - u = I * (v - u) → iVol ![none, some u, some v, some w]
      = ClausenFunctionMathlibFiller.Catalan_constant) ∧
    (w - u = -I * (v - u) → iVol ![none, some u, some v, some w]
      = -ClausenFunctionMathlibFiller.Catalan_constant) ∧
    (w - u = -(v - u) → iVol ![none, some u, some v, some w] = 0) := by
  have hG : blochD I = ClausenFunctionMathlibFiller.Catalan_constant := by
    have := blochD_exp (Real.pi / 2)
    rwa [show ((Real.pi / 2 : ℝ) : ℂ) * I = Real.pi / 2 * I by push_cast; ring, exp_pi_div_two_mul_I]
      at this
  have hG0 : 0 < blochD I := blochD_pos' (by simp)
  have hne : v - u ≠ 0 := sub_ne_zero.2 h.symm
  have hsq : 0 < (v.re - u.re) ^ 2 + (v.im - u.im) ^ 2 := by
    have := Complex.normSq_pos.2 hne
    rw [Complex.normSq_apply] at this
    simp only [sub_re, sub_im] at this
    linarith [this]
  refine ⟨fun hw => ?_, fun hw => ?_, fun hw => ?_⟩
  · have h1 := congrArg Complex.re hw
    have h2 := congrArg Complex.im hw
    simp only [sub_re, sub_im, mul_re, mul_im, I_re, I_im] at h1 h2
    have hd : 0 < det4 (liftB ∘ ![none, some u, some v, some w]) := by
      rw [det4_infty, h1, h2]; nlinarith
    rw [iVol, sign_pos hd, vol_idealTet_infty h, hw, mul_div_cancel_right₀ _ hne,
      ENNReal.toReal_ofReal (abs_nonneg _), abs_of_pos hG0, hG]
    simp
  · have h1 := congrArg Complex.re hw
    have h2 := congrArg Complex.im hw
    simp only [sub_re, sub_im, mul_re, mul_im, I_re, I_im, neg_re, neg_im] at h1 h2
    have hd : det4 (liftB ∘ ![none, some u, some v, some w]) < 0 := by
      rw [det4_infty, h1, h2]; nlinarith
    have h3 : blochD (-I) = -blochD I := by rw [← conj_I, blochD_conj]
    rw [iVol, sign_neg hd, vol_idealTet_infty h, hw, mul_div_cancel_right₀ _ hne, h3, abs_neg,
      ENNReal.toReal_ofReal (abs_nonneg _), abs_of_pos hG0, hG]
    simp
  · have h1 := congrArg Complex.re hw
    have h2 := congrArg Complex.im hw
    simp only [sub_re, sub_im, neg_re, neg_im] at h1 h2
    have hd : det4 (liftB ∘ ![none, some u, some v, some w]) = 0 := by
      rw [det4_infty, h1, h2]; ring
    rw [iVol, hd, sign_zero]; simp

end QOU.HyperbolicVolume
