import QOU.Transcendental.Observations.CoulombDipoleResolvent.MomentIntegrable

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Coulomb dipole resolvent: `moment_hasDerivAt`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 moment_hasDerivAt
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- Differentiation under the integral: `M_j′ = −M_{j+1}`. -/
theorem moment_hasDerivAt {ν β κ t : ℝ} (ht : |t| < 1) (hβ : β < ν) (j : ℕ) (r : ℝ) :
    HasDerivAt (moment ν β κ t j) (-moment ν β κ t (j + 1) r) r := by
  obtain ⟨Λ, hΛ⟩ := isCompact_Icc.exists_bound_of_continuousOn (lam_continuousOn (κ := κ) ht)
  have hΛ0 : 0 ≤ Λ := (norm_nonneg _).trans (hΛ 0 ⟨le_rfl, zero_le_one⟩)
  have key := intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (μ := volume) (a := (0:ℝ)) (b := 1) (x₀ := r) 
    (F := fun r s => wt ν β t s * lam κ t s ^ j * exp (-(lam κ t s * r)))
    (F' := fun r s => -(wt ν β t s * lam κ t s ^ (j + 1) * exp (-(lam κ t s * r))))
    (bound := fun s => |wt ν β t s| * (Λ ^ (j + 1) * exp (Λ * (|r| + 1))))
    (ε := 1) one_pos
    (Filter.Eventually.of_forall fun x => (moment_integrable ht hβ j x).def'.aestronglyMeasurable)
    (moment_integrable ht hβ j r)
    (moment_integrable ht hβ (j + 1) r).neg.def'.aestronglyMeasurable
    (Filter.Eventually.of_forall fun s hs x hx => ?_)
    ((wt_integrable ht hβ).abs.mul_const _)
    (Filter.Eventually.of_forall fun s hs x hx => ?_)
  · have := key.2
    simp only [intervalIntegral.integral_neg] at this
    exact this
  · rw [uIoc_of_le zero_le_one] at hs
    have hb := hΛ s ⟨hs.1.le, hs.2⟩
    have hx' : |x| ≤ |r| + 1 := by
      rw [Metric.mem_ball, Real.dist_eq] at hx
      have := abs_sub_abs_le_abs_sub x r; linarith
    rw [norm_neg, norm_mul, norm_mul, Real.norm_eq_abs (wt ν β t s), mul_assoc]
    refine mul_le_mul_of_nonneg_left ?_ (abs_nonneg _)
    rw [norm_pow]
    refine mul_le_mul (pow_le_pow_left₀ (norm_nonneg _) hb _) ?_ (norm_nonneg _) (by positivity)
    rw [Real.norm_eq_abs, abs_of_pos (exp_pos _), exp_le_exp]
    calc -(lam κ t s * x) ≤ |lam κ t s * x| := neg_le_abs _
      _ = |lam κ t s| * |x| := abs_mul _ _
      _ ≤ Λ * (|r| + 1) := mul_le_mul hb hx' (abs_nonneg _) hΛ0
  · have h1 : HasDerivAt (fun x => exp (-(lam κ t s * x)))
        (exp (-(lam κ t s * x)) * -(lam κ t s * 1)) x :=
      (((hasDerivAt_id x).const_mul (lam κ t s)).neg).exp
    convert h1.const_mul (wt ν β t s * lam κ t s ^ j) using 1
    ring

end QOU.Observations.CoulombDipoleResolvent
