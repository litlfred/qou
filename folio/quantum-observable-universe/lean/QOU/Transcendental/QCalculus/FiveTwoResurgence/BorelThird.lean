import QOU.Transcendental.QCalculus.FiveTwoResurgence.ThirdSectors
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ThirdSum
import QOU.Transcendental.QCalculus.FiveTwoResurgence.LfSectors
import QOU.Transcendental.QCalculus.FiveTwoResurgence.LeftHalf
import QOU.Transcendental.QCalculus.FiveTwoResurgence.SmallNome
import QOU.Transcendental.QCalculus.FiveTwoResurgence.Rates
import QOU.Transcendental.MathlibExt.CauchyHeine.SeveralSeries
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The Borel transform for the third saddle point

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 borel_third
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open Complex.CauchyHeine (IsSlitContinuation IsBorelSum) in
/-- **The third, real saddle point**: the general theorem for the knot `5₂` and for its mirror image. There is no singular point on the
real axis coming from a jump on `ℝ₊`. -/
theorem borel_third {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') {δ : ℝ}
    (δ0 : 0 < δ) (h1 : δ < -(thirdExpo c + (expo z).im)) (h2 : δ ≤ 2) :
    ∃ r₀ > 0, ∀ r, 0 < r → r ≤ r₀ →
      (∀ Φ : Fin 3 → ℂ → ℂ, (∀ j, IsSlitContinuation (r / 2) (fnR G G' z c j) (Φ j)) →
        ∃ (b : ℕ → ℂ) (B : ℂ → ℂ), IsBorelSum r δ δ δ (2 * Real.pi) 0 (lf G (-1) (I * thirdExpo c)) (Φ 0) sgnR
          (fun j n => (facR j n : ℂ)) (cenR z c) Φ b B) ∧
      ∀ Φ : Fin 3 → ℂ → ℂ, (∀ j, IsSlitContinuation (r / 2) (fnR' G G' z c j) (Φ j)) →
        ∃ (b : ℕ → ℂ) (B : ℂ → ℂ), IsBorelSum r δ δ δ (2 * Real.pi) 0 (lf G' 1 (-(I * thirdExpo c))) (Φ 0) sgnR
          (fun j n => (facR' j n : ℂ)) (cenR' z c) Φ b B := by
  obtain ⟨r₁, p1, hS⟩ := third_sectors h hG hG' δ0 h1 h2
  obtain ⟨r₂, C, p2, q2, hC⟩ := left_half h hG hG'
  obtain ⟨ρ, ρ0, hs, hj⟩ := third_sum hG hG' z c
  obtain ⟨r₃, p3, hr₃⟩ := small_nome ρ0
  obtain ⟨-, rs, -⟩ := rates h
  have pi := Real.pi_gt_d2
  refine ⟨min (min r₁ r₂) r₃, by positivity, fun r r0 hr => ?_⟩
  have a1 : r ≤ r₁ := hr.trans ((min_le_left _ _).trans (min_le_left _ _))
  have a2 : r ≤ r₂ := hr.trans ((min_le_left _ _).trans (min_le_right _ _))
  have a3 : r ≤ r₃ := hr.trans (min_le_right _ _)
  have d := fun m w τ h0 (hr : τ.re ≤ 0) (n1 : ‖τ‖ < 1) => (lf_conj (by norm_num) two_ne_zero one_ne_zero hG hG' m w h0 hr n1).1
  have d' := fun m w τ h0 (hr : τ.re ≤ 0) (n1 : ‖τ‖ < 1) => (lf_conj (by norm_num) one_ne_zero two_ne_zero hG' hG m w h0 hr n1).1
  have key : ∀ j, (∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r / 2 → τ.re ≤ 0 →
      (DifferentiableAt ℂ (fnR G G' z c j) τ ∧ ‖τ ^ 10 * fnR G G' z c j τ‖ ≤ C) ∧
      DifferentiableAt ℂ (fnR' G G' z c j) τ ∧ ‖τ ^ 10 * fnR' G G' z c j τ‖ ≤ C) ∧ δ ≤ (cenR z c j).im ∧ δ ≤ (cenR' z c j).im := by
    intro j
    refine ⟨fun τ h0 hn hr => ?_, ?_⟩
    · obtain ⟨b1, b2, b3, b4⟩ := hC τ h0 (by linarith) hr
      have n1 : ‖τ‖ < 1 := by linarith
      fin_cases j
      · exact ⟨⟨d' _ _ τ h0 hr n1, b4⟩, d _ _ τ h0 hr n1, b3⟩
      · exact ⟨⟨d _ _ τ h0 hr n1, b2⟩, d' _ _ τ h0 hr n1, b1⟩
      · exact ⟨⟨d' _ _ τ h0 hr n1, b1⟩, d _ _ τ h0 hr n1, b2⟩
    · fin_cases j <;> refine ⟨?_, ?_⟩ <;> simp [cenR, cenR'] <;> linarith
  have S := hS r r0 a1
  have w : (starRingEnd ℂ) (I * thirdExpo c) = -(I * thirdExpo c) := by simp
  obtain ⟨S', -⟩ := lf_sectors (by norm_num) one_ne_zero two_ne_zero hG' hG 1 (I * thirdExpo c) (by linarith : r < 1) S
  rw [w] at S'
  refine ⟨fun Φ hΦ => ?_, fun Φ hΦ => ?_⟩
  · refine Complex.CauchyHeine.borel_eq_sum_series S le_rfl le_rfl (fun t ht => ?_) (hΦ 0) hΦ
      (fun j τ h0 hn hr => ((key j).1 τ h0 hn hr).1.1) (fun j => ⟨10, C, fun τ h0 hn hr => ((key j).1 τ h0 hn hr).1.2⟩)
      (by positivity) (fun j => (hs j).1) (fun t ht => hr₃ t ht.1 (by linarith [ht.2])) (fun j => (key j).2.1) (fun t ht => ?_)
    · rw [sub_self, zero_mul, zero_mul]
    · exact (hj t ht.1 (by linarith [ht.2]) (hr₃ t ht.1 (by linarith [ht.2]))).1
  · refine Complex.CauchyHeine.borel_eq_sum_series S' le_rfl le_rfl (fun t ht => ?_) (hΦ 0) hΦ
      (fun j τ h0 hn hr => ((key j).1 τ h0 hn hr).2.1) (fun j => ⟨10, C, fun τ h0 hn hr => ((key j).1 τ h0 hn hr).2.2⟩)
      (by positivity) (fun j => (hs j).2) (fun t ht => hr₃ t ht.1 (by linarith [ht.2])) (fun j => (key j).2.2) (fun t ht => ?_)
    · rw [sub_self, zero_mul, zero_mul]
    · rw [show (starRingEnd ℂ) (t * I) = -(t * I) by simp]
      exact (hj t ht.1 (by linarith [ht.2]) (hr₃ t ht.1 (by linarith [ht.2]))).2

end QOU.QCalculus.FiveTwoResurgence
