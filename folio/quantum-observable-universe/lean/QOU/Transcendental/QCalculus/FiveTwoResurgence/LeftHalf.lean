import QOU.Transcendental.QCalculus.FiveTwoResurgence.LfConj
import QOU.Transcendental.QCalculus.FiveTwoResurgence.QuadAll

/-!
# Growth on the left half plane

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 left_half
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

/-- **The four functions on the closed left half disc have at most a power growth at `0`.** -/
theorem left_half {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') :
    ∃ r C : ℝ, 0 < r ∧ r ≤ 1 / 10 ∧ ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 →
      ‖τ ^ 10 * lf G' 0 (expo z) τ‖ ≤ C ∧ ‖τ ^ 10 * lf G 0 ((starRingEnd ℂ) (expo z)) τ‖ ≤ C ∧
      ‖τ ^ 10 * lf G (-1) (I * thirdExpo c) τ‖ ≤ C ∧ ‖τ ^ 10 * lf G' 1 (-(I * thirdExpo c)) τ‖ ≤ C := by
  obtain ⟨r, C, r0, r1, hC⟩ := quad_all h hG hG'
  refine ⟨r, C, r0, r1, ?_⟩
  -- the lower half, where `−τ` lies in the first quadrant
  have low : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → τ.im ≤ 0 →
      ‖τ ^ 10 * lf G' 0 (expo z) τ‖ ≤ C ∧ ‖τ ^ 10 * lf G 0 ((starRingEnd ℂ) (expo z)) τ‖ ≤ C ∧
      ‖τ ^ 10 * lf G (-1) (I * thirdExpo c) τ‖ ≤ C ∧ ‖τ ^ 10 * lf G' 1 (-(I * thirdExpo c)) τ‖ ≤ C := by
    intro τ h0 hn hr hi
    obtain ⟨h1, h2, h3, h4, -⟩ := hC (-τ) (neg_ne_zero.2 h0) (by rw [neg_re]; linarith) (by rw [neg_im]; linarith)
      (by rwa [norm_neg])
    have e : (-τ) ^ 10 = τ ^ 10 := by ring
    rw [e, neg_div_neg_eq] at h1 h2 h3
    rw [e, div_neg, ← neg_div] at h4
    exact ⟨h1, h2, h3, h4⟩
  intro τ h0 hn hr
  rcases le_total τ.im 0 with hi | hi
  · exact low τ h0 hn hr hi
  · have c0 : (starRingEnd ℂ) τ ≠ 0 := (map_ne_zero _).2 h0
    have cn : ‖(starRingEnd ℂ) τ‖ ≤ r := by rwa [norm_conj]
    have cr : ((starRingEnd ℂ) τ).re ≤ 0 := by rwa [conj_re]
    obtain ⟨h1, h2, h3, h4⟩ := low _ c0 cn cr (by rw [conj_im]; linarith)
    have cw : (starRingEnd ℂ) (I * thirdExpo c) = -(I * thirdExpo c) := by rw [map_mul, conj_I, conj_ofReal, neg_mul]
    have cl : ‖(starRingEnd ℂ) τ‖ < 1 := by linarith
    have k1 := (lf_conj (by norm_num) one_ne_zero two_ne_zero hG' hG 0 (expo z) c0 cr cl).2
    have k2 := (lf_conj (by norm_num) two_ne_zero one_ne_zero hG hG' 0 ((starRingEnd ℂ) (expo z)) c0 cr cl).2
    have k3 := (lf_conj (by norm_num) two_ne_zero one_ne_zero hG hG' (-1) (I * thirdExpo c) c0 cr cl).2
    have k4 := (lf_conj (by norm_num) one_ne_zero two_ne_zero hG' hG 1 (-(I * thirdExpo c)) c0 cr cl).2
    rw [conj_conj, neg_zero] at k1 k2
    rw [conj_conj] at k3 k4
    rw [conj_conj] at k2
    rw [cw, neg_neg] at k3
    rw [map_neg, cw, neg_neg] at k4
    have e : ‖τ ^ 10‖ = ‖((starRingEnd ℂ) τ) ^ 10‖ := by rw [norm_pow, norm_pow, norm_conj]
    rw [norm_mul] at h1 h2 h3 h4
    rw [norm_mul, norm_mul, norm_mul, norm_mul, e, k1, k2, k3, k4, norm_conj, norm_conj, norm_conj, norm_conj]
    exact ⟨h2, h1, h4, h3⟩

end QOU.QCalculus.FiveTwoResurgence
