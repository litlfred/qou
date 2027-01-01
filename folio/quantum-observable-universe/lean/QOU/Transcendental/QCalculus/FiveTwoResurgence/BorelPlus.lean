import QOU.Transcendental.QCalculus.FiveTwoResurgence.FiveTwoSectors
import QOU.Transcendental.QCalculus.FiveTwoResurgence.FamilyReg
import QOU.Transcendental.QCalculus.FiveTwoResurgence.CenterIm
import QOU.Transcendental.QCalculus.FiveTwoResurgence.SmallNome
import QOU.Transcendental.QCalculus.FiveTwoResurgence.JumpReal
import QOU.Transcendental.QCalculus.FiveTwoResurgence.JumpSum
import QOU.Transcendental.MathlibExt.CauchyHeine.SeveralSeries
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The Borel transform for the mirror image

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 borel_plus
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open Complex.CauchyHeine (IsSlitContinuation IsBorelSum) in
/-- **The mirror image**: the general theorem for its three sectorial functions. -/
theorem borel_plus {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') {δ : ℝ}
    (δ0 : 0 < δ) (h1 : δ < -(thirdExpo c + (expo z).im)) (h2 : δ ≤ 2) (h3 : δ ≤ -(2 * (expo z).re)) :
    ∃ r₀ > 0, ∀ r, 0 < r → r ≤ r₀ → ∀ Φ : Fin 3 → ℂ → ℂ, (∀ j, IsSlitContinuation (r / 2) (fnP G G' z c j) (Φ j)) →
      ∃ (b : ℕ → ℂ) (B : ℂ → ℂ), IsBorelSum r δ δ (-(2 * (expo z).re)) (2 * Real.pi) 4 (lf G' 0 (expo z)) (Φ 2) sgn
        (fun j n => (facP j n : ℂ)) (cenP z c) Φ b B := by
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
  refine Complex.CauchyHeine.borel_eq_sum_series (hS r r0 a1) le_rfl h3 (fun t ht => ?_) (hΦ 2) hΦ
    (fun j τ h0 hn hr => (hC j τ h0 (by linarith) hr).1.1) (fun j => ⟨10, C, fun τ h0 hn hr => (hC j τ h0 (by linarith) hr).1.2⟩)
    (by positivity) (fun j => (hs j).1) (fun t ht => hr₃ t ht.1 (by linarith [ht.2])) (fun j => (center_im h h1 h2 j).1) (fun t ht => ?_)
  · exact (jr t ht.1 (by linarith [ht.2])).1
  · exact (hj t ht.1 (by linarith [ht.2]) (hr₃ t ht.1 (by linarith [ht.2]))).1

end QOU.QCalculus.FiveTwoResurgence
