import QOU.Transcendental.MathlibExt.PowerStateIntegral.SeriesDefs
import QOU.Transcendental.MathlibExt.PowerStateIntegral.Coef2Mul

/-!
# The Taylor coefficients of one residue

One step of `PowerStateIntegral.lean`.

The logarithmic derivative of a factor is `a + 3qʲz/(1 − qʲz)`. The product is differentiated factor by factor.

Archimedean step: T3 resCoef_jet
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- The first two Taylor coefficients in `x` of `resCoef a q (eˣ) m`. -/
theorem resCoef_jet (a : ℕ) {q : ℂ} (hq : ‖q‖ < 1) (m : ℕ) :
    AnalyticAt ℂ (fun x => resCoef a q (exp x) m) 0 ∧
      deriv (fun x => resCoef a q (exp x) m) 0 = resCoef a q 1 m * resLog a q m ∧
      coef2 (fun x => resCoef a q (exp x) m) = resCoef a q 1 m * ((resLog a q m ^ 2 + 3 * lamTwo q m) / 2) := by
  have nz : ∀ j : ℕ, 1 - q ^ (j + 1) ≠ 0 := fun j h => by
    have h1 : ‖q ^ (j + 1)‖ = 1 := by rw [← sub_eq_zero.1 h, norm_one]
    rw [norm_pow] at h1
    exact (pow_lt_one₀ (norm_nonneg q) hq j.succ_ne_zero).ne h1
  -- one factor
  have fac : ∀ j : ℕ, ∃ g : ℂ → ℂ, (g = fun x => (-exp x) ^ a * q ^ ((j + 1) * a) / (1 - q ^ (j + 1) * exp x) ^ 3) ∧
      AnalyticAt ℂ g 0 ∧ deriv g 0 = g 0 * (a + 3 * (q ^ (j + 1) / (1 - q ^ (j + 1)))) ∧
      coef2 g = g 0 * (((a + 3 * (q ^ (j + 1) / (1 - q ^ (j + 1)))) ^ 2 + 3 * (q ^ (j + 1) / (1 - q ^ (j + 1)) ^ 2)) / 2) := by
    intro j
    generalize q ^ ((j + 1) * a) = c
    have hQ := nz j
    generalize q ^ (j + 1) = Q at hQ ⊢
    obtain ⟨g, hg⟩ : ∃ g : ℂ → ℂ, g = fun x => (-exp x) ^ a * c / (1 - Q * exp x) ^ 3 := ⟨_, rfl⟩
    refine ⟨g, hg, ?_⟩
    have ne : ∀ᶠ x in 𝓝 (0 : ℂ), 1 - Q * exp x ≠ 0 :=
      (show ContinuousAt (fun x => 1 - Q * exp x) 0 by fun_prop).eventually_ne (by simpa using hQ)
    have dg : ∀ x, 1 - Q * exp x ≠ 0 → HasDerivAt g (g x * (a + 3 * (Q * exp x / (1 - Q * exp x)))) x := by
      intro x hx
      have e1 : ∀ y, g y = (-1) ^ a * c * (exp (a * y) * ((1 - Q * exp y) ^ 3)⁻¹) := fun y => by
        rw [hg]; dsimp only; rw [neg_pow, ← exp_nat_mul]; ring
      have d1 : HasDerivAt (fun y : ℂ => exp (a * y)) (exp (a * x) * a) x := by
        simpa using ((hasDerivAt_id x).const_mul (a : ℂ)).cexp
      have d2 : HasDerivAt (fun y : ℂ => 1 - Q * exp y) (-(Q * exp x)) x := ((hasDerivAt_exp x).const_mul Q).const_sub 1
      have d3 := ((d1.fun_mul ((d2.fun_pow 3).fun_inv (pow_ne_zero 3 hx))).const_mul ((-1) ^ a * c)).congr_of_eventuallyEq
        (Eventually.of_forall e1)
      refine d3.congr_deriv ?_
      rw [e1]
      push_cast
      field_simp
    have an : AnalyticAt ℂ g 0 := by
      refine DifferentiableOn.analyticAt (s := {x | 1 - Q * exp x ≠ 0}) (fun x hx => (dg x hx).differentiableAt.differentiableWithinAt) ne
    have h0 : (1 : ℂ) - Q * exp 0 ≠ 0 := by simpa using hQ
    refine ⟨an, by simpa using (dg 0 h0).deriv, ?_⟩
    have e2 : deriv g =ᶠ[𝓝 0] fun x => g x * (a + 3 * (Q * exp x / (1 - Q * exp x))) := by
      filter_upwards [ne] with x hx using (dg x hx).deriv
    have d4 : HasDerivAt (fun x : ℂ => (a : ℂ) + 3 * (Q * exp x / (1 - Q * exp x))) (3 * (Q / (1 - Q) ^ 2)) 0 := by
      have d2 : HasDerivAt (fun y : ℂ => 1 - Q * exp y) (-(Q * exp 0)) 0 := ((hasDerivAt_exp 0).const_mul Q).const_sub 1
      refine (((((hasDerivAt_exp (0 : ℂ)).const_mul Q).fun_div d2 h0).const_mul 3).const_add (a : ℂ)).congr_deriv ?_
      rw [exp_zero, mul_one]
      field_simp
      ring
    rw [coef2, e2.deriv_eq, ((dg 0 h0).fun_mul d4).deriv, exp_zero, mul_one]
    ring
  induction m with
  | zero =>
    have e : (fun x => resCoef a q (exp x) 0) = fun _ => 1 := by ext x; simp [resCoef]
    rw [e]
    exact ⟨analyticAt_const, by simp [resLog, lamOne], by simp [coef2, resLog, lamOne, lamTwo]⟩
  | succ m ih =>
    obtain ⟨g, hg, ga, g1, g2⟩ := fac m
    obtain ⟨ia, i1, i2⟩ := ih
    have e : (fun x => resCoef a q (exp x) (m + 1)) = fun x => resCoef a q (exp x) m * g x := by
      ext x; rw [resCoef, Finset.prod_range_succ, hg]; rfl
    have e0 : resCoef a q 1 (m + 1) = resCoef a q 1 m * g 0 := by
      have := congrFun e 0
      simpa only [exp_zero] using this
    refine ⟨e ▸ ia.fun_mul ga, ?_, ?_⟩
    · rw [e, deriv_fun_mul ia.differentiableAt ga.differentiableAt, i1, g1, e0, exp_zero, resLog, resLog, lamOne, lamOne,
        Finset.sum_range_succ]
      push_cast; ring
    · rw [e, coef2_mul ia ga, i1, i2, g1, g2, e0, exp_zero]
      simp only [resLog, lamOne, lamTwo, Finset.sum_range_succ]
      push_cast; ring

end Complex.Faddeev
