import QOU.Transcendental.QCalculus.FiveTwoResurgence.FiveTwoSectors
import QOU.Transcendental.QCalculus.FiveTwoResurgence.FamilyReg
import QOU.Transcendental.QCalculus.FiveTwoResurgence.CenterIm
import QOU.Transcendental.QCalculus.FiveTwoResurgence.SmallNome
import QOU.Transcendental.QCalculus.FiveTwoResurgence.JumpReal
import QOU.Transcendental.QCalculus.FiveTwoResurgence.JumpSum
import QOU.Transcendental.MathlibExt.CauchyHeine.SectorsConj
import QOU.Transcendental.QCalculus.FiveTwoResurgence.LfConj
import QOU.Transcendental.MathlibExt.CauchyHeine.SeveralSeries
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The Borel transform for the knot `5₂`

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 borel_minus
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open Complex.CauchyHeine (IsSlitContinuation IsBorelSum) in
/-- **The knot `5₂`**: the general theorem for its three sectorial functions. -/
theorem borel_minus {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') {δ : ℝ}
    (δ0 : 0 < δ) (h1 : δ < -(thirdExpo c + (expo z).im)) (h2 : δ ≤ 2) (h3 : δ ≤ -(2 * (expo z).re)) :
    ∃ r₀ > 0, ∀ r, 0 < r → r ≤ r₀ → ∀ Φ : Fin 3 → ℂ → ℂ, (∀ j, IsSlitContinuation (r / 2) (fnM G G' z c j) (Φ j)) →
      ∃ (b : ℕ → ℂ) (B : ℂ → ℂ), IsBorelSum r δ δ (-(2 * (expo z).re)) (2 * Real.pi) (-4) (lf G 0 ((starRingEnd ℂ) (expo z))) (Φ 2) sgn
        (fun j n => (facM j n : ℂ)) (cenM z c) Φ b B := by
  obtain ⟨r₁, p1, hS⟩ := fiveTwo_sectors h hG hG' δ0 h1 h2 h3
  obtain ⟨r₂, C, p2, q2, hC⟩ := family_reg h hG hG'
  obtain ⟨ρ, ρ0, hs, hj⟩ := jump_sum hG hG' z c
  obtain ⟨_, jr⟩ := jump_real h hG hG'
  obtain ⟨r₃, p3, hr₃⟩ := small_nome ρ0
  have pi := Real.pi_gt_three
  refine ⟨min (min r₁ r₂) r₃, by positivity, fun r r0 hr Φ hΦ => ?_⟩
  have a1 : r ≤ r₁ := hr.trans ((min_le_left _ _).trans (min_le_left _ _))
  have a2 : r ≤ r₂ := hr.trans ((min_le_left _ _).trans (min_le_right _ _))
  have a3 : r ≤ r₃ := hr.trans (min_le_right _ _)
  have cj : ∀ τ : ℂ, τ ≠ 0 → τ.re ≤ 0 → ‖τ‖ < 1 → lf G 0 ((starRingEnd ℂ) (expo z)) τ =
      (starRingEnd ℂ) (lf G' 0 (expo z) ((starRingEnd ℂ) τ)) := fun τ h0 hr hn => by
    have := (lf_conj (by norm_num) one_ne_zero two_ne_zero hG' hG 0 (expo z) h0 hr hn).2
    rw [this, conj_conj, neg_zero]
  have S₀ := Complex.CauchyHeine.sectors_conj (hS r r0 a1) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl)
  have S' : Complex.CauchyHeine.Sectors r δ δ (lf G 0 ((starRingEnd ℂ) (expo z)))
      (fun τ => (starRingEnd ℂ) (secD G (expo z) ((starRingEnd ℂ) τ)))
      (fun τ => (starRingEnd ℂ) (secU G (expo z) ((starRingEnd ℂ) τ))) := by
    obtain ⟨K, C, T⟩ := S₀.tempered
    obtain ⟨C₁, b⟩ := S₀.bounded
    obtain ⟨C₂, j1⟩ := S₀.jumpI
    obtain ⟨C₃, j2⟩ := S₀.jumpNegI
    have nI : ∀ t ∈ Ioc 0 r, (t * I : ℂ) ≠ 0 ∧ ‖(t * I : ℂ)‖ < 1 := fun t ht => by
      rw [norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg ht.1.le]
      exact ⟨mul_ne_zero (by exact_mod_cast ht.1.ne') I_ne_zero, by linarith [ht.2]⟩
    exact { S₀ with
      diffL := fun τ h0 hn hr =>
        (lf_conj (by norm_num) two_ne_zero one_ne_zero hG hG' 0 ((starRingEnd ℂ) (expo z)) h0 hr (by linarith)).1
      tempered := ⟨K, C, fun τ h0 hn => ⟨fun hr => by rw [cj τ h0 hr (by linarith)]; exact (T τ h0 hn).1 hr, (T τ h0 hn).2⟩⟩
      bounded := ⟨C₁, fun t ht => by
        rw [cj _ (neg_ne_zero.2 (by exact_mod_cast ht.1.ne')) (by simpa using ht.1.le)
          (by rw [norm_neg, norm_real, Real.norm_of_nonneg ht.1.le]; linarith [ht.2])]
        exact b t ht⟩
      jumpI := ⟨C₂, fun t ht => by
        rw [cj _ (nI t ht).1 (by simp) (nI t ht).2]; exact j1 t ht⟩
      jumpNegI := ⟨C₃, fun t ht => by
        rw [cj _ (neg_ne_zero.2 (nI t ht).1) (by simp) (by rw [norm_neg]; exact (nI t ht).2)]; exact j2 t ht⟩ }
  refine Complex.CauchyHeine.borel_eq_sum_series S' le_rfl h3 (fun t ht => ?_) (hΦ 2) hΦ
    (fun j τ h0 hn hr => (hC j τ h0 (by linarith) hr).2.1) (fun j => ⟨10, C, fun τ h0 hn hr => (hC j τ h0 (by linarith) hr).2.2⟩)
    (by positivity) (fun j => (hs j).2) (fun t ht => hr₃ t ht.1 (by linarith [ht.2])) (fun j => (center_im h h1 h2 j).2) (fun t ht => ?_)
  · have k := (jr t ht.1 (by linarith [ht.2])).1
    have t0 : (t : ℂ) ≠ 0 := by exact_mod_cast ht.1.ne'
    have n : ‖(-(t : ℂ))‖ < 1 := by rw [norm_neg, norm_real, Real.norm_of_nonneg ht.1.le]; linarith [ht.2]
    have c1 := cj (-(t : ℂ)) (neg_ne_zero.2 t0) (by simpa using ht.1.le) n
    rw [map_neg, conj_ofReal] at c1
    rw [conj_ofReal, ← map_sub, ← neg_sub, k, c1, map_neg, map_mul, map_mul, conj_conj, ← exp_conj, map_neg, map_div₀, conj_ofReal,
      conj_ofReal, map_ofNat]
    change _ = _ * _ * lf G' 0 (expo z) (-(t : ℂ))
    ring
  · rw [show (starRingEnd ℂ) (t * I) = -(t * I) by simp]
    exact (hj t ht.1 (by linarith [ht.2]) (hr₃ t ht.1 (by linarith [ht.2]))).2

end QOU.QCalculus.FiveTwoResurgence
