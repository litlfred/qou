import QOU.Transcendental.QCalculus.FiveTwoResurgence.ThirdDefs
import QOU.Transcendental.QCalculus.FiveTwoResurgence.QuadAll
import QOU.Transcendental.QCalculus.FiveTwoResurgence.StConj
import QOU.Transcendental.QCalculus.FigureEightResurgence.CsqSpec

/-!
# The third function on the right half plane

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 third_half
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FigureEightResurgence (csq csq_spec) in
/-- **The third function on the right half disc** is holomorphic and has at most a power growth at `0`. -/
theorem third_half {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G)
    (hG' : IsPower 1 2 G') : ∃ r C : ℝ, 0 < r ∧ r ≤ 1 / 10 ∧ ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → 0 ≤ τ.re →
      DifferentiableAt ℂ (secT G' (I * thirdExpo c)) τ ∧ ‖τ ^ 10 * secT G' (I * thirdExpo c) τ‖ ≤ C := by
  obtain ⟨r, C, r0, r1, hC⟩ := quad_all h hG hG'
  refine ⟨r, C, r0, r1, fun τ h0 hn hr => ?_⟩
  obtain ⟨-, s, p, -, -, an, -, cj, -⟩ := csq_spec h0 hr
  have b1 : ‖csq τ‖ < 1 := by
    have : ‖csq τ‖ ^ 2 = ‖τ‖ := by rw [← norm_pow, s]
    nlinarith [norm_nonneg (csq τ)]
  have d : DifferentiableAt ℂ (fun τ => st G' 1 (csq τ)) τ :=
    ((st_conj (by norm_num) one_ne_zero two_ne_zero hG' hG 1 p b1).1.fun_comp an).differentiableAt
  have d2 : DifferentiableAt ℂ (fun σ : ℂ => I * thirdExpo c / σ) τ := (differentiableAt_const _).div differentiableAt_id h0
  refine ⟨d.neg.mul d2.cexp, ?_⟩
  rw [secT, neg_mul, mul_neg, norm_neg]
  rcases le_total 0 τ.im with hi | hi
  · exact (hC τ h0 hr hi hn).2.2.2.1
  · obtain ⟨σ, hσ⟩ : ∃ σ, σ = (starRingEnd ℂ) τ := ⟨_, rfl⟩
    have s0 : σ ≠ 0 := hσ ▸ (map_ne_zero _).2 h0
    have sr : 0 ≤ σ.re := by rw [hσ, conj_re]; exact hr
    obtain ⟨-, -, h1, -⟩ := hC σ s0 sr (by rw [hσ, conj_im]; linarith) (by rw [hσ, norm_conj]; exact hn)
    obtain ⟨-, s', p', -⟩ := csq_spec s0 sr
    have b1' : ‖csq σ‖ < 1 := by rw [hσ, cj, norm_conj]; exact b1
    have cc : csq τ = (starRingEnd ℂ) (csq σ) := by rw [hσ, cj, conj_conj]
    have k := (st_conj (by norm_num) one_ne_zero two_ne_zero hG' hG 1 p' b1').2
    have e : τ ^ 10 * (st G' 1 (csq τ) * exp (I * thirdExpo c / τ)) =
        (starRingEnd ℂ) (σ ^ 10 * (st G (-1) (csq σ) * exp (-(I * thirdExpo c) / σ))) := by
      rw [cc, k]
      simp only [map_mul, map_pow, ← exp_conj, map_div₀, map_neg, conj_I, conj_ofReal, hσ, conj_conj, neg_mul, neg_neg]
    rw [e, norm_conj]; exact h1

end QOU.QCalculus.FiveTwoResurgence
