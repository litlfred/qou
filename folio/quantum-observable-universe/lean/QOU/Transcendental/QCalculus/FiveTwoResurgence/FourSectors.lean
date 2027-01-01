import QOU.Transcendental.QCalculus.FiveTwoResurgence.FiveTwoSectors
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ThirdSectors
import QOU.Transcendental.QCalculus.FiveTwoResurgence.LfSectors
import QOU.Transcendental.QCalculus.FiveTwoResurgence.LeftHalf
import QOU.Transcendental.MathlibExt.CauchyHeine.SlitContinuation

/-!
# The four functions together

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 four_sectors
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open Complex.CauchyHeine (IsSlitContinuation Sectors exists_isSlitContinuation) in
/-- The four functions on the left half disc are parts of sectorial functions, complex conjugate in pairs, and they have slit
continuations. -/
theorem four_sectors {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') {δ : ℝ}
    (δ0 : 0 < δ) (h1 : δ < -(thirdExpo c + (expo z).im)) (h2 : δ ≤ 2) (h3 : δ ≤ -(2 * (expo z).re)) :
    ∃ r₀ > 0, ∀ r, 0 < r → r ≤ r₀ →
      (∃ Φ₁ Φ₂ Φ₃ Φ₄ : ℂ → ℂ, (IsSlitContinuation (r / 2) (lf G' 0 (expo z)) Φ₁ ∧
          IsSlitContinuation (r / 2) (lf G 0 ((starRingEnd ℂ) (expo z))) Φ₂) ∧
        IsSlitContinuation (r / 2) (lf G (-1) (I * thirdExpo c)) Φ₃ ∧ IsSlitContinuation (r / 2) (lf G' 1 (-(I * thirdExpo c))) Φ₄) ∧
      ((∃ U D, Sectors r δ δ (lf G' 0 (expo z)) U D) ∧ ∃ U D, Sectors r δ δ (lf G 0 ((starRingEnd ℂ) (expo z))) U D) ∧
      ((∃ U D, Sectors r δ δ (lf G (-1) (I * thirdExpo c)) U D) ∧ ∃ U D, Sectors r δ δ (lf G' 1 (-(I * thirdExpo c))) U D) ∧
      ∀ t ∈ Ioc 0 (r / 2), lf G 0 ((starRingEnd ℂ) (expo z)) (-(t : ℂ)) = (starRingEnd ℂ) (lf G' 0 (expo z) (-(t : ℂ))) ∧
        lf G' 1 (-(I * thirdExpo c)) (-(t : ℂ)) = (starRingEnd ℂ) (lf G (-1) (I * thirdExpo c) (-(t : ℂ))) := by
  obtain ⟨r₁, p1, S1⟩ := fiveTwo_sectors h hG hG' δ0 h1 h2 h3
  obtain ⟨r₂, p2, S3⟩ := third_sectors h hG hG' δ0 h1 h2
  obtain ⟨r₃, C, p3, q3, hC⟩ := left_half h hG hG'
  refine ⟨min (min r₁ r₂) r₃, by positivity, fun r r0 hr => ?_⟩
  have a1 : r ≤ r₁ := hr.trans ((min_le_left _ _).trans (min_le_left _ _))
  have a2 : r ≤ r₂ := hr.trans ((min_le_left _ _).trans (min_le_right _ _))
  have a3 : r ≤ r₃ := hr.trans (min_le_right _ _)
  have r1 : r < 1 := by linarith
  have w : (starRingEnd ℂ) (I * thirdExpo c) = -(I * thirdExpo c) := by simp
  have H2 := lf_sectors (by norm_num) two_ne_zero one_ne_zero hG hG' 0 (expo z) r1 (by rw [neg_zero]; exact S1 r r0 a1)
  have H4 := lf_sectors (by norm_num) one_ne_zero two_ne_zero hG' hG 1 (I * thirdExpo c) r1 (S3 r r0 a2)
  rw [neg_zero] at H2
  rw [w] at H4
  have d := fun m w τ h0 (hr : τ.re ≤ 0) (n1 : ‖τ‖ < 1) => (lf_conj (by norm_num) two_ne_zero one_ne_zero hG hG' m w h0 hr n1).1
  have d' := fun m w τ h0 (hr : τ.re ≤ 0) (n1 : ‖τ‖ < 1) => (lf_conj (by norm_num) one_ne_zero two_ne_zero hG' hG m w h0 hr n1).1
  have r2 : 0 < r / 2 := by linarith
  obtain ⟨Φ₁, f1⟩ := exists_isSlitContinuation (K := 10) (C := C) r2 (fun τ h0 hn hr => d' 0 (expo z) τ h0 hr (by linarith))
    fun τ h0 hn hr => (hC τ h0 (by linarith) hr).1
  obtain ⟨Φ₂, f2⟩ := exists_isSlitContinuation (K := 10) (C := C) r2
    (fun τ h0 hn hr => d 0 ((starRingEnd ℂ) (expo z)) τ h0 hr (by linarith)) fun τ h0 hn hr => (hC τ h0 (by linarith) hr).2.1
  obtain ⟨Φ₃, f3⟩ := exists_isSlitContinuation (K := 10) (C := C) r2
    (fun τ h0 hn hr => d (-1) (I * thirdExpo c) τ h0 hr (by linarith)) fun τ h0 hn hr => (hC τ h0 (by linarith) hr).2.2.1
  obtain ⟨Φ₄, f4⟩ := exists_isSlitContinuation (K := 10) (C := C) r2
    (fun τ h0 hn hr => d' 1 (-(I * thirdExpo c)) τ h0 hr (by linarith)) fun τ h0 hn hr => (hC τ h0 (by linarith) hr).2.2.2
  refine ⟨⟨Φ₁, Φ₂, Φ₃, Φ₄, ⟨f1, f2⟩, f3, f4⟩, ⟨⟨_, _, S1 r r0 a1⟩, _, _, H2.1⟩, ⟨⟨_, _, S3 r r0 a2⟩, _, _, H4.1⟩, fun t ht => ?_⟩
  have t0 : (-(t : ℂ)) ≠ 0 := neg_ne_zero.2 (by exact_mod_cast ht.1.ne')
  have tr : (-(t : ℂ)).re ≤ 0 := by simpa using ht.1.le
  have tn : ‖(-(t : ℂ))‖ < 1 := by rw [norm_neg, norm_real, Real.norm_of_nonneg ht.1.le]; linarith [ht.2]
  have ct : (starRingEnd ℂ) (-(t : ℂ)) = -(t : ℂ) := by simp
  have e2 := H2.2 _ t0 tr tn
  have e4 := H4.2 _ t0 tr tn
  rw [ct] at e2 e4
  exact ⟨e2, e4⟩

end QOU.QCalculus.FiveTwoResurgence
