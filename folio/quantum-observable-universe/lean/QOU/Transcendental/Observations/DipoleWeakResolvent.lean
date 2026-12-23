import QOU.Transcendental.Observations.CoulombFormDomain
import QOU.Transcendental.Observations.CoulombDipoleResolvent.DecayBound
import QOU.Transcendental.Observations.CoulombDipoleResolvent.MomentDeriv
import QOU.Transcendental.Observations.CoulombDipoleResolvent.MomentRelation
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.SpecialFunctions.PolynomialExp

/-!
# The explicit dipole resolvent is a weak solution

`resS p κ` solves `−χ″ + 2χ/r² − 2pχ/r + κ²χ = r e^{−pr}` on `(0, ∞)`. Here the equation is moved to
the other side: for every polynomial `P` and `f = r² e^{−κr} P`,

  `∫ (T_κ f) χ dr = ∫ f · r e^{−pr} dr`  (`green_resS`).

The boundary terms vanish because `χ = O(r²)` at `0` and `f` decays exponentially.

Archimedean step: T2 green_resS
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.DipoleWeakResolvent

open MeasureTheory Set Polynomial Filter Topology
open QOU.Observations.CoulombDipoleResolvent
open QOU.Transcendental.Observations.CoulombFormDomain

theorem hasDerivAt_expPoly (q : ℝ) (Q : ℝ[X]) (r : ℝ) :
    HasDerivAt (expPoly q Q) (expPoly q (derivative Q - C q * Q) r) r := by
  have h1 : HasDerivAt (fun r : ℝ => Real.exp (-(q * r))) (Real.exp (-(q * r)) * -(q * 1)) r :=
    ((hasDerivAt_id r).const_mul q).neg.exp
  refine (h1.mul (Q.hasDerivAt r)).congr_deriv ?_
  simp only [expPoly, eval_sub, eval_mul, eval_C]; ring

theorem expPoly_tendsto {q : ℝ} (hq : 0 < q) (Q : ℝ[X]) :
    Tendsto (expPoly q Q) atTop (𝓝 0) := by
  have h := (Polynomial.tendsto_div_exp_atTop (Q.comp (C q⁻¹ * X))).comp
    (tendsto_id.const_mul_atTop hq)
  refine h.congr fun r => ?_
  simp only [Function.comp, id, eval_comp, eval_mul, eval_C, eval_X, expPoly, Real.exp_neg]
  rw [inv_mul_cancel_left₀ hq.ne', div_eq_mul_inv, mul_comm]

/-- The moments of the kernel are bounded on `[0, ∞)`. -/
theorem moment_bounded {ν β κ t : ℝ} (hκ : 0 < κ) (ht : |t| < 1) (hβ : β < ν) (j : ℕ) :
    ∃ c, ∀ r, 0 ≤ r → |moment ν β κ t j r| ≤ c := by
  refine ⟨∫ s in (0:ℝ)..1, |wt ν β t s * lam κ t s ^ j|, fun r hr => ?_⟩
  have hi : IntervalIntegrable (fun s => |wt ν β t s * lam κ t s ^ j|) volume 0 1 := by
    simpa using (moment_integrable (κ := κ) ht hβ j 0).abs
  refine (intervalIntegral.abs_integral_le_integral_abs zero_le_one).trans ?_
  refine intervalIntegral.integral_mono_on zero_le_one (moment_integrable ht hβ j r).abs hi
    fun s hs => ?_
  have h1 := one_sub_pos ht hs
  have h2 := one_sub_pos (t := -t) (by rwa [abs_neg]) hs
  have h3 : 0 < lam κ t s := div_pos (mul_pos hκ (by linarith)) h1
  rw [abs_mul _ (Real.exp _), abs_of_pos (Real.exp_pos _)]
  exact mul_le_of_le_one_right (abs_nonneg _)
    (Real.exp_le_one_iff.2 (neg_nonpos.2 (mul_nonneg h3.le hr)))

theorem tendsto_bdd_mul {q c : ℝ} (hq : 0 < q) {g : ℝ → ℝ} (hg : ∀ r, 0 ≤ r → |g r| ≤ c)
    (Q : ℝ[X]) : Tendsto (fun r => g r * expPoly q Q r) atTop (𝓝 0) := by
  have h := (expPoly_tendsto hq Q).abs.const_mul c
  rw [abs_zero, mul_zero] at h
  refine squeeze_zero_norm' ?_ h
  filter_upwards [eventually_ge_atTop 0] with r hr
  rw [Real.norm_eq_abs, abs_mul]
  exact mul_le_mul_of_nonneg_right (hg r hr) (abs_nonneg _)

theorem integrable_bdd_mul {q c : ℝ} (hq : 0 < q) {g : ℝ → ℝ} (hc : Continuous g)
    (hg : ∀ r, 0 ≤ r → |g r| ≤ c) (Q : ℝ[X]) :
    IntegrableOn (fun r => g r * expPoly q Q r) (Ioi 0) := by
  refine ((expPoly_integrable hq Q).norm.const_mul c).mono'
    (hc.mul (expPoly_continuous q Q)).aestronglyMeasurable ?_
  filter_upwards [self_mem_ae_restrict measurableSet_Ioi] with r hr
  rw [norm_mul]
  exact mul_le_mul_of_nonneg_right (hg r (le_of_lt hr)) (norm_nonneg _)

variable {p κ : ℝ}

theorem chart (hp : 0 < p) (hκ : p < 2 * κ) : |tS p κ| < 1 ∧ p / κ < 2 := by
  have hκ0 : 0 < κ := by linarith
  refine ⟨?_, by rw [div_lt_iff₀ hκ0]; linarith⟩
  have h := chart_abs (t := tS p κ) hp hκ0 (div_mul_cancel₀ _ (by positivity))
  exact abs_lt.2 h

theorem resS_eq (r : ℝ) : resS p κ r
    = (1 - tS p κ) ^ 4 / (2 * κ) * (r ^ 2 * moment 2 (p / κ) κ (tS p κ) 0 r) := by
  rw [resS, chi, Real.rpow_two]

/-- **Green's identity** for the explicit resolvent. -/
theorem green_resS (hp : 0 < p) (hκ : p < 2 * κ) (P : ℝ[X]) :
    ∫ r in Ioi (0:ℝ), expPoly κ (X * (-(X * derivative (derivative P)) - C 4 * derivative P
        + C (2 * κ) * (X * derivative P) + C (4 * κ - 2 * p) * P)) r * resS p κ r
      = ∫ r in Ioi (0:ℝ), expPoly κ (X ^ 2 * P) r * dip p r := by
  have hκ0 : 0 < κ := by linarith
  obtain ⟨ht, hβ⟩ := chart hp hκ
  set t := tS p κ with htd
  set A := (1 - t) ^ 4 / (2 * κ) with hA
  set M := moment 2 (p / κ) κ t with hM
  have h1t : 0 < 1 - t := by have := (abs_lt.1 ht).2; linarith
  have hd := fun j r => moment_hasDerivAt (κ := κ) ht hβ j r
  have hcont : ∀ j, Continuous (M j) := fun j =>
    continuous_iff_continuousAt.2 fun r => (hd j r).continuousAt
  have hsc : κ * (1 + t) / (1 - t) = p := by
    rw [div_eq_iff h1t.ne']
    exact chart_scale (div_mul_cancel₀ _ (by positivity))
  -- the equation for the moments
  have hrel : ∀ r, A * (4 * M 1 r - r * M 2 r - 2 * p * M 0 r + κ ^ 2 * r * M 0 r)
      = Real.exp (-(p * r)) := by
    intro r
    have h := moment_relation (κ := κ) ht hβ r
    rw [hsc, show -(2 * 2 : ℝ) = -((4:ℕ):ℝ) by norm_num, Real.rpow_neg h1t.le, Real.rpow_natCast,
      div_mul_cancel₀ _ hκ0.ne'] at h
    have h4 : (1 - t) ^ 4 ≠ 0 := by positivity
    have h5 : A * (2 * κ * ((1 - t) ^ 4)⁻¹) = 1 := by rw [hA]; field_simp
    calc _ = A * (2 * 2 * M 1 r - r * M 2 r - 2 * p * M 0 r + κ ^ 2 * r * M 0 r) := by ring
      _ = A * (2 * κ * ((1 - t) ^ 4)⁻¹) * Real.exp (-(p * r)) := by rw [h]; ring
      _ = _ := by rw [h5, one_mul]
  set f0 : ℝ[X] := X ^ 2 * P with hf0
  set f1 : ℝ[X] := derivative f0 - C κ * f0 with hf1
  set f2 : ℝ[X] := derivative f1 - C κ * f1 with hf2
  let Φ : ℝ → ℝ := fun r => A * (2 * r * M 0 r - r ^ 2 * M 1 r) * expPoly κ f0 r
    - A * (r ^ 2 * M 0 r) * expPoly κ f1 r
  let Lp : ℝ[X] := X * (-(X * derivative (derivative P)) - C 4 * derivative P
        + C (2 * κ) * (X * derivative P) + C (4 * κ - 2 * p) * P)
  have hΦ : ∀ r, HasDerivAt Φ (expPoly κ Lp r * resS p κ r - expPoly κ f0 r * dip p r) r := by
    intro r
    have a1 : HasDerivAt (fun r : ℝ => 2 * r) (2 * 1) r := (hasDerivAt_id r).const_mul 2
    have a2 : HasDerivAt (fun r : ℝ => r ^ 2) (2 * r) r := by simpa using hasDerivAt_pow 2 r
    have b1 := (((a1.mul (hd 0 r)).sub (a2.mul (hd 1 r))).const_mul A).mul (hasDerivAt_expPoly κ f0 r)
    have b2 := ((a2.mul (hd 0 r)).const_mul A).mul (hasDerivAt_expPoly κ f1 r)
    refine (b1.sub b2).congr_deriv ?_
    have hr := hrel r
    rw [resS_eq]
    simp only [zero_add, one_add_one_eq_two] at *
    have e2 : expPoly κ (derivative f1 - C κ * f1) r = Real.exp (-(κ * r)) *
        (2 * P.eval r + 4 * r * (derivative P).eval r + r ^ 2 * (derivative (derivative P)).eval r
          - 2 * κ * (2 * r * P.eval r + r ^ 2 * (derivative P).eval r)
          + κ ^ 2 * (r ^ 2 * P.eval r)) := by
      simp only [expPoly, hf1, hf0, derivative_sub, derivative_mul, derivative_C, derivative_add,
        derivative_X_pow, eval_sub, eval_add, eval_mul, eval_C, eval_X, eval_pow]
      simp; ring
    have e0 : expPoly κ f0 r = Real.exp (-(κ * r)) * (r ^ 2 * P.eval r) := by
      simp [expPoly, hf0]
    have eL : expPoly κ Lp r = Real.exp (-(κ * r)) * (r * (-(r * (derivative (derivative P)).eval r)
        - 4 * (derivative P).eval r + 2 * κ * (r * (derivative P).eval r)
        + (4 * κ - 2 * p) * P.eval r)) := by
      simp [expPoly, Lp]
    simp only [Pi.mul_apply, Pi.sub_apply]
    rw [e2, eL, e0, dip, ← hr, ← hA]
    ring
  have hΦc : Continuous Φ := continuous_iff_continuousAt.2 fun r => (hΦ r).continuousAt
  obtain ⟨c0, h0⟩ := moment_bounded (κ := κ) hκ0 ht hβ 0
  obtain ⟨c1, h1⟩ := moment_bounded (κ := κ) hκ0 ht hβ 1
  have hlim : Tendsto Φ atTop (𝓝 0) := by
    have a := tendsto_bdd_mul hκ0 h0 (C (2 * A) * X * f0 - C A * X ^ 2 * f1)
    have b := tendsto_bdd_mul hκ0 h1 (C A * X ^ 2 * f0)
    have := a.sub b
    rw [sub_zero] at this
    refine this.congr fun r => ?_
    simp only [Φ, expPoly, eval_sub, eval_mul, eval_C, eval_X, eval_pow, hM]; ring
  have hi1 : IntegrableOn (fun r => expPoly κ Lp r * resS p κ r) (Ioi 0) := by
    refine (integrable_bdd_mul hκ0 (hcont 0) h0 (C A * X ^ 2 * Lp)).congr
      (Eventually.of_forall fun r => ?_)
    simp only [resS_eq, expPoly, eval_mul, eval_C, eval_X, eval_pow, ← hA, ← htd, ← hM]; ring
  have hi2 : IntegrableOn (fun r => expPoly κ f0 r * dip p r) (Ioi 0) := by
    refine (expPoly_integrable (add_pos hκ0 hp) (f0 * X)).congr (Eventually.of_forall fun r => ?_)
    simp only [← expPoly_mul]
    simp only [expPoly, dip, eval_X]; ring
  have hint := integral_Ioi_of_hasDerivAt_of_tendsto (a := 0) hΦc.continuousWithinAt
    (fun r _ => hΦ r) (hi1.sub hi2) hlim
  have hz : Φ 0 = 0 := by simp [Φ]
  rw [hz, sub_zero, integral_sub hi1 hi2] at hint
  exact sub_eq_zero.1 hint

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
