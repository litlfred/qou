import QOU.Transcendental.Observations.DipoleWeakResolvent.GreenResS

/-!
# The explicit dipole resolvent is a weak solution

`resS p κ` solves `−χ″ + 2χ/r² − 2pχ/r + κ²χ = r e^{−pr}` on `(0, ∞)`. Here the equation is moved to
the other side: for every polynomial `P` and `f = r² e^{−κr} P`,

  `∫ (T_κ f) χ dr = ∫ f · r e^{−pr} dr`  (`green_resS`).

The boundary terms vanish because `χ = O(r²)` at `0` and `f` decays exponentially.

Archimedean step: T2 resS_memLp
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.DipoleWeakResolvent

open MeasureTheory Set Polynomial Filter Topology
open QOU.Observations.CoulombDipoleResolvent
open QOU.Transcendental.Observations.CoulombFormDomain

variable {p κ : ℝ}

/-- `resS` is square-integrable. -/
theorem resS_memLp (hp : 0 < p) (hκ : p < 2 * κ) :
    MemLp (fun r => (resS p κ r : ℂ)) 2 (volume.restrict (Ioi 0)) := by
  have hκ0 : 0 < κ := by linarith
  obtain ⟨ht, hβ⟩ := chart hp hκ
  have hcont : Continuous (resS p κ) := by
    have : Continuous (moment 2 (p / κ) κ (tS p κ) 0) := continuous_iff_continuousAt.2 fun r =>
      (moment_hasDerivAt ht hβ 0 r).continuousAt
    have e : resS p κ = fun r => (1 - tS p κ) ^ 4 / (2 * κ)
      * (r ^ 2 * moment 2 (p / κ) κ (tS p κ) 0 r) := funext resS_eq
    rw [e]; fun_prop
  obtain ⟨c, m, hm, hb⟩ := chi_bound (ν := 2) hκ0 ht hβ
  refine (expPoly_memLp hm (X ^ 2)).of_le_mul (c := |(1 - tS p κ) ^ 4 / (2 * κ)| * c)
    (by fun_prop) ?_
  filter_upwards [self_mem_ae_restrict measurableSet_Ioi] with r hr
  have h := hb r hr
  rw [Real.rpow_two] at h
  have hr2 : 0 ≤ r ^ 2 * Real.exp (-(m * r)) := by positivity
  rw [Complex.norm_real, Complex.norm_real, resS, norm_mul, Real.norm_eq_abs, Real.norm_eq_abs,
    mul_assoc]
  refine mul_le_mul_of_nonneg_left (h.trans_eq ?_) (abs_nonneg _)
  rw [Real.norm_of_nonneg (by simp only [expPoly, eval_pow, eval_X]; positivity)]
  simp only [expPoly, eval_pow, eval_X]; ring

end QOU.Transcendental.Observations.DipoleWeakResolvent
