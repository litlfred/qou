import QOU.Transcendental.MathlibExt.PowerStateIntegral.LambertDefs
import QOU.Transcendental.MathlibExt.PowerStateIntegral.HasDerivAtTprod
import QOU.Transcendental.MathlibExt.PowerStateIntegral.HasSumJet
import QOU.Transcendental.MathlibExt.PowerStateIntegral.Coef2Mul

/-!
# The Taylor coefficients of `(q eˣ; q)_∞`

One step of `PowerStateIntegral.lean`.

The logarithmic derivative is a Lambert series, which is differentiated term by term.

Archimedean step: T3 pochInf_jet
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

open MathlibExt.QPochhammerTheta (qPochInf)

/-- The value and the first two Taylor coefficients of `(q eˣ; q)_∞` at `x = 0`. -/
theorem pochInf_jet {q : ℂ} (hq : ‖q‖ < 1) :
    AnalyticAt ℂ (fun x => qPochInf (q * exp x) q) 0 ∧
      deriv (fun x => qPochInf (q * exp x) q) 0 = -(qPochInf q q * lamOneInf q) ∧
      coef2 (fun x => qPochInf (q * exp x) q) = qPochInf q q * ((lamOneInf q ^ 2 - lamTwoInf q) / 2) := by
  have q0 := norm_nonneg q
  obtain ⟨δ, δ0, hδ⟩ : ∃ δ > 0, ∀ x ∈ Metric.ball (0 : ℂ) δ, ‖q‖ * ‖exp x‖ < (1 + ‖q‖) / 2 ∧ ‖exp x‖ < 2 := by
    refine Metric.eventually_nhds_iff_ball.1 (Eventually.and ?_ ?_)
    · have c : ContinuousAt (fun x => ‖q‖ * ‖exp x‖) (0 : ℂ) := by fun_prop
      exact c.eventually_lt continuousAt_const (by simp; linarith)
    · have c : ContinuousAt (fun x => ‖exp x‖) (0 : ℂ) := by fun_prop
      exact c.eventually_lt continuousAt_const (by simp)
  have gb : ∀ (j : ℕ), ∀ x ∈ Metric.ball (0 : ℂ) δ, ‖q ^ (j + 1) * exp x‖ ≤ ‖q‖ ^ j * 2 ∧
      (1 - ‖q‖) / 2 ≤ ‖1 - q ^ (j + 1) * exp x‖ := by
    intro j x hx
    obtain ⟨a1, a2⟩ := hδ x hx
    rw [norm_mul, norm_pow]
    refine ⟨mul_le_mul (pow_le_pow_of_le_one q0 hq.le j.le_succ) a2.le (norm_nonneg _) (by positivity), ?_⟩
    have h := norm_sub_norm_le (1 : ℂ) (q ^ (j + 1) * exp x)
    rw [norm_one, norm_mul, norm_pow] at h
    have : ‖q‖ ^ (j + 1) * ‖exp x‖ ≤ ‖q‖ * ‖exp x‖ :=
      mul_le_mul_of_nonneg_right (pow_le_of_le_one q0 hq.le j.succ_ne_zero) (norm_nonneg (exp x))
    linarith
  have d0 : 0 < (1 - ‖q‖) / 2 := by linarith
  have nz : ∀ (j : ℕ), ∀ x ∈ Metric.ball (0 : ℂ) δ, 1 - q ^ (j + 1) * exp x ≠ 0 := fun j x hx =>
    norm_pos_iff.1 (d0.trans_le (gb j x hx).2)
  have su : Summable fun j : ℕ => ‖q‖ ^ j * 2 := (summable_geometric_of_lt_one q0 hq).mul_right 2
  have sv : Summable fun j : ℕ => ‖q‖ ^ j * 2 / ((1 - ‖q‖) / 2) := su.div_const _
  -- the Lambert series as a function
  have Lb : ∀ (j : ℕ), ∀ x ∈ Metric.ball (0 : ℂ) δ,
      ‖q ^ (j + 1) * exp x / (1 - q ^ (j + 1) * exp x)‖ ≤ ‖q‖ ^ j * 2 / ((1 - ‖q‖) / 2) := fun j x hx => by
    rw [norm_div]
    exact div_le_div₀ (by positivity) (gb j x hx).1 d0 (gb j x hx).2
  have Ld : ∀ j : ℕ, DifferentiableOn ℂ (fun x => q ^ (j + 1) * exp x / (1 - q ^ (j + 1) * exp x)) (Metric.ball 0 δ) :=
    fun j => DifferentiableOn.div (by fun_prop) (by fun_prop) (nz j)
  obtain ⟨J, -, -⟩ := hasSum_jet δ0 sv Ld Lb
  obtain ⟨L, hL⟩ : ∃ L : ℂ → ℂ, L = fun x => ∑' j : ℕ, q ^ (j + 1) * exp x / (1 - q ^ (j + 1) * exp x) := ⟨_, rfl⟩
  have La : AnalyticAt ℂ L 0 := by
    rw [hL]
    exact DifferentiableOn.analyticAt (differentiableOn_tsum_of_summable_norm sv Ld Metric.isOpen_ball Lb)
      (Metric.ball_mem_nhds _ δ0)
  have m0 : (0 : ℂ) ∈ Metric.ball 0 δ := Metric.mem_ball_self δ0
  have L0 : L 0 = lamOneInf q := by rw [hL, lamOneInf]; simp
  have L1 : deriv L 0 = lamTwoInf q := by
    rw [hL, ← J.tsum_eq, lamTwoInf]
    refine tsum_congr fun j => ?_
    have h := nz j 0 m0
    have d := ((hasDerivAt_exp (0 : ℂ)).const_mul (q ^ (j + 1))).fun_div
      (((hasDerivAt_exp (0 : ℂ)).const_mul (q ^ (j + 1))).const_sub 1) h
    rw [d.deriv, exp_zero, mul_one]
    congr 1
    ring
  -- the product
  obtain ⟨f, hf⟩ : ∃ f : ℂ → ℂ, f = fun x => qPochInf (q * exp x) q := ⟨_, rfl⟩
  have fe : ∀ x, f x = ∏' j : ℕ, (1 + -(q ^ (j + 1) * exp x)) := fun x => by
    rw [hf]; exact tprod_congr fun j => by ring
  have df : ∀ x ∈ Metric.ball (0 : ℂ) δ, HasDerivAt f (-(f x * L x)) x := by
    intro x hx
    have dg : ∀ j : ℕ, deriv (fun x => -(q ^ (j + 1) * exp x)) x = -(q ^ (j + 1) * exp x) := fun j =>
      (((hasDerivAt_exp x).const_mul _).fun_neg).deriv
    have e : ∀ j : ℕ, -(q ^ (j + 1) * exp x) / (1 + -(q ^ (j + 1) * exp x)) =
        -(q ^ (j + 1) * exp x / (1 - q ^ (j + 1) * exp x)) := fun j => by rw [neg_div, ← sub_eq_add_neg]
    have h := hasDerivAt_tprod (g := fun (j : ℕ) x => -(q ^ (j + 1) * exp x)) Metric.isOpen_ball su
      (fun j => by fun_prop) (fun j y hy => by rw [norm_neg]; exact (gb j y hy).1) hx
      (fun j => by rw [← sub_eq_add_neg]; exact nz j x hx)
      (by
        simp only [dg, e]
        exact (sv.of_norm_bounded fun j => Lb j x hx).neg)
    refine (h.congr_of_eventuallyEq (Eventually.of_forall fe)).congr_deriv ?_
    simp only [dg, e, tsum_neg]
    rw [fe, hL]; ring
  have fa : AnalyticAt ℂ f 0 := DifferentiableOn.analyticAt
    (fun x hx => (df x hx).differentiableAt.differentiableWithinAt) (Metric.ball_mem_nhds _ δ0)
  have f0 : f 0 = qPochInf q q := by rw [hf]; simp
  rw [← hf]
  refine ⟨fa, by rw [(df 0 m0).deriv, f0, L0], ?_⟩
  have e : deriv f =ᶠ[𝓝 0] fun x => -(f x * L x) := by
    filter_upwards [Metric.ball_mem_nhds (0 : ℂ) δ0] with x hx using (df x hx).deriv
  rw [coef2, e.deriv_eq, ((df 0 m0).fun_mul La.differentiableAt.hasDerivAt).fun_neg.deriv, f0, L0, L1]
  ring

end Complex.Faddeev
