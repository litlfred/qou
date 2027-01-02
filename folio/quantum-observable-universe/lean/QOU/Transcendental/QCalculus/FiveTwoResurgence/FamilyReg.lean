import QOU.Transcendental.QCalculus.FiveTwoResurgence.JumpFamilies
import QOU.Transcendental.QCalculus.FiveTwoResurgence.LeftHalf
import QOU.Transcendental.QCalculus.FiveTwoResurgence.LfConj

/-!
# Regularity of the functions in the jumps

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 family_reg
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

/-- The functions of the three saddle points are holomorphic on the closed left half disc, with at most a power growth at `0`. -/
theorem family_reg {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') :
    ∃ r C : ℝ, 0 < r ∧ r ≤ 1 / 10 ∧ ∀ (j : Fin 3) (τ : ℂ), τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 →
      (DifferentiableAt ℂ (fnP G G' z c j) τ ∧ ‖τ ^ 10 * fnP G G' z c j τ‖ ≤ C) ∧
      DifferentiableAt ℂ (fnM G G' z c j) τ ∧ ‖τ ^ 10 * fnM G G' z c j τ‖ ≤ C := by
  obtain ⟨r, C, r0, r1, hC⟩ := left_half h hG hG'
  refine ⟨r, C, r0, r1, fun j τ h0 hn hr => ?_⟩
  have n1 : ‖τ‖ < 1 := by linarith
  obtain ⟨b1, b2, b3, b4⟩ := hC τ h0 hn hr
  have d := fun m w => (lf_conj (by norm_num) two_ne_zero one_ne_zero hG hG' m w h0 hr n1).1
  have d' := fun m w => (lf_conj (by norm_num) one_ne_zero two_ne_zero hG' hG m w h0 hr n1).1
  fin_cases j
  · exact ⟨⟨d' _ _, b1⟩, d _ _, b2⟩
  · exact ⟨⟨d _ _, b3⟩, d' _ _, b4⟩
  · exact ⟨⟨d _ _, b2⟩, d' _ _, b1⟩

end QOU.QCalculus.FiveTwoResurgence
