import QOU.Transcendental.QCalculus.FiveTwoResurgence.CritDefs
import QOU.Transcendental.QCalculus.FiveTwoResurgence.QuadAll
import QOU.Transcendental.QCalculus.FiveTwoResurgence.StConj
import QOU.Transcendental.QCalculus.FigureEightResurgence.CsqSpec
import QOU.Transcendental.MathlibExt.StateHeight.ReActionNeg

/-!
# The two functions on the right half plane

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 right_half
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FigureEightResurgence (csq csq_spec) in
/-- **The two functions on the right quadrants** are holomorphic and have at most a power growth at `0`. -/
theorem right_half {z : ℂ} {p c : ℝ} (h : IsCrit z p c) (hv : (expo z).re < 0) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G)
    (hG' : IsPower 1 2 G') : ∃ r C : ℝ, 0 < r ∧ r ≤ 1 / 10 ∧ ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → 0 ≤ τ.re →
      DifferentiableAt ℂ (secU G (expo z)) τ ∧ DifferentiableAt ℂ (secD G (expo z)) τ ∧
      (0 ≤ τ.im → ‖τ ^ 10 * secU G (expo z) τ‖ ≤ C) ∧ (τ.im ≤ 0 → ‖τ ^ 10 * secD G (expo z) τ‖ ≤ C) := by
  obtain ⟨r, C, r0, r1, hC⟩ := quad_all h hG hG'
  -- the factor between the two exponents
  have fac : ∀ σ : ℂ, 0 ≤ σ.re → ‖exp ((expo z + (starRingEnd ℂ) (expo z)) / σ)‖ ≤ 1 := fun σ hr => by
    rw [add_conj, norm_exp, Real.exp_le_one_iff, div_eq_mul_inv, re_ofReal_mul, inv_re]
    exact mul_nonpos_of_nonpos_of_nonneg (by linarith) (div_nonneg hr (normSq_nonneg σ))
  have small : ∀ x u v σ : ℂ, 0 ≤ σ.re → ‖σ ^ 10 * (x * exp (-u / σ))‖ ≤ C → u + v = expo z + (starRingEnd ℂ) (expo z) →
      ‖σ ^ 10 * (x * exp (v / σ))‖ ≤ C := fun x u v σ hr hx e => by
    have : σ ^ 10 * (x * exp (v / σ)) = σ ^ 10 * (x * exp (-u / σ)) * exp ((expo z + (starRingEnd ℂ) (expo z)) / σ) := by
      rw [← e, mul_assoc, mul_assoc, ← exp_add]; congr 3; ring
    rw [this, norm_mul]
    exact (mul_le_mul hx (fac σ hr) (norm_nonneg _) ((norm_nonneg _).trans hx)).trans (mul_one _).le
  refine ⟨r, 4 * C, r0, r1, fun τ h0 hn hr => ?_⟩
  obtain ⟨-, s, p, -, -, an, -, cj, -⟩ := csq_spec h0 hr
  have b1 : ‖csq τ‖ < 1 := by
    have : ‖csq τ‖ ^ 2 = ‖τ‖ := by rw [← norm_pow, s]
    nlinarith [norm_nonneg (csq τ)]
  have d : ∀ m : ℤ, DifferentiableAt ℂ (fun τ => st G m (csq τ)) τ := fun m =>
    ((st_conj (by norm_num) two_ne_zero one_ne_zero hG hG' m p b1).1.fun_comp an).differentiableAt
  have d2 : DifferentiableAt ℂ (fun σ : ℂ => expo z / σ) τ := (differentiableAt_const _).div differentiableAt_id h0
  refine ⟨(((d 0).const_mul 3).sub (d 1)).mul d2.cexp, ((d 0).add (d 1)).neg.mul d2.cexp, fun hi => ?_, fun hi => ?_⟩
  · obtain ⟨-, h2, -, -, -, h6⟩ := hC τ h0 hr hi hn
    have h2' := small _ _ (expo z) τ hr h2 (by ring)
    have e : τ ^ 10 * secU G (expo z) τ =
        3 * (τ ^ 10 * (st G 0 (csq τ) * exp (expo z / τ))) - τ ^ 10 * (st G 1 (csq τ) * exp (expo z / τ)) := by
      rw [secU]; ring
    rw [e]
    refine (norm_sub_le _ _).trans ?_
    rw [norm_mul 3, Complex.norm_ofNat]
    linarith
  · obtain ⟨σ, hσ⟩ : ∃ σ, σ = (starRingEnd ℂ) τ := ⟨_, rfl⟩
    have s0 : σ ≠ 0 := hσ ▸ (map_ne_zero _).2 h0
    have sr : 0 ≤ σ.re := by rw [hσ, conj_re]; exact hr
    obtain ⟨h1, -, -, -, h5, -⟩ := hC σ s0 sr (by rw [hσ, conj_im]; linarith) (by rw [hσ, norm_conj]; exact hn)
    have h1' := small _ _ ((starRingEnd ℂ) (expo z)) σ sr h1 rfl
    obtain ⟨-, s', p', -⟩ := csq_spec s0 sr
    have b1' : ‖csq σ‖ < 1 := by rw [hσ, cj, norm_conj]; exact b1
    have cc : csq τ = (starRingEnd ℂ) (csq σ) := by rw [hσ, cj, conj_conj]
    have k : ∀ m : ℤ, st G m (csq τ) = (starRingEnd ℂ) (st G' (-m) (csq σ)) := fun m => by
      rw [cc]; exact (st_conj (by norm_num) two_ne_zero one_ne_zero hG hG' m p' b1').2
    have e : τ ^ 10 * secD G (expo z) τ = -(starRingEnd ℂ) (σ ^ 10 * (st G' 0 (csq σ) * exp ((starRingEnd ℂ) (expo z) / σ)) +
        σ ^ 10 * (st G' (-1) (csq σ) * exp ((starRingEnd ℂ) (expo z) / σ))) := by
      rw [secD, k, k, neg_zero]
      simp only [map_add, map_mul, map_pow, ← exp_conj, map_div₀, conj_conj, hσ]
      ring
    rw [e, norm_neg, norm_conj]
    have C0 := (norm_nonneg _).trans h5
    refine (norm_add_le _ _).trans ?_
    linarith

end QOU.QCalculus.FiveTwoResurgence
