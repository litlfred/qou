import QOU.Transcendental.MathlibExt.CyclicPoch.BEq
import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.HasDerivAtCLiTwo

/-!
# `upperLog` is a primitive of `B` on the upper half plane

Archimedean step: T3 hasDerivAt_upperLog
-/

set_option autoImplicit false

namespace MathlibExt.CyclicPoch

open QOU.MathlibExt Complex Finset

/-- `upperLog' = B` on `Im z > 0`. -/
theorem hasDerivAt_upperLog {N : ℕ} (hN : N ≠ 0) {z : ℂ} (hz : 0 < z.im) : HasDerivAt (upperLog N) (B N z) z := by
  have hN' : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have hNr : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have h2 := two_pi_I_ne_zero
  have z0 : z ≠ 0 := by rintro rfl; simp at hz
  rw [B_eq hN z0]
  have key : ∀ u : ℂ, 0 < u.im → HasDerivAt (tau N) ((u - N) / N * (-(2 * Real.pi * I / N) * cexp (2 * Real.pi * I / N * u) /
      (1 - cexp (2 * Real.pi * I / N * u)))) u := fun u hu => by
    have hn : ‖Q N u‖ < 1 := by
      rw [Q, norm_exp, Real.exp_lt_one_iff]
      have : (2 * Real.pi * I / N * u).re = -(2 * Real.pi / N * u.im) := by
        rw [show 2 * Real.pi * I / N * u = ((2 * Real.pi / N : ℝ) : ℂ) * (I * u) by push_cast; ring, re_ofReal_mul]; simp
      rw [this, neg_lt_zero]; positivity
    have hq : Q N u ≠ 0 := exp_ne_zero _
    have dQ : HasDerivAt (Q N) (Q N u * (2 * Real.pi * I / N)) u := by
      have h := ((hasDerivAt_id' u).const_mul (2 * Real.pi * I / N)).cexp
      rw [mul_one] at h
      exact h
    have hs : 1 - Q N u ∈ slitPlane := by
      refine Or.inl ?_
      have := (abs_le.1 (abs_re_le_norm (Q N u))).2
      simp; linarith
    have h1 : (1 - Q N u) ≠ 0 := slitPlane_ne_zero hs
    have d1 := (((hasDerivAt_id u).sub_const (N : ℂ)).div_const (N : ℂ)).mul ((dQ.const_sub 1).clog hs)
    have d2 := ((MathlibExt.FigureEightGrowth.hasDerivAt_cLiTwo hq hn).comp u dQ).div_const (2 * Real.pi * I)
    refine (d1.add d2).congr_deriv ?_
    rw [← Q]
    simp only [id]
    field_simp
    ring
  unfold upperLog
  refine HasDerivAt.fun_sum fun k _ => ?_
  have h := (key (z + (k + 1)) (by simpa using hz)).comp_add_const z ((k : ℂ) + 1)
  refine h.congr_deriv ?_
  ring

end MathlibExt.CyclicPoch
