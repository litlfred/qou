import QOU.Transcendental.QCalculus.FiveTwoResurgence.CritDefs
import QOU.Transcendental.QCalculus.FiveTwoResurgence.StConj
import QOU.Transcendental.QCalculus.FigureEightResurgence.CsqSpec

/-!
# Complex conjugation on the left half plane

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 lf_conj
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FigureEightResurgence (csq csq_spec) in
/-- The functions on the left half plane are holomorphic there, and those of the mirror image are the complex conjugates. -/
theorem lf_conj {A D : ℕ} (hAD : A + D = 3) (hA : A ≠ 0) (hD : D ≠ 0) {G G' : ℂ → ℂ → ℂ} (hG : IsPower A D G)
    (hG' : IsPower D A G') (m : ℤ) (w : ℂ) {τ : ℂ} (h0 : τ ≠ 0) (hr : τ.re ≤ 0) (h1 : ‖τ‖ < 1) :
    DifferentiableAt ℂ (lf G m w) τ ∧ lf G m w ((starRingEnd ℂ) τ) = (starRingEnd ℂ) (lf G' (-m) ((starRingEnd ℂ) w) τ) := by
  have n0 : -τ ≠ 0 := neg_ne_zero.2 h0
  obtain ⟨-, s, p, -, -, an, -, cj, -⟩ := csq_spec n0 (by rw [neg_re]; linarith)
  have b1 : ‖csq (-τ)‖ < 1 := by
    have : ‖csq (-τ)‖ ^ 2 = ‖τ‖ := by rw [← norm_pow, s, norm_neg]
    nlinarith [norm_nonneg (csq (-τ))]
  obtain ⟨a, c⟩ := st_conj hAD hA hD hG hG' m p b1
  constructor
  · have d1 : DifferentiableAt ℂ (fun τ => st G m (csq (-τ))) τ :=
      ((a.fun_comp an).differentiableAt).comp τ (f := fun τ : ℂ => -τ) differentiableAt_id.neg
    have d2 : DifferentiableAt ℂ (fun σ : ℂ => w / σ) τ := (differentiableAt_const _).div differentiableAt_id h0
    exact d1.mul d2.cexp
  · rw [lf, lf, map_mul, ← map_neg, cj, c, ← exp_conj, map_div₀, conj_conj]

end QOU.QCalculus.FiveTwoResurgence
