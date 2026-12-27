import QOU.Transcendental.MathlibExt.MedianSum.Ray.NegFactorMem

/-!
# The ray integrals `∫ G(t) (t - w)^p dt`

`G` is holomorphic on the upper half-plane and decays exponentially at `0` and at `∞` in every cone.
For a direction `β ∈ (0, π)` which is not the direction of `w`, the integral
`∫ G(t) t^{a-1} (1 - w/t)^p dt` along the ray `arg t = β` converges. It is holomorphic in
`w`, and it does not change when the ray moves without passing through `w`.

Archimedean step: T2 ray_eq
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- The ray can be moved if it does not pass through `w`. -/
theorem ray_eq {G : ℂ → ℂ} (hG : RayDecay G) (a p : ℝ) {b₁ b₂ : ℝ} (h1 : 0 < b₁) (h12 : b₁ ≤ b₂)
    (h2 : b₂ < Real.pi) {w : ℂ} (hw : 0 < w.im) (h : b₂ < w.arg ∨ w.arg < b₁) :
    ray G a p b₁ w = ray G a p b₂ w := by
  have hw0 : w ≠ 0 := fun h0 => by simp [h0] at hw
  have ha0 : 0 < w.arg := by
    refine lt_of_le_of_ne (arg_nonneg_iff.2 hw.le) fun h0 => ?_
    exact hw.ne' (arg_eq_zero_iff.1 h0.symm).2
  have ha1 : w.arg < Real.pi := arg_lt_pi_iff.2 (.inr hw.ne')
  have hs1 : ∀ b ∈ Icc b₁ b₂, 0 < Real.sin b := fun b hb =>
    Real.sin_pos_of_pos_of_lt_pi (h1.trans_le hb.1) (hb.2.trans_lt h2)
  have hs2 : ∀ b ∈ Icc b₁ b₂, 0 < |Real.sin (w.arg - b)| := fun b hb => by
    rw [abs_pos]
    rcases h with h | h
    · exact (Real.sin_pos_of_pos_of_lt_pi (by linarith [hb.2]) (by linarith [hb.1])).ne'
    · exact (Real.sin_neg_of_neg_of_neg_pi_lt (by linarith [hb.1]) (by linarith [hb.2])).ne
  obtain ⟨m₁, hm₁, hm₁'⟩ := isCompact_Icc.exists_isMinOn ⟨b₁, left_mem_Icc.2 h12⟩
    (f := Real.sin) Real.continuous_sin.continuousOn
  obtain ⟨m₂, hm₂, hm₂'⟩ := isCompact_Icc.exists_isMinOn ⟨b₁, left_mem_Icc.2 h12⟩
    (f := fun b => |Real.sin (w.arg - b)|) (by fun_prop : Continuous _).continuousOn
  obtain ⟨K, -, hK⟩ := intg_bound hG a p (hs1 _ hm₁) (hs2 _ hm₂) (Real.abs_sin_le_one _) ‖w‖
  refine strip_shift (C := K) h12 (fun ζ e1 e2 => ?_) fun ζ e1 e2 => ?_
  · have e3 := factor_mem_slitPlane (neg_factor_mem hw0 (abs_pos.1 (hs2 _ ⟨e1, e2⟩))) ζ.re
    rw [re_add_im] at e3
    have e4 : DifferentiableAt ℂ G (exp ζ) := hG.holo _ (by
      rw [exp_im]; exact mul_pos (Real.exp_pos _) (hs1 _ ⟨e1, e2⟩))
    have e5 : DifferentiableAt ℂ (fun ζ => 1 - w * exp (-ζ)) ζ := by fun_prop
    exact ((e4.comp ζ differentiableAt_exp).mul (by fun_prop)).mul
      (e5.cpow_const e3)
  · exact hK w ζ le_rfl (hm₁' ⟨e1, e2⟩) ((hm₂' ⟨e1, e2⟩).trans (abs_sin_le_factor w ζ))

end MathlibExt.MedianSum
