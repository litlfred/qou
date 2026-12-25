import QOU.Transcendental.Observations.CoulombDipoleResolvent.MomentIntegrable

/-!
# The Coulomb dipole resolvent: `moment_relation`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 moment_relation
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- The total `s`-derivative of the kernel, integrated: the real form of `kernel_identity`. -/
theorem moment_relation {ν β κ t : ℝ} (ht : |t| < 1) (hβ : β < ν) (r : ℝ) :
    2 * ν * moment ν β κ t 1 r - r * moment ν β κ t 2 r - 2 * (β * κ) * moment ν β κ t 0 r
        + κ ^ 2 * r * moment ν β κ t 0 r
      = 2 * κ * (1 - t) ^ (-(2 * ν)) * exp (-(κ * (1 + t) / (1 - t) * r)) := by
  have hl := lam_continuousOn (κ := κ) ht
  set G : ℝ → ℝ := fun s =>
    2 * κ * (s ^ (ν - β) * (1 - t * s) ^ (-(2 * ν)) * exp (-(lam κ t s * r))) with hG
  have hcont : ContinuousOn G (Icc 0 1) := by
    refine continuousOn_const.mul ((ContinuousOn.mul ?_ ?_).mul (hl.mul continuousOn_const).neg.rexp)
    · exact fun s _ => (continuousAt_rpow_const _ _ (Or.inr (by linarith))).continuousWithinAt
    · intro s hs
      have h : ContinuousAt (fun s : ℝ => (1 - t * s) ^ (-(2 * ν))) s :=
        ContinuousAt.rpow_const (by fun_prop) (Or.inl (one_sub_pos ht hs).ne')
      exact h.continuousWithinAt
  have hd : ∀ s ∈ Ioo (0:ℝ) 1, HasDerivAt G
      (2 * ν * (wt ν β t s * lam κ t s ^ 1 * exp (-(lam κ t s * r)))
        - r * (wt ν β t s * lam κ t s ^ 2 * exp (-(lam κ t s * r)))
        - 2 * (β * κ) * (wt ν β t s * lam κ t s ^ 0 * exp (-(lam κ t s * r)))
        + κ ^ 2 * r * (wt ν β t s * lam κ t s ^ 0 * exp (-(lam κ t s * r)))) s := by
    intro s hs
    have h0 : 0 < 1 - t * s := one_sub_pos ht ⟨hs.1.le, hs.2.le⟩
    have d0 : HasDerivAt (fun s => 1 - t * s) (-t) s := by
      simpa using ((hasDerivAt_id s).const_mul t).const_sub 1
    have d1 : HasDerivAt (fun s => 1 + t * s) t s := by
      simpa using ((hasDerivAt_id s).const_mul t).const_add 1
    have dl : HasDerivAt (lam κ t) ((κ * t * (1 - t * s) - κ * (1 + t * s) * -t) / (1 - t * s) ^ 2) s :=
      (d1.const_mul κ).div d0 h0.ne'
    have dv := d0.rpow_const (p := -(2 * ν)) (Or.inl h0.ne')
    have ds := Real.hasDerivAt_rpow_const (x := s) (p := ν - β) (Or.inl hs.1.ne')
    have := (((ds.mul dv).mul (dl.mul_const r).neg.exp).const_mul (2 * κ))
    refine this.congr_deriv ?_
    have e1 : s ^ (ν - β) = s ^ (ν - β - 1) * s := by
      rw [← Real.rpow_add_one hs.1.ne']; ring_nf
    have e2 : (1 - t * s) ^ (-(2 * ν) - 1) = (1 - t * s) ^ (-(2 * ν)) / (1 - t * s) := by
      rw [Real.rpow_sub_one h0.ne']
    simp only [Pi.mul_apply, Pi.neg_apply]
    rw [e1, e2]
    unfold wt lam
    generalize exp _ = E
    generalize s ^ (ν - β - 1) = S
    generalize (1 - t * s) ^ (-(2 * ν)) = V
    have h1 := h0.ne'
    have h2 : 1 - s * t ≠ 0 := by rwa [mul_comm s t]
    field_simp
    ring
  have hi := fun j => moment_integrable (κ := κ) ht hβ j r
  have hint := integral_eq_sub_of_hasDerivAt_of_le zero_le_one hcont hd
    (((((hi 1).const_mul (2 * ν)).sub ((hi 2).const_mul r)).sub ((hi 0).const_mul (2 * (β * κ)))).add
      ((hi 0).const_mul (κ ^ 2 * r)))
  rw [intervalIntegral.integral_add ((((hi 1).const_mul _).sub ((hi 2).const_mul _)).sub
      ((hi 0).const_mul _)) ((hi 0).const_mul _),
    intervalIntegral.integral_sub (((hi 1).const_mul _).sub ((hi 2).const_mul _))
      ((hi 0).const_mul _),
    intervalIntegral.integral_sub ((hi 1).const_mul _) ((hi 2).const_mul _)] at hint
  simp only [intervalIntegral.integral_const_mul] at hint
  have hG0 : G 0 = 0 := by simp [hG, Real.zero_rpow (by linarith : ν - β ≠ 0)]
  have hG1 : G 1 = 2 * κ * (1 - t) ^ (-(2 * ν)) * exp (-(κ * (1 + t) / (1 - t) * r)) := by
    simp only [hG, lam, mul_one, Real.one_rpow, one_mul]; ring
  rw [hG0, hG1, sub_zero] at hint
  exact hint

end QOU.Observations.CoulombDipoleResolvent
